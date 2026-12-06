DROP TABLE IF EXISTS review, equipment_requirement, hall_equipment, equipment, training_booking,
    training, training_type, visit, payment, subscription, subscription_type, client, trainer, hall, club CASCADE;

CREATE TABLE club (
    club_id   INTEGER PRIMARY KEY,
    name      VARCHAR(100) NOT NULL,
    address   VARCHAR(200) NOT NULL,
    phone     VARCHAR(20),
    schedule  VARCHAR(100)
);

CREATE TABLE hall (
    hall_id   INTEGER PRIMARY KEY,
    club_id   INTEGER NOT NULL REFERENCES club(club_id),
    name      VARCHAR(100) NOT NULL,
    capacity  INTEGER NOT NULL CHECK (capacity > 0)
);

CREATE TABLE trainer (
    trainer_id     INTEGER PRIMARY KEY,
    club_id        INTEGER NOT NULL REFERENCES club(club_id),
    full_name      VARCHAR(100) NOT NULL,
    phone          VARCHAR(20),
    specialization VARCHAR(100)
);

CREATE TABLE client (
    client_id         INTEGER PRIMARY KEY,
    full_name         VARCHAR(100) NOT NULL,
    birth_date        DATE,
    phone             VARCHAR(20),
    email             VARCHAR(100),
    registration_date DATE NOT NULL
);

CREATE TABLE subscription_type (
    subscription_type_id INTEGER PRIMARY KEY,
    name                 VARCHAR(100) NOT NULL,
    duration_days        INTEGER NOT NULL,
    visits_limit         INTEGER,      
    price                NUMERIC(10,2) NOT NULL
);

CREATE TABLE subscription (
    subscription_id      INTEGER PRIMARY KEY,
    client_id            INTEGER NOT NULL REFERENCES client(client_id),
    subscription_type_id INTEGER NOT NULL REFERENCES subscription_type(subscription_type_id),
    club_id              INTEGER NOT NULL REFERENCES club(club_id),
    start_date           DATE NOT NULL,
    end_date             DATE NOT NULL,
    status               VARCHAR(20) NOT NULL
);

CREATE TABLE payment (
    payment_id      INTEGER PRIMARY KEY,
    subscription_id INTEGER NOT NULL REFERENCES subscription(subscription_id),
    amount          NUMERIC(10,2) NOT NULL,
    payment_date    DATE NOT NULL,
    status          VARCHAR(20) NOT NULL
);

CREATE TABLE visit (
    visit_id        INTEGER PRIMARY KEY,
    client_id       INTEGER NOT NULL REFERENCES client(client_id),
    hall_id         INTEGER NOT NULL REFERENCES hall(hall_id),
    subscription_id INTEGER NOT NULL REFERENCES subscription(subscription_id),
    visit_datetime  TIMESTAMP NOT NULL
);

CREATE TABLE training_type (
    training_type_id INTEGER PRIMARY KEY,
    name             VARCHAR(100) NOT NULL,
    duration         INTEGER NOT NULL,
    category         VARCHAR(50),
    description      VARCHAR(200)
);

CREATE TABLE training (
    training_id      INTEGER PRIMARY KEY,
    training_type_id INTEGER NOT NULL REFERENCES training_type(training_type_id),
    trainer_id       INTEGER NOT NULL REFERENCES trainer(trainer_id),
    hall_id          INTEGER NOT NULL REFERENCES hall(hall_id),
    start_datetime   TIMESTAMP NOT NULL,
    end_datetime     TIMESTAMP NOT NULL,
    max_participants INTEGER NOT NULL
);

CREATE TABLE training_booking (
    training_id INTEGER NOT NULL REFERENCES training(training_id),
    client_id   INTEGER NOT NULL REFERENCES client(client_id),
    status      VARCHAR(20) NOT NULL,
    booked_at   TIMESTAMP NOT NULL,
    valid       BOOLEAN NOT NULL,
    PRIMARY KEY (training_id, client_id)
);

CREATE TABLE equipment (
    equipment_id INTEGER PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    description  VARCHAR(200),
    category     VARCHAR(50)
);

CREATE TABLE hall_equipment (
    hall_id      INTEGER NOT NULL REFERENCES hall(hall_id),
    equipment_id INTEGER NOT NULL REFERENCES equipment(equipment_id),
    quantity     INTEGER NOT NULL,
    PRIMARY KEY (hall_id, equipment_id)
);

CREATE TABLE equipment_requirement (
    requirement_id   INTEGER PRIMARY KEY,
    training_type_id INTEGER NOT NULL REFERENCES training_type(training_type_id),
    equipment_id     INTEGER NOT NULL REFERENCES equipment(equipment_id),
    quantity         INTEGER NOT NULL
);

CREATE TABLE review (
    review_id         INTEGER PRIMARY KEY,
    client_id         INTEGER NOT NULL REFERENCES client(client_id),
    trainer_id        INTEGER NOT NULL REFERENCES trainer(trainer_id),
    club_id           INTEGER NOT NULL REFERENCES club(club_id),
    rating            INTEGER NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment           VARCHAR(300),
    creation_datetime TIMESTAMP NOT NULL
);
