CREATE DATABASE DocumentManagement;

use DocumentManagement;

DROP TABLE IF EXISTS dbo.document_lock;
DROP TABLE IF EXISTS dbo.document_share;
DROP TABLE IF EXISTS dbo.document_version;
DROP TABLE IF EXISTS dbo.document;
DROP TABLE IF EXISTS dbo.folder;
DROP TABLE IF EXISTS dbo.group_member;
DROP TABLE IF EXISTS dbo.user_group;
DROP TABLE IF EXISTS dbo.users;
DROP TABLE IF EXISTS dbo.department;
DROP TABLE IF EXISTS dbo.role;

CREATE TABLE dbo.role (
    role_id     INT IDENTITY(1,1) NOT NULL,
    role_name   VARCHAR(50)  NOT NULL,
    description VARCHAR(255) NULL,
    created_at  DATETIME2(0) NOT NULL
                CONSTRAINT df_role_created_at DEFAULT SYSUTCDATETIME(),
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
    role_id       INT NOT NULL,                 -- every user must have a role
    department_id INT NULL,                     -- a user may be unassigned to a dept
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL,
    email         VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active     BIT NOT NULL
                  CONSTRAINT df_users_is_active DEFAULT 1,
    created_at    DATETIME2(0) NOT NULL
                  CONSTRAINT df_users_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_users       PRIMARY KEY (user_id),
    CONSTRAINT uq_users_email UNIQUE (email),
    CONSTRAINT fk_users_role
        FOREIGN KEY (role_id)       REFERENCES dbo.role (role_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,   -- keep role while it is in use
    CONSTRAINT fk_users_department
        FOREIGN KEY (department_id) REFERENCES dbo.department (department_id)
        ON DELETE SET NULL  ON UPDATE NO ACTION    -- dept removed -> user stays, link cleared
);

CREATE TABLE dbo.user_group (
    group_id      INT IDENTITY(1,1) NOT NULL,
    group_name    VARCHAR(100) NOT NULL,
    department_id INT NOT NULL,                 -- a group always belongs to a department
    description   VARCHAR(255) NULL,
    created_at    DATETIME2(0) NOT NULL
                  CONSTRAINT df_user_group_created_at DEFAULT SYSUTCDATETIME(),
    CONSTRAINT pk_user_group            PRIMARY KEY (group_id),
    CONSTRAINT uq_user_group_group_name UNIQUE (group_name),
    CONSTRAINT fk_user_group_department
        FOREIGN KEY (department_id) REFERENCES dbo.department (department_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION    -- block deleting a dept that still owns groups
);

CREATE TABLE dbo.group_member (
    group_member_id INT IDENTITY(1,1) NOT NULL,
    group_id        INT NOT NULL,
    user_id         INT NOT NULL,
    group_role      VARCHAR(50) NULL,
    joined_at       DATE NOT NULL
                    CONSTRAINT df_group_member_joined_at DEFAULT (CAST(SYSUTCDATETIME() AS DATE)),
    is_active       BIT NOT NULL
                    CONSTRAINT df_group_member_is_active DEFAULT 1,
    CONSTRAINT pk_group_member           PRIMARY KEY (group_member_id),
    CONSTRAINT uq_group_member_grp_user  UNIQUE (group_id, user_id),  -- no duplicate membership
    CONSTRAINT ck_group_member_group_role
        CHECK (group_role IS NULL OR group_role IN ('Member','Manager','Owner','Guest')),
    CONSTRAINT fk_group_member_group
        FOREIGN KEY (group_id) REFERENCES dbo.user_group (group_id)
        ON DELETE CASCADE ON UPDATE NO ACTION,     -- group gone -> memberships gone
    CONSTRAINT fk_group_member_user
        FOREIGN KEY (user_id)  REFERENCES dbo.users (user_id)
        ON DELETE CASCADE ON UPDATE NO ACTION      -- user gone -> memberships gone
);

CREATE TABLE dbo.folder (
    folder_id        INT IDENTITY(1,1) NOT NULL,
    department_id    INT NOT NULL,
    parent_folder_id INT NULL,                  -- NULL => root folder
    created_by       INT NOT NULL,
    folder_name      VARCHAR(150) NOT NULL,
    folder_path      VARCHAR(500) NULL,
    is_public        BIT NOT NULL
                     CONSTRAINT df_folder_is_public DEFAULT 0,
    created_at       DATETIME2(0) NOT NULL
                     CONSTRAINT df_folder_created_at DEFAULT SYSUTCDATETIME(),
    updated_at       DATETIME2(0) NULL,

    CONSTRAINT pk_folder PRIMARY KEY (folder_id),
   
    CONSTRAINT uq_folder_parent_name UNIQUE (parent_folder_id, folder_name),
    CONSTRAINT fk_folder_department
        FOREIGN KEY (department_id)    REFERENCES dbo.department (department_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,
    CONSTRAINT fk_folder_parent
        FOREIGN KEY (parent_folder_id) REFERENCES dbo.folder (folder_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,   -- self-FK: cascade not allowed; block orphaning
    CONSTRAINT fk_folder_created_by
        FOREIGN KEY (created_by)       REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION    -- preserve folder ownership record
);

CREATE TABLE dbo.document (
    document_id        INT IDENTITY(1,1) NOT NULL,
    folder_id          INT NOT NULL,
    created_by         INT NOT NULL,
    title              VARCHAR(200) NOT NULL,
    description        VARCHAR(MAX) NULL,
    status             VARCHAR(30)  NOT NULL
                       CONSTRAINT df_document_status DEFAULT 'Draft',
    current_version_no INT NOT NULL
                       CONSTRAINT df_document_current_version_no DEFAULT 0,
    created_at         DATETIME2(0) NOT NULL
                       CONSTRAINT df_document_created_at DEFAULT SYSUTCDATETIME(),
    updated_at         DATETIME2(0) NULL,
    CONSTRAINT pk_document PRIMARY KEY (document_id),
    CONSTRAINT ck_document_status
        CHECK (status IN ('Draft','Active','Archived','Deleted')),
    CONSTRAINT ck_document_current_version_no
        CHECK (current_version_no >= 0),
    CONSTRAINT fk_document_folder
        FOREIGN KEY (folder_id)  REFERENCES dbo.folder (folder_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION,   -- block deleting a folder that still holds documents
    CONSTRAINT fk_document_created_by
        FOREIGN KEY (created_by) REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION    -- preserve authorship
);

CREATE TABLE dbo.document_version (
        version_id      INT IDENTITY(1,1) NOT NULL,
        document_id     INT NOT NULL,
        uploaded_by     INT NOT NULL,
        version_number  INT NOT NULL,
        file_name       VARCHAR(255) NOT NULL,
        file_path       VARCHAR(500) NOT NULL,
        file_type       VARCHAR(50)  NULL,
        file_size_bytes BIGINT       NULL,
        checksum        VARCHAR(64)  NULL,
        change_note     VARCHAR(MAX) NULL,
        created_at      DATETIME2(0) NOT NULL
                        CONSTRAINT df_document_version_created_at DEFAULT SYSUTCDATETIME(),
        CONSTRAINT pk_document_version        PRIMARY KEY (version_id),
        CONSTRAINT uq_document_version_doc_no UNIQUE (document_id, version_number), -- no duplicate version no
        CONSTRAINT ck_document_version_number
            CHECK (version_number > 0),
        CONSTRAINT ck_document_version_size
            CHECK (file_size_bytes IS NULL OR file_size_bytes >= 0),
        CONSTRAINT fk_document_version_document
            FOREIGN KEY (document_id) REFERENCES dbo.document (document_id)
            ON DELETE CASCADE   ON UPDATE NO ACTION,   -- document gone -> its versions gone
        CONSTRAINT fk_document_version_uploaded_by
            FOREIGN KEY (uploaded_by) REFERENCES dbo.users (user_id)
            ON DELETE NO ACTION ON UPDATE NO ACTION    -- preserve who uploaded the version
    );

    CREATE TABLE dbo.document_share (
    share_id         INT IDENTITY(1,1) NOT NULL,
    document_id      INT NOT NULL,
    user_id          INT NOT NULL,
    permission_level VARCHAR(20) NOT NULL
                     CONSTRAINT df_document_share_permission DEFAULT 'Viewer',
    shared_by        INT NOT NULL,
    shared_at        DATETIME2(0) NOT NULL
                     CONSTRAINT df_document_share_shared_at DEFAULT SYSUTCDATETIME(),
    expires_at       DATETIME2(0) NULL,          -- NULL => never expires
    is_active        BIT NOT NULL
                     CONSTRAINT df_document_share_is_active DEFAULT 1,
    CONSTRAINT pk_document_share           PRIMARY KEY (share_id),
    CONSTRAINT uq_document_share_doc_user  UNIQUE (document_id, user_id), -- one share row per (doc,user)
    CONSTRAINT ck_document_share_permission
        CHECK (permission_level IN ('Viewer','Commenter','Editor','Owner')),
    CONSTRAINT fk_document_share_document
        FOREIGN KEY (document_id) REFERENCES dbo.document (document_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,   -- document gone -> its shares gone
    CONSTRAINT fk_document_share_user
        FOREIGN KEY (user_id)     REFERENCES dbo.users (user_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,   -- shared-with user gone -> share gone
    CONSTRAINT fk_document_share_shared_by
        FOREIGN KEY (shared_by)   REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION    -- preserve who shared (and avoid 2nd cascade path)
);

CREATE TABLE dbo.document_lock (
    lock_id     INT IDENTITY(1,1) NOT NULL,
    document_id INT NOT NULL,
    locked_by   INT NOT NULL,
    locked_at   DATETIME2(0) NOT NULL
                CONSTRAINT df_document_lock_locked_at DEFAULT SYSUTCDATETIME(),
    expires_at  DATETIME2(0) NULL,              -- NULL => no automatic expiry
    reason      VARCHAR(255) NULL,
    CONSTRAINT pk_document_lock          PRIMARY KEY (lock_id),
    CONSTRAINT uq_document_lock_document UNIQUE (document_id),   -- enforces 0..1 lock per document
    CONSTRAINT fk_document_lock_document
        FOREIGN KEY (document_id) REFERENCES dbo.document (document_id)
        ON DELETE CASCADE   ON UPDATE NO ACTION,   -- document gone -> its lock gone
    CONSTRAINT fk_document_lock_locked_by
        FOREIGN KEY (locked_by)   REFERENCES dbo.users (user_id)
        ON DELETE NO ACTION ON UPDATE NO ACTION    -- preserve who holds/held the lock
);

