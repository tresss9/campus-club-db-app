-- Campus Club & Event Management Database (MySQL)


-- Drop in reverse dependency order so the script can be re-run

-- ===================== TABLES =====================

create table Student (
    student_id  int,
    name        varchar(50)  not null,
    email       varchar(80)  not null unique,
    department  varchar(40),
    year        int,
    primary key (student_id)
);

create table Club (
    club_id       int,
    name          varchar(50) not null,
    category      varchar(30),
    founded_date  date,
    advisor       varchar(50),
    primary key (club_id)
);

create table Venue (
    venue_id  int,
    building  varchar(40) not null,
    room      varchar(10) not null,
    capacity  int         not null check (capacity > 0),
    primary key (venue_id),
    unique (building, room)
);

create table EventType (
    type_id      int,
    name         varchar(30) not null unique,
    description  varchar(200),
    primary key (type_id)
);

create table Event (
    event_id       int,
    type_id        int          not null,
    title          varchar(100) not null,
    description    varchar(200),
    start_time     datetime     not null,
    end_time       datetime     not null,
    max_attendees  int          check (max_attendees > 0),
    primary key (event_id),
    foreign key (type_id) references EventType (type_id),
    check (end_time > start_time)
);

create table Membership (
    student_id  int,
    club_id     int,
    role        varchar(30) default 'member',
    joined_at   date,
    primary key (student_id, club_id),
    foreign key (student_id) references Student (student_id) on delete cascade,
    foreign key (club_id)    references Club (club_id)       on delete cascade
);

create table EventHost (
    event_id  int,
    club_id   int,
    is_lead   boolean not null default false,
    primary key (event_id, club_id),
    foreign key (event_id) references Event (event_id) on delete cascade,
    foreign key (club_id)  references Club (club_id)   on delete cascade
);

create table EventVenue (
    event_id    int,
    venue_id    int,
    start_time  datetime not null,
    end_time    datetime not null,
    primary key (event_id, venue_id),
    foreign key (event_id) references Event (event_id) on delete cascade,
    foreign key (venue_id) references Venue (venue_id),
    check (end_time > start_time)
);

create table Registration (
    student_id     int,
    event_id       int,
    registered_at  datetime not null,
    attended       boolean  not null default false,
    rating         int      check (rating between 1 and 5),
    primary key (student_id, event_id),
    foreign key (student_id) references Student (student_id) on delete cascade,
    foreign key (event_id)   references Event (event_id)     on delete cascade
);

-- ===================== SAMPLE DATA =====================

insert into Student values
 (1, 'Anu',    'anu@campus.edu',    'CS',       2),
 (2, 'Bat',    'bat@campus.edu',    'CS',       3),
 (3, 'Chen',   'chen@campus.edu',   'EE',       1),
 (4, 'Dana',   'dana@campus.edu',   'Business', 4),
 (5, 'Emi',    'emi@campus.edu',    'Design',   2),
 (6, 'Farid',  'farid@campus.edu',  'EE',       3),
 (7, 'Gerel',  'gerel@campus.edu',  'CS',       1),
 (8, 'Hana',   'hana@campus.edu',   'Business', 2);

insert into Club values
 (1, 'Coding Club', 'Technology', '2018-09-01', 'Prof. Lin'),
 (2, 'Robotics',    'Technology', '2019-03-15', 'Prof. Wang'),
 (3, 'Music Club',  'Arts',       '2015-10-10', 'Prof. Chen');

insert into Venue values
 (1, 'Engineering', 'E101', 5),
 (2, 'Engineering', 'E102', 4),
 (3, 'Arts',        'Hall', 10);

insert into EventType values
 (1, 'Workshop',    'Hands-on session'),
 (2, 'Competition', 'Contest with prizes'),
 (3, 'Concert',     'Live performance');

insert into Event values
 (1, 1, 'Python Basics',  'Intro workshop',  '2026-10-05 18:00', '2026-10-05 20:00', 5),
 (2, 2, 'Robot Race',     'Co-hosted race',  '2026-10-20 13:00', '2026-10-20 17:00', 9),
 (3, 3, 'Autumn Concert', 'Live music',      '2026-11-02 19:00', '2026-11-02 21:00', 10),
 (4, 1, 'SQL Night',      'Query practice',  '2026-11-18 18:00', '2026-11-18 20:00', 4),
 (5, 1, 'Arduino Lab',    'Sensors and LEDs','2027-01-12 18:00', '2027-01-12 20:00', 5);

insert into Membership values
 (1, 1, 'president', '2025-09-10'),
 (1, 2, 'member',    '2025-09-12'),
 (2, 1, 'member',    '2025-09-15'),
 (3, 2, 'president', '2025-09-20'),
 (4, 3, 'president', '2025-10-01'),
 (5, 3, 'member',    '2026-02-01'),
 (6, 2, 'member',    '2026-02-10'),
 (7, 1, 'member',    '2026-09-08'),
 (8, 1, 'member',    '2026-09-09'),
 (8, 3, 'member',    '2026-09-09');   -- Hana: 2 clubs, never attends

insert into EventHost values
 (1, 1, true),
 (2, 2, true),
 (2, 1, false),   -- co-hosted
 (3, 3, true),
 (4, 1, true),
 (5, 2, true);

insert into EventVenue values
 (1, 1, '2026-10-05 18:00', '2026-10-05 20:00'),
 (2, 1, '2026-10-20 13:00', '2026-10-20 17:00'),
 (2, 2, '2026-10-20 13:00', '2026-10-20 17:00'),   -- two venues
 (3, 3, '2026-11-02 19:00', '2026-11-02 21:00'),
 (4, 2, '2026-11-18 18:00', '2026-11-18 20:00'),
 (5, 1, '2027-01-12 18:00', '2027-01-12 20:00');

insert into Registration values
 (1, 1, '2026-10-01 10:00', true,  5),
 (2, 1, '2026-10-01 11:00', true,  4),
 (7, 1, '2026-10-02 09:00', true,  5),
 (8, 1, '2026-10-02 10:00', false, null),
 (1, 2, '2026-10-10 10:00', true,  4),
 (3, 2, '2026-10-10 11:00', true,  5),
 (6, 2, '2026-10-11 12:00', true,  3),
 (2, 2, '2026-10-12 12:00', false, null),
 (4, 3, '2026-10-25 10:00', true,  5),
 (5, 3, '2026-10-25 11:00', true,  4),
 (1, 3, '2026-10-26 12:00', false, null),
 (8, 3, '2026-10-27 12:00', false, null),
 (2, 4, '2026-11-10 10:00', true,  4),
 (7, 4, '2026-11-11 10:00', true,  5),
 (3, 5, '2026-12-01 10:00', false, null);   -- upcoming event

