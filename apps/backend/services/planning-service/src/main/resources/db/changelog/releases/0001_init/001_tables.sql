--liquibase formatted sql

--changeset syncturtle:0001-001-create-table-projects labels:planning
CREATE TABLE projects (
    created_at                  TIMESTAMPTZ NOT NULL,
    updated_at                  TIMESTAMPTZ NOT NULL,
    id                          UUID PRIMARY KEY,
    name                        VARCHAR(255) NOT NULL,
    description                 TEXT,
    network                     INTEGER NOT NULL DEFAULT 0,
    identifier                  VARCHAR(12) NOT NULL,
    default_assignee_id         UUID,
    project_lead_id             UUID,
    workspace_id                UUID NOT NULL,
    estimate_id                 UUID,
    default_state_id            UUID,
    logo_props                  JSONB NOT NULL DEFAULT '{}'::jsonb,
    archived_at                 TIMESTAMPTZ,
    timezone                    VARCHAR(64) NOT NULL DEFAULT 'UTC',
    cover_image_asset_id        UUID,
    created_by_id               UUID,
    updated_by_id               UUID,
    deleted_at                  TIMESTAMPTZ,
    version                     BIGINT NOT NULL
);
--rollback DROP TABLE IF EXISTS projects;

--changeset syncturtle:0001-002-create-table-project-members labels:planning
CREATE TABLE project_members (
    created_at                  TIMESTAMPTZ NOT NULL,
    updated_at                  TIMESTAMPTZ NOT NULL,
    id                          UUID PRIMARY KEY,
    role                        INTEGER NOT NULL DEFAULT 15,
    member_id                   UUID NOT NULL,
    project_id                  UUID NOT NULL,
    workspace_membership_id     UUID NOT NULL,
    is_active                   BOOLEAN NOT NULL DEFAULT TRUE,
    created_by_id               UUID,
    updated_by_id               UUID,
    deleted_at                  TIMESTAMPTZ,
    version                     BIGINT NOT NULL
);
--rollback DROP TABLE IF EXISTS project_members;

--changeset syncturtle:0001-003-create-table-project-member-invites labels:planning
CREATE TABLE project_member_invites (
    created_at                  TIMESTAMPTZ NOT NULL,
    updated_at                  TIMESTAMPTZ NOT NULL,
    id                          UUID PRIMARY KEY,
    email                       VARCHAR(255) NOT NULL,
    project_id                  UUID NOT NULL,
    role                        INTEGER NOT NULL DEFAULT 15,
    issuer_user_id              UUID NOT NULL,
    token_hash                  BYTEA NOT NULL,
    status                      VARCHAR(16) NOT NULL DEFAULT 'PENDING',
    expires_at                  TIMESTAMPTZ NOT NULL,
    accepted_at                 TIMESTAMPTZ,
    accepted_by_id              UUID,
    revoked_at                  TIMESTAMPTZ,
    workspace_invitation_id     UUID,
    message                     TEXT,
    created_by_id               UUID,
    updated_by_id               UUID,
    deleted_at                  TIMESTAMPTZ,
    version                     BIGINT NOT NULL
);
--rollback DROP TABLE IF EXISTS project_member_invites;

--changeset syncturtle:0001-004-create-table-states labels:planning
CREATE TABLE states (
    created_at                  TIMESTAMPTZ NOT NULL,
    updated_at                  TIMESTAMPTZ NOT NULL,
    id                          UUID PRIMARY KEY,
    name                        VARCHAR(80) NOT NULL,
    description                 TEXT NOT NULL,
    color                       VARCHAR(32),
    project_id                  UUID NOT NULL,
    state_group                 VARCHAR(16) NOT NULL,
    is_default                  BOOLEAN NOT NULL DEFAULT FALSE,
    sort_order                  NUMERIC(20,6) NOT NULL DEFAULT 65535,
    created_by_id               UUID,
    updated_by_id               UUID,
    deleted_at                  TIMESTAMPTZ,
    version                     BIGINT NOT NULL
);
--rollback DROP TABLE IF EXISTS states;

--changeset syncturtle:0001-005-create-table-issue-counters labels:planning
CREATE TABLE issue_counters (
    created_at                  TIMESTAMPTZ NOT NULL,
    updated_at                  TIMESTAMPTZ NOT NULL,
    id                          UUID PRIMARY KEY,
    project_id                  UUID NOT NULL,
    next_sequence               BIGINT NOT NULL DEFAULT 1,
    created_by_id               UUID,
    updated_by_id               UUID,
    deleted_at                  TIMESTAMPTZ,
    version                     BIGINT NOT NULL
);
--rollback DROP TABLE IF EXISTS issue_counters;

--changeset syncturtle:0001-006-create-table-issues labels:planning
CREATE TABLE issues (
    created_at                  TIMESTAMPTZ NOT NULL,
    updated_at                  TIMESTAMPTZ NOT NULL,
    id                          UUID PRIMARY KEY,
    name                        VARCHAR(255) NOT NULL,
    description                 TEXT,
    priority                    VARCHAR(16) NOT NULL DEFAULT 'NONE',
    start_date                  DATE,
    target_date                 DATE,
    sequence_id                 BIGINT NOT NULL,
    parent_id                   UUID,
    project_id                  UUID NOT NULL,
    state_id                    UUID,
    completed_at                TIMESTAMPTZ,
    sort_order                  NUMERIC(20,6) NOT NULL DEFAULT 65535,
    kind                        VARCHAR(16) NOT NULL DEFAULT 'TASK',
    archived_at                 TIMESTAMPTZ,
    created_by_id               UUID,
    updated_by_id               UUID,
    deleted_at                  TIMESTAMPTZ,
    version                     BIGINT NOT NULL
);
--rollback DROP TABLE IF EXISTS issues;

--changeset syncturtle:0001-007-create-table-labels labels:planning
CREATE TABLE labels (
    created_at                  TIMESTAMPTZ NOT NULL,
    updated_at                  TIMESTAMPTZ NOT NULL,
    id                          UUID PRIMARY KEY,
    name                        VARCHAR(80) NOT NULL,
    description                 TEXT,
    project_id                  UUID NOT NULL,
    color                       VARCHAR(32),
    created_by_id               UUID,
    updated_by_id               UUID,
    deleted_at                  TIMESTAMPTZ,
    version                     BIGINT NOT NULL
);
--rollback DROP TABLE IF EXISTS labels;