CREATE DATABASE support_ticket_system;

CREATE TABLE dbo.role (
    role_id     INT IDENTITY(1,1) NOT NULL,
    role_name   VARCHAR(50)  NOT NULL,
    description VARCHAR(255) NULL,
    created_at  DATETIME2(0) NOT NULL
                CONSTRAINT df_role_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_role           PRIMARY KEY (role_id),
    CONSTRAINT uq_role_role_name UNIQUE (role_name)
);

CREATE TABLE dbo.users (
    user_id       INT IDENTITY(1,1) NOT NULL,
    role_id       INT NOT NULL,
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL,
    email         VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone         VARCHAR(20)  NULL,
    is_active     BIT NOT NULL CONSTRAINT df_users_is_active DEFAULT 1,
    created_at    DATETIME2(0) NOT NULL
                  CONSTRAINT df_users_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_users       PRIMARY KEY (user_id),
    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT fk_users_role
        FOREIGN KEY (role_id) REFERENCES dbo.role (role_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE dbo.customer_profile (
    profile_id         INT IDENTITY(1,1) NOT NULL,
    user_id            INT NOT NULL,
    company_name       VARCHAR(150) NULL,
    country            VARCHAR(80)  NULL,
    preferred_language VARCHAR(30)  NULL,
    created_at         DATETIME2(0) NOT NULL
                       CONSTRAINT df_customer_profile_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_customer_profile      PRIMARY KEY (profile_id),
    CONSTRAINT uq_customer_profile_user UNIQUE (user_id),   -- enforces 1:1
    CONSTRAINT fk_customer_profile_user
        FOREIGN KEY (user_id) REFERENCES dbo.users (user_id)
        ON DELETE CASCADE ON UPDATE NO ACTION               -- user gone -> profile gone
);

CREATE TABLE dbo.ticket_category (
    category_id        INT IDENTITY(1,1) NOT NULL,
    category_name      VARCHAR(100) NOT NULL,
    description        VARCHAR(255) NULL,
    parent_category_id INT NULL,                 -- NULL => root category
    is_active          BIT NOT NULL CONSTRAINT df_ticket_category_is_active DEFAULT 1,
    CONSTRAINT pk_ticket_category            PRIMARY KEY (category_id),
    CONSTRAINT uq_ticket_category_name       UNIQUE (category_name),
    CONSTRAINT fk_ticket_category_parent
        FOREIGN KEY (parent_category_id) REFERENCES dbo.ticket_category (category_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION  -- self-FK: cascade not allowed
);


CREATE TABLE dbo.tag (
    tag_id      INT IDENTITY(1,1) NOT NULL,
    tag_name    VARCHAR(50)  NOT NULL,
    description VARCHAR(255) NULL,
    created_at  DATETIME2(0) NOT NULL
                CONSTRAINT df_tag_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_tag         PRIMARY KEY (tag_id),
    CONSTRAINT uq_tag_tag_name UNIQUE (tag_name)
);

CREATE TABLE dbo.ticket (
    ticket_id     INT IDENTITY(1,1) NOT NULL,
    ticket_number VARCHAR(30)  NOT NULL,
    requester_id  INT NOT NULL,
    category_id   INT NOT NULL,
    subject       VARCHAR(150) NOT NULL,
    description   VARCHAR(MAX) NULL,
    channel       VARCHAR(20)  NOT NULL CONSTRAINT df_ticket_channel  DEFAULT 'Web',
    priority      VARCHAR(20)  NOT NULL CONSTRAINT df_ticket_priority DEFAULT 'Medium',
    status        VARCHAR(30)  NOT NULL CONSTRAINT df_ticket_status   DEFAULT 'New',
    created_at    DATETIME2(0) NOT NULL CONSTRAINT df_ticket_created_at DEFAULT SYSUTCDATETIME(),
    updated_at    DATETIME2(0) NULL,
    closed_at     DATETIME2(0) NULL,
    CONSTRAINT pk_ticket               PRIMARY KEY (ticket_id),
    CONSTRAINT uq_ticket_ticket_number UNIQUE (ticket_number),
    CONSTRAINT ck_ticket_channel  CHECK (channel  IN ('Email','Web','Phone','Chat','Portal')),
    CONSTRAINT ck_ticket_priority CHECK (priority IN ('Low','Medium','High','Urgent')),
    CONSTRAINT ck_ticket_status
        CHECK (status IN ('New','Open','Pending','On Hold','Resolved','Closed','Cancelled')),
    CONSTRAINT ck_ticket_closed_at                        -- closed => closed_at set
        CHECK (status <> 'Closed' OR closed_at IS NOT NULL),
    CONSTRAINT fk_ticket_requester
        FOREIGN KEY (requester_id) REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,          -- preserve ticket history
    CONSTRAINT fk_ticket_category
        FOREIGN KEY (category_id)  REFERENCES dbo.ticket_category (category_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION           -- block deleting a category in use
);

CREATE TABLE dbo.ticket_assignment (
    assignment_id  INT IDENTITY(1,1) NOT NULL,
    ticket_id      INT NOT NULL,
    agent_id       INT NOT NULL,
    assigned_by    INT NOT NULL,
    assigned_at    DATETIME2(0) NOT NULL
                   CONSTRAINT df_ticket_assignment_assigned_at DEFAULT SYSUTCDATETIME(),
    responsibility VARCHAR(50) NOT NULL
                   CONSTRAINT df_ticket_assignment_responsibility DEFAULT 'Primary',
    is_active      BIT NOT NULL CONSTRAINT df_ticket_assignment_is_active DEFAULT 1,
    CONSTRAINT pk_ticket_assignment             PRIMARY KEY (assignment_id),
    CONSTRAINT uq_ticket_assignment_ticket_agent UNIQUE (ticket_id, agent_id),
    CONSTRAINT ck_ticket_assignment_resp
        CHECK (responsibility IN ('Primary','Secondary','Collaborator')),
    CONSTRAINT fk_ticket_assignment_ticket
        FOREIGN KEY (ticket_id)   REFERENCES dbo.ticket (ticket_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,          -- ticket gone -> assignments gone
    CONSTRAINT fk_ticket_assignment_agent
        FOREIGN KEY (agent_id)    REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,          -- preserve who worked it
    CONSTRAINT fk_ticket_assignment_assigned_by
        FOREIGN KEY (assigned_by) REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE dbo.ticket_tag (
    ticket_tag_id INT IDENTITY(1,1) NOT NULL,
    ticket_id     INT NOT NULL,
    tag_id        INT NOT NULL,
    tagged_by     INT NOT NULL,
    tagged_at     DATETIME2(0) NOT NULL
                  CONSTRAINT df_ticket_tag_tagged_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_ticket_tag            PRIMARY KEY (ticket_tag_id),
    CONSTRAINT uq_ticket_tag_ticket_tag UNIQUE (ticket_id, tag_id),
    CONSTRAINT fk_ticket_tag_ticket
        FOREIGN KEY (ticket_id) REFERENCES dbo.ticket (ticket_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,          -- ticket gone -> tags gone
    CONSTRAINT fk_ticket_tag_tag
        FOREIGN KEY (tag_id)    REFERENCES dbo.tag (tag_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,          -- tag gone -> links gone
    CONSTRAINT fk_ticket_tag_tagged_by
        FOREIGN KEY (tagged_by) REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION

);

CREATE TABLE dbo.ticket_message (
    message_id   INT IDENTITY(1,1) NOT NULL,
    ticket_id    INT NOT NULL,
    author_id    INT NOT NULL,
    message_body VARCHAR(MAX) NOT NULL,
    is_internal  BIT NOT NULL CONSTRAINT df_ticket_message_is_internal DEFAULT 0, -- public by default
    created_at   DATETIME2(0) NOT NULL
                 CONSTRAINT df_ticket_message_created_at DEFAULT SYSUTCDATETIME(),
    updated_at   DATETIME2(0) NULL,
    CONSTRAINT pk_ticket_message PRIMARY KEY (message_id),
    CONSTRAINT fk_ticket_message_ticket
        FOREIGN KEY (ticket_id) REFERENCES dbo.ticket (ticket_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,          -- ticket gone -> messages gone
    CONSTRAINT fk_ticket_message_author
        FOREIGN KEY (author_id) REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION           -- preserve authorship
);

CREATE TABLE dbo.ticket_attachment (
    attachment_id   INT IDENTITY(1,1) NOT NULL,
    message_id      INT NOT NULL,
    uploaded_by     INT NOT NULL,
    file_name       VARCHAR(255) NOT NULL,
    file_path       VARCHAR(500) NOT NULL,
    file_type       VARCHAR(50)  NULL,
    file_size_bytes BIGINT       NULL,
    uploaded_at     DATETIME2(0) NOT NULL
                    CONSTRAINT df_ticket_attachment_uploaded_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_ticket_attachment PRIMARY KEY (attachment_id),
    CONSTRAINT ck_ticket_attachment_size
        CHECK (file_size_bytes IS NULL OR file_size_bytes >= 0),
    CONSTRAINT fk_ticket_attachment_message
        FOREIGN KEY (message_id)  REFERENCES dbo.ticket_message (message_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,          -- message gone -> attachments gone
    CONSTRAINT fk_ticket_attachment_uploaded_by
        FOREIGN KEY (uploaded_by) REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);