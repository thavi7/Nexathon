INSERT INTO participant
(id, name, email, password, role, created_at)
VALUES
    (1, 'Abhisek', 'abhisek@gmail.com', '$2a$11$x7Acn61ElYWUV.1Q3psaFeH4/E0rH50I9i.P3Sh/kejJU7wCUjlM6', 'PARTICIPANT', CURRENT_DATE),
    (2, 'Rahul', 'rahul@gmail.com', '$2a$11$wd71yM/CjiBXi8Lffpi0J.bMZWx086x3Tllv81taBVlYgRSFdEX4y', 'PARTICIPANT', CURRENT_DATE),
    (3, 'Sneha', 'sneha@gmail.com', '$2a$11$8CY6oRATiiSrEcr.CWFh5.z0HmwLDdKMOOZSmQ/.yW/PEAjsp1qpa', 'ADMIN', CURRENT_DATE),
    (4, 'Admin', 'admin@gmail.com', '$2a$11$2kmRgwcGs7aYyLsf251lYeYVrK0HOFLyyfgXyQk4rkVAFKmuueBGa', 'ADMIN', CURRENT_DATE);



INSERT INTO event
(id, title, description, start_date, end_date, mode, location)
VALUES
    (1, 'Hackathon 2026', 'National level hackathon',
     CURRENT_DATE, CURRENT_DATE + 2, 'ONLINE', 'Discord'),

    (2, 'Spring Boot Workshop', 'Backend development event',
     CURRENT_DATE, CURRENT_DATE + 1, 'OFFLINE', 'Kolkata'),

    (3, 'AI Innovation Challenge', 'Build innovative AI-powered applications',
    CURRENT_DATE, CURRENT_DATE + 3, 'ONLINE', 'Zoom'),

    (4, 'Web Development Sprint', 'Frontend and backend web development competition',
     CURRENT_DATE, CURRENT_DATE + 2, 'OFFLINE', 'Bangalore'),

    (5, 'Cloud Computing Hackfest', 'Develop scalable cloud-native solutions',
     CURRENT_DATE, CURRENT_DATE + 4, 'ONLINE', 'Microsoft Teams');


INSERT INTO team
(id, team_name)
VALUES
    (1, 'Code Warriors'),
    (2, 'Bug Hunters'),
    (3, 'Byte Masters'),
    (4, 'Algo Titans'),
    (5, 'Tech Ninjas');

