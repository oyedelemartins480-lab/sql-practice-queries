CREATE TABLE students (id INTEGER PRIMARY KEY, name TEXT NOT NULL, department TEXT, level INTEGER);
CREATE TABLE courses (code TEXT PRIMARY KEY, title TEXT, units INTEGER);
CREATE TABLE results (student_id INTEGER REFERENCES students(id), code TEXT REFERENCES courses(code),
                      score INTEGER CHECK (score BETWEEN 0 AND 100), PRIMARY KEY (student_id, code));

INSERT INTO students VALUES (1,'Ada','Computer Science',200), (2,'Bola','Computer Science',200),
  (3,'Chidi','Information Systems',100), (4,'Dayo','Computer Science',300);
INSERT INTO courses VALUES ('CSC201','Programming',3), ('CSC205','Discrete Structures',2), ('GST101','Use of English',2);
INSERT INTO results VALUES (1,'CSC201',82), (1,'CSC205',74), (2,'CSC201',55), (2,'CSC205',38), (3,'GST101',67);
