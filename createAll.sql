create table if not exists places(
	street_number	VARCHAR(10) NOT NULL,
    street_name		VARCHAR(50) NOT NULL,
    city			VARCHAR(50) NOT NULL,
    state			VARCHAR(50) NOT NULL,
    zipcode			VARCHAR(5) NOT NULL,
    xcord			FLOAT NOT NULL,
    ycord			FLOAT NOT NULL,
    UNIQUE (street_number, street_name, city, state, zipcode),
    PRIMARY KEY (xcord, ycord)
);

create table if not exists residences(
	xcord			FLOAT NOT NULL,
    ycord			FLOAT NOT NULL,
    PRIMARY KEY (xcord, ycord),
    FOREIGN KEY (xcord, ycord) REFERENCES places(xcord, ycord)
);


create table if not exists folks (
	person_id		CHAR(16) PRIMARY KEY,
    first_name		VARCHAR(50) NOT NULL,
    last_name		VARCHAR(50) NOT NULL,
    nickname		VARCHAR(50),
    date_of_birth	DATE NOT NULL,
    telephone1		VARCHAR(10),
    telephone2		VARCHAR(10),
    xcord			FLOAT,
    ycord			FLOAT,
    FOREIGN KEY (xcord, ycord) REFERENCES residences(xcord, ycord)
);

create table if not exists emails(
	person_id		CHAR(16) NOT NULL,
    email_address	VARCHAR(255) PRIMARY KEY,
    FOREIGN KEY (person_id) REFERENCES folks(person_id)
);

create table if not exists staff(
	person_id		CHAR(16) PRIMARY KEY,
    FOREIGN KEY (person_id) REFERENCES folks(person_id)
);

create table if not exists clerks(
	person_id		CHAR(16) PRIMARY KEY,
    FOREIGN KEY (person_id) REFERENCES staff(person_id)
);

create table if not exists monitors(
	person_id		CHAR(16) PRIMARY KEY,
    FOREIGN KEY (person_id) REFERENCES staff(person_id)
);

create table if not exists voting_centers(
	xcord			FLOAT NOT NULL,
    ycord			FLOAT NOT NULL,
    acronym			CHAR(4) UNIQUE NOT NULL,
    FOREIGN KEY (xcord, ycord) REFERENCES places(xcord, ycord),
    PRIMARY KEY (xcord, ycord)
);

create table if not exists schedules(
	person_id		CHAR(16) PRIMARY KEY,
    start			DATETIME NOT NULL,
    end				DATETIME NOT NULL,
    CHECK(start < end),
    acronym			CHAR(4) NOT NULL,
    FOREIGN KEY (person_id) REFERENCES staff(person_id),
    FOREIGN KEY (acronym) REFERENCES voting_centers(acronym)
);

create table if not exists operating_periods(
	acronym			CHAR(4) NOT NULL,
    open			DATETIME NOT NULL,
    close			DATETIME NOT NULL,
    CHECK(open < close),
    PRIMARY KEY(acronym, open, close),
    FOREIGN KEY (acronym) REFERENCES voting_centers(acronym)
);

create table if not exists ballots(
	shortname		CHAR(4) PRIMARY KEY,
    question		TEXT NOT NULL,
    open			DATETIME NOT NULL,
    close			DATETIME NOT NULL,
    CHECK(open < close)
);

create table if not exists choice(
	shortname		CHAR(4) NOT NULL,
    ChoiceValue ENUM('YES', 'NO', 'ABSTAIN'),
    PRIMARY KEY(shortname, ChoiceValue),
    FOREIGN KEY (shortname) REFERENCES ballots(shortname)
);

create table if not exists voting_registry(
	registration_id	INT PRIMARY KEY,
    person_id		CHAR(16) NOT NULL,
    acronym			CHAR(4) NOT NULL,
    date			DATE NOT NULL,
    shortname		CHAR(4) NOT NULL,
    FOREIGN KEY (person_id) REFERENCES folks(person_id),
    FOREIGN KEY (acronym) REFERENCES voting_centers(acronym),
    FOREIGN KEY (shortname) REFERENCES ballots(shortname),
    UNIQUE (person_id, acronym, date, shortname)
);

create table if not exists casted_votes(
	shortname		char(4) NOT NULL,
    registration_id	INT NOT NULL,
    date		DATETIME NOT NULL,
    VoteChoice ENUM('YES', 'NO', 'ABSTAIN'),
    UNIQUE (shortname, registration_id, date),
    FOREIGN KEY (shortname) REFERENCES ballots(shortname),
    FOREIGN KEY (registration_id) REFERENCES voting_registry(registration_id)
);

