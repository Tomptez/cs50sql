CREATE TABLE IF NOT EXISTS users (
    `id` INT AUTO_INCREMENT,
    `first_name` VARCHAR(64) NOT NULL,
    `last_name` VARCHAR(64) NOT NULL,
    `username` VARCHAR(32) NOT NULL UNIQUE,
    `password` VARCHAR(64) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE IF NOT EXISTS schools (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR(32) NOT NULL,
    `type` VARCHAR(16) NOT NULL,
    `location` VARCHAR(32) NOT NULL,
    `year_founded` NUMERIC,
    PRIMARY KEY(`id`)
);

CREATE TABLE IF NOT EXISTS companies (
    `id` INT AUTO_INCREMENT,
    `name` VARCHAR(32) NOT NULL UNIQUE,
    `industry` VARCHAR(32),
    `location` VARCHAR(32) NOT NULL,
    PRIMARY KEY(`id`)
);

CREATE TABLE IF NOT EXISTS connection (
    `id` INT AUTO_INCREMENT,
    `person_A_id` INT,
    `person_B_id` INT,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`person_A_id`) REFERENCES users(`id`),
    FOREIGN KEY(`person_B_id`) REFERENCES users(`id`)
);

CREATE TABLE IF NOT EXISTS school_affiliation (
    `id` INT AUTO_INCREMENT,
    `user_id` INT NOT NULL,
    `school_id` INT NOT NULL,
    `start_date` NUMERIC NOT NULL,
    `end_date` NUMERIC NOT NULL,
    `type_degree` ENUM('BA', 'MA', 'PhD', 'Professor') NOT NULL,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`user_id`) REFERENCES users(`id`),
    FOREIGN KEY(`school_id`) REFERENCES schools(`id`)
);

CREATE TABLE IF NOT EXISTS company_affiliation (
    `id` INT AUTO_INCREMENT,
    `user_id` INT NOT NULL,
    `company_id` INT NOT NULL,
    `start_date` DATE NOT NULL,
    `end_date` DATE NOT NULL,
    `title` SET('CEO', 'Chairman', 'Secretary', 'Worker', 'Manager', 'HR Department', 'Employee') NOT NULL,
    PRIMARY KEY(`id`),
    FOREIGN KEY(`user_id`) REFERENCES users(`id`),
    FOREIGN KEY(`company_id`) REFERENCES companies(`id`)
);
