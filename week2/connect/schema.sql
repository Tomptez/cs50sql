CREATE TABLE IF NOT EXISTS users (
    "id" INTEGER,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "username" TEXT NOT NULL UNIQUE,
    "password" TEXT NOT NULL,
    PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS schools (
    "id" INTEGER,
    "name" TEXT NOT NULL,
    "type" TEXT NOT NULL,
    "location" TEXT NOT NULL,
    "year_founded" NUMERIC,
    PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS companies (
    "id" INTEGER,
    "name" TEXT NOT NULL UNIQUE,
    "industry" TEXT,
    "location" TEXT NOT NULL,
    PRIMARY KEY("id")
);

CREATE TABLE IF NOT EXISTS connection (
    "id" INTEGER,
    "person_A_id" INTEGER,
    "person_B_id" INTEGER,
    PRIMARY KEY("id"),
    FOREIGN KEY("person_A_id") REFERENCES users("id"),
    FOREIGN KEY("person_B_id") REFERENCES users("id")
);

CREATE TABLE IF NOT EXISTS school_affiliation (
    "id" INTEGER,
    "user_id" INTEGER,
    "school_id" INTEGER,
    "start_date" NUMERIC NOT NULL,
    "end_date" NUMERIC NOT NULL,
    "type_degree" TEXT NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("user_id") REFERENCES users("id"),
    FOREIGN KEY("school_id") REFERENCES schools("id")
);

CREATE TABLE IF NOT EXISTS company_affiliation (
    "id" INTEGER,
    "user_id" INTEGER,
    "company_id" INTEGER,
    "start_date" NUMERIC NOT NULL,
    "end_date" NUMERIC NOT NULL,
    "title" TEXT NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("user_id") REFERENCES users("id"),
    FOREIGN KEY("company_id") REFERENCES companies("id")
);
