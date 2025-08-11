Идентификация Сущностей и Атрибутов:
    1. Студенты (Students):
    2. Предметы (Subjects):
    3. Преподаватели (Tutors):
    4. Расписание (Schedule):
    5. Успеваемость (Marks):

Проектирование Таблиц:
1. Table Name: Students
   Description: Хранит информацию о студентах.
   Attributes:
        StudentID: INT, PK, NOT NULL, UNIQUE
        StudentName: VARCHAR(100), NOT NULL, UNIQUE
    Constraints: 
        PK_Students: PRIMARY KEY (StudentID)
        UQ_StudentName: UNIQUE
2. Table Name: Subjects
   Description: Хранит информацию о предметах.
   Attributes:
        SubjectID: INT, PK, NOT NULL, UNIQUE
        SubjectName: VARCHAR(255), NOT NULL
    Constraints: 
        PK_Subjects: PRIMARY KEY(SubjectID)
3. Table Name: Tutors
   Description: Хранит информацию о преподавателях.
   Attributes:
        TutorID: INT, PK, NOT NULL, UNIQUE
        TutorName: VARCHAR(100)
    Constraints:
        PK_Tutors: PRIMARY KEY(TutorID)
4. Table name: Schedule
   Description: Хранит информацию о расписании.
   Attributes:
        ScheduleID: INT, PK, NOT NULL, UNIQUE
        SubjectID: INT, NOT NULL, FK
        TutorID: INT, NOT NULL, FK
        Day: VARCHAR(10), NOT NULL
        StartTime: TIME, NOT NULL
        EndTime: TIME, NOT NULL
    Constraints: 
        PK_Schedule: PRIMARY KEY(ScheduleID)
        FK_Schedule_Subjects: FOREIGN KEY(SubjectID) REFERENCES Subjects(SubjectID)
        FK_Schedule_Tutors: FOREIGN KEY(TutorID) REFERENCES Tutors(TutorID)
5. Table Name: Marks
   Description: Хранит информацию об успеваемости.
   Attributes:
        MarkID: INT, PK, NOT NULL, UNIQUE
        Mark: INT, NOT NULL, CHECK Mark < 11
        StudentID: INT, NOT NULL, FK
        SubjectID: INT, NOT NULL, FK
    Constraints:
        PK_Marks: PRIMARY KEY(MarkID)
        FK_Marks_Students: FOREIGN KEY(StudentID) REFERENCES Students(StudentID)
        FK_Marks_Subjects: FOREIGN KEY(SubjectID) REFERENCES Subjects(SubjectID)
6. Table Name: TutorsSubjects
   Description: Таблица для реализации связи многие-ко-многим. Связывает преподавателей и их предмет.
   Attributes:
        TutorsSubjectsID: INT, PK, NOT NULL, UNIQUE
        TutorID: FK, INT, NOT NULL
        SubjectID: FK, INT, NOT NULL
        Constraints: 
        PK_TutorsSubjects: PRIMARY KEY(TutorsSubjectsID)
        FK_TutorsSubjects_Tutors: FOREING KEY(TutorID) REFERENCES Tutors(TutorID)
        FK_TutorsSubjects_Subjects: FOREIGN KEY(Subjects) REFERENCES Subjects(SubjectID)
Взаимосвязи: 
1. Студенты (Students) и Оценки (Marks)
        Тип связи: Один-ко-многим
        Описание:
                Один студент может иметь множество оценок.
                Каждая оценка принадлежит только одному студенту.
                Marks.StudentID является внешним ключом, ссылающимся на Students.StudentID
2. Предметы (Subjects) и Оценки (Marks)
        Тип связи: Один-ко-многим
        Описание:
                По одному предмету может быть множество оценок.
                Каждая оценка относится только к одному предмету.
                Marks.SubjectID является внешним ключом, ссылающимся на Subjects.SubjectID 
3.  Преподаватели (Tutors) и Расписание (Schedule)
        Тип связи: Один-ко-многим
        Описание:
                Один преподаватель может вести занятия в разное время.
                Каждая запись в расписании относится к одному преподавателю.
                Schedule.TutorID является внешним ключом, ссылающимся на Tutors.TutorID
4.  Предметы (Subjects) и Расписание (Schedule)
        Тип связи: Один-ко-многим
        Описание:
                Один предмет может проводиться в разные дни/время.
                Каждая запись в расписании относится к одному предмету.
                Schedule.SubjectID является внешним ключом, ссылающимся на Subjects.SubjectID
5.  Преподаватели (Tutors) и Предметы (Subjects) — св
        Тип связи: Многие-ко-многим
        Описание:
                Один преподаватель может вести несколько предметов.
                Один предмет может преподаваться несколькими преподавателями.
                Промежуточная таблица TutorsSubjects содержит составной ключ (TutorID, SubjectID).
