-- Bai 1
  
CREATE TABLE Class (
    class_id VARCHAR(10) PRIMARY KEY,
    class_name VARCHAR(50) NOT NULL,
    school_year VARCHAR(20) NOT NULL
);

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL,
    class_id VARCHAR(10),
    
    CONSTRAINT fk_student_class
    FOREIGN KEY (class_id) REFERENCES Class(class_id)
);

-- Bai 2

CREATE TABLE Student (
    student_id VARCHAR(10) PRIMARY KEY UNIQUE,
    full_name VARCHAR(100) NOT NULL
);

CREATE TABLE Subjects (
    subject_id VARCHAR(10) PRIMARY KEY UNIQUE,
    subject_name VARCHAR(100) NOT NULL,
    credits INT CHECK (credits > 0)
);

-- Bai 3

CREATE TABLE Enrollment (
    student_id VARCHAR(10),
    subject_id VARCHAR(10),
    enroll_date DATE NOT NULL,

    PRIMARY KEY (student_id, subject_id),
    CONSTRAINT fk_enrollment_student
    FOREIGN KEY (student_id) REFERENCES Student(student_id),

    CONSTRAINT fk_enrollment_subject
    FOREIGN KEY (subject_id) REFERENCES Subject(subject_id)
);  