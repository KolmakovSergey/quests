CREATE SCHEMA quests;

CREATE TABLE quests.users(
    id              SERIAL                   PRIMARY KEY,
    version         BIGINT          NOT NULL DEFAULT 1,
    user_name       VARCHAR(50)     NOT NULL CHECK(
        char_length(user_name) BETWEEN 3 AND 50
    ),
    password        VARCHAR         NOT NULL CHECK(
        char_length(password) > 8   
        AND password ~ '[0-9]'         
        AND password ~ '[A-Z]'                    
        AND password ~ '[a-z]'          
        AND password ~ '[^a-zA-Z0-9]'   
    ),
    email           VARCHAR(100)             CHECK(
        char_length(email) BETWEEN 3 AND 255   
        AND email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
    ),
    phone           VARCHAR(12)              CHECK(
        phone ~ '^\+[0-9]+$'
        AND char_length(phone) BETWEEN 10 AND 15),
    registrated_at  TIMESTAMPTZ     NOT NULL
);

CREATE TABLE quests.statuses(
    id              SERIAL                   PRIMARY KEY,
    name            VARCHAR(20)     NOT NULL CHECK(
        char_length(name) BETWEEN 3 AND 20
    )
);

CREATE TABLE quests.tasks(
    id              BIGSERIAL                PRIMARY KEY,
    version         BIGINT          NOT NULL DEFAULT 1,
    title           VARCHAR(255)    NOT NULL CHECK(
        char_length(title) BETWEEN 3 AND 255
    ),
    description     VARCHAR(1000),
    position        INT             NOT NULL DEFAULT 1,
    created_at      TIMESTAMPTZ     NOT NULL
    CHECK(
        created_at <= now()
    ),
    updated_at      TIMESTAMPTZ     NOT NULL,
    CHECK(
        updated_at >= created_at
        AND updated_at <= now()
    ),
    user_id         INTEGER         NOT NULL REFERENCES quests.users(id),
    status_id       INTEGER         NOT NULL REFERENCES quests.statuses(id)
);

