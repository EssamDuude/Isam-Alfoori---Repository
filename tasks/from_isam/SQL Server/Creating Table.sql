Create database HelpDesk;

use HelpDesk;

create table role (
role_id int identity (1,1) not null,
role_name varchar(20) not null,
description varchar(50),
created_at datetime2(0) not null constraint df_role_created_at default sysutcdatetime(),
CONSTRAINT pk_role           PRIMARY KEY (role_id),
    CONSTRAINT uq_role_role_name UNIQUE (role_name)
    );

CREATE TABLE dbo.department (
    department_id   INT IDENTITY(1,1) NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    location        VARCHAR(100) NULL,
    created_at      DATETIME2(0) NOT NULL
                    CONSTRAINT df_department_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_department                 PRIMARY KEY (department_id),
    CONSTRAINT uq_department_department_name UNIQUE (department_name)
);

CREATE TABLE dbo.users (
    user_id       INT IDENTITY(1,1) NOT NULL,
    role_id       INT NOT NULL,
    department_id INT NULL,
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL,
    email         VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone         VARCHAR(20)  NULL,
    is_active     BIT NOT NULL
                  CONSTRAINT df_users_is_active DEFAULT 1,
    created_at    DATETIME2(0) NOT NULL
                  CONSTRAINT df_users_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_users       PRIMARY KEY (user_id),
    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT fk_users_role
        FOREIGN KEY (role_id)       REFERENCES dbo.role (role_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_users_department
        FOREIGN KEY (department_id) REFERENCES dbo.department (department_id)
        ON DELETE SET NULL  ON UPDATE NO ACTION
);


CREATE TABLE dbo.team (
    team_id       INT IDENTITY(1,1) NOT NULL,
    department_id INT NOT NULL,
    team_name     VARCHAR(100) NOT NULL,
    description   VARCHAR(255) NULL,
    created_at    DATETIME2(0) NOT NULL
                  CONSTRAINT df_team_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_team           PRIMARY KEY (team_id),
    CONSTRAINT uq_team_team_name UNIQUE (team_name),
    CONSTRAINT fk_team_department
        FOREIGN KEY (department_id) REFERENCES dbo.department (department_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);

CREATE TABLE dbo.team_member (
    team_member_id INT IDENTITY(1,1) NOT NULL,
    team_id        INT NOT NULL,
    user_id        INT NOT NULL,
    team_role      VARCHAR(50) NULL,
    joined_at      DATE NOT NULL
                   CONSTRAINT df_team_member_joined_at DEFAULT (CAST(SYSUTCDATETIME() AS DATE)),
    is_active      BIT NOT NULL
                   CONSTRAINT df_team_member_is_active DEFAULT 1,
    CONSTRAINT pk_team_member           PRIMARY KEY (team_member_id),
    CONSTRAINT uq_team_member_team_user UNIQUE (team_id, user_id),
    CONSTRAINT fk_team_member_team
        FOREIGN KEY (team_id) REFERENCES dbo.team (team_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,
    CONSTRAINT fk_team_member_user
        FOREIGN KEY (user_id) REFERENCES dbo.users (user_id)
        ON DELETE CASCADE ON UPDATE NO ACTION
);

CREATE TABLE dbo.asset (
    asset_id      INT IDENTITY(1,1) NOT NULL,
    asset_tag     VARCHAR(50)  NOT NULL,
    asset_type    VARCHAR(50)  NOT NULL,
    serial_number VARCHAR(100) NULL,
    model         VARCHAR(100) NULL,
    status        VARCHAR(30)  NOT NULL
                  CONSTRAINT df_asset_status DEFAULT 'In Stock',
    assigned_to   INT NULL,
    purchased_at  DATE NULL,
    CONSTRAINT pk_asset           PRIMARY KEY (asset_id),
    CONSTRAINT uq_asset_asset_tag UNIQUE (asset_tag),
    CONSTRAINT ck_asset_status
        CHECK (status IN ('In Stock','Assigned','In Repair','Retired','Lost')),
    CONSTRAINT fk_asset_user
        FOREIGN KEY (assigned_to) REFERENCES dbo.users (user_id)
        ON DELETE SET NULL ON UPDATE NO ACTION
);

CREATE TABLE dbo.ticket (
    ticket_id     INT IDENTITY(1,1) NOT NULL,
    ticket_number VARCHAR(30)  NOT NULL,
    requester_id  INT NOT NULL,
    team_id       INT NOT NULL,
    asset_id      INT NULL,
    title         VARCHAR(200) NOT NULL,
    description   VARCHAR(MAX) NULL,
    category      VARCHAR(50)  NOT NULL
                  CONSTRAINT df_ticket_category DEFAULT 'Other',
    priority      VARCHAR(20)  NOT NULL
                  CONSTRAINT df_ticket_priority DEFAULT 'Medium',
    status        VARCHAR(30)  NOT NULL
                  CONSTRAINT df_ticket_status   DEFAULT 'Open',
    created_at    DATETIME2(0) NOT NULL
                  CONSTRAINT df_ticket_created_at DEFAULT SYSUTCDATETIME(),
    updated_at    DATETIME2(0) NULL,
    closed_at     DATETIME2(0) NULL,

    CONSTRAINT pk_ticket               PRIMARY KEY (ticket_id),
    CONSTRAINT uq_ticket_ticket_number UNIQUE (ticket_number),
    CONSTRAINT ck_ticket_priority
        CHECK (priority IN ('Low','Medium','High','Critical')),
    CONSTRAINT ck_ticket_status
        CHECK (status IN ('Open','In Progress','On Hold','Resolved','Closed','Cancelled')),
    CONSTRAINT ck_ticket_category
        CHECK (category IN ('Hardware','Software','Network','Account','Access','Other')),
    CONSTRAINT ck_ticket_closed_at
        CHECK (status <> 'Closed' OR closed_at IS NOT NULL),
    CONSTRAINT fk_ticket_requester
        FOREIGN KEY (requester_id) REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_ticket_team
        FOREIGN KEY (team_id)      REFERENCES dbo.team (team_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_ticket_asset
        FOREIGN KEY (asset_id)     REFERENCES dbo.asset (asset_id)
        ON DELETE SET NULL ON UPDATE NO ACTION
);

CREATE TABLE dbo.ticket_sla (
    sla_id                INT IDENTITY(1,1) NOT NULL,
    ticket_id             INT NOT NULL,
    target_response_min   INT NOT NULL,
    target_resolution_min INT NOT NULL,
    first_response_at     DATETIME2(0) NULL,
    resolved_at           DATETIME2(0) NULL,
    breached              BIT NOT NULL
                          CONSTRAINT df_ticket_sla_breached DEFAULT 0,
    CONSTRAINT pk_ticket_sla        PRIMARY KEY (sla_id),
    CONSTRAINT uq_ticket_sla_ticket UNIQUE (ticket_id),
    CONSTRAINT ck_ticket_sla_response   CHECK (target_response_min   > 0),
    CONSTRAINT ck_ticket_sla_resolution CHECK (target_resolution_min > 0),
    CONSTRAINT fk_ticket_sla_ticket
        FOREIGN KEY (ticket_id) REFERENCES dbo.ticket (ticket_id)
        ON DELETE CASCADE ON UPDATE NO ACTION
);

CREATE TABLE dbo.ticket_assignment (
    assignment_id  INT IDENTITY(1,1) NOT NULL,
    ticket_id      INT NOT NULL,
    technician_id  INT NOT NULL,
    assigned_by    INT NOT NULL,
    assigned_at    DATETIME2(0) NOT NULL
                   CONSTRAINT df_ticket_assignment_assigned_at DEFAULT SYSUTCDATETIME(),
    responsibility VARCHAR(50) NOT NULL
                   CONSTRAINT df_ticket_assignment_responsibility DEFAULT 'Primary',
    status         VARCHAR(50) NOT NULL
                   CONSTRAINT df_ticket_assignment_status DEFAULT 'Active',
    CONSTRAINT pk_ticket_assignment             PRIMARY KEY (assignment_id),
    CONSTRAINT uq_ticket_assignment_ticket_tech UNIQUE (ticket_id, technician_id),
    CONSTRAINT ck_ticket_assignment_resp
        CHECK (responsibility IN ('Primary','Secondary','Reviewer')),
    CONSTRAINT ck_ticket_assignment_status
        CHECK (status IN ('Active','Completed','Reassigned','Cancelled')),
    CONSTRAINT fk_ticket_assignment_ticket
        FOREIGN KEY (ticket_id)     REFERENCES dbo.ticket (ticket_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,
    CONSTRAINT fk_ticket_assignment_technician
        FOREIGN KEY (technician_id) REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_ticket_assignment_assigned_by
        FOREIGN KEY (assigned_by)   REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);


CREATE TABLE dbo.ticket_comment (
    comment_id  INT IDENTITY(1,1) NOT NULL,
    ticket_id   INT NOT NULL,
    user_id     INT NOT NULL,
    content     VARCHAR(MAX) NOT NULL,
    is_internal BIT NOT NULL
                CONSTRAINT df_ticket_comment_is_internal DEFAULT 0,
    created_at  DATETIME2(0) NOT NULL
                CONSTRAINT df_ticket_comment_created_at DEFAULT SYSUTCDATETIME(),
    updated_at  DATETIME2(0) NULL,
    CONSTRAINT pk_ticket_comment PRIMARY KEY (comment_id),
    CONSTRAINT fk_ticket_comment_ticket
        FOREIGN KEY (ticket_id) REFERENCES dbo.ticket (ticket_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,
    CONSTRAINT fk_ticket_comment_user
        FOREIGN KEY (user_id)   REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION
);






