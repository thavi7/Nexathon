INSERT INTO participant
(id, name, email, password, role, created_at)
VALUES
    (10, 'Avi', 'Avi@gmail.com', '$2a$12$kELqfh7TltSegmsXloDLnOU8mxMLQp4YJaK33nFlwkxBZvtTGknqC', 'PARTICIPANT', CURRENT_DATE),
    (20, 'Ash', 'Ash@gmail.com', '$2a$12$p3X0vvPzFsCS2ITbdwwDxOXruD5nPYgtKSnwMWtpiBmWxydwO4qHa', 'PARTICIPANT', CURRENT_DATE),
    (30, 'Serena', 'Serena@gmail.com', '$2a$12$X.u1nuO8IRFM3Lwu.MOVfuoyUedqXY8Bi9pyhXwOfXUR18hWj/nNK', 'ADMIN', CURRENT_DATE),
    (40, 'Saitama', 'Saitama@gmail.com', '$2a$12$ZXx1q2mqMD6FZzFchgn8lemSI9aovZG/lDBlQjPXXYtuFoNjSaYOi', 'ADMIN', CURRENT_DATE);



INSERT INTO event
(id, title, description, start_date, end_date, mode, location)
VALUES
    (10, 'Hackathon 2026', 'National level hackathon',
     CURRENT_DATE, CURRENT_DATE + 2, 'ONLINE', 'Discord'),

    (20, 'Spring Boot Workshop', 'Backend development event',
     CURRENT_DATE, CURRENT_DATE + 1, 'OFFLINE', 'Kolkata'),

    (30, 'AI Innovation Challenge', 'Build innovative AI-powered applications',
    CURRENT_DATE, CURRENT_DATE + 3, 'ONLINE', 'Zoom'),

    (40, 'Web Development Sprint', 'Frontend and backend web development competition',
     CURRENT_DATE, CURRENT_DATE + 2, 'OFFLINE', 'Bangalore'),

    (50, 'Cloud Computing Hackfest', 'Develop scalable cloud-native solutions',
     CURRENT_DATE, CURRENT_DATE + 4, 'ONLINE', 'Microsoft Teams');


INSERT INTO team
(id, team_name)
VALUES
    (10, 'Code Warriors'),
    (20, 'Bug Hunters'),
    (30, 'Byte Masters'),
    (40, 'Algo Titans'),
    (50, 'Tech Ninjas');

