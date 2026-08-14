CREATE TABLE TC_Nation(NationID varchar(2) PRIMARY KEY,NationName nvarchar(20))
CREATE TABLE TC_Tutorlevel(TutorLevel varchar(3) PRIMARY KEY,LevelName nvarchar(20))
CREATE TABLE TC_Sex(Sex varchar(2) PRIMARY KEY,SexName nvarchar(10))
CREATE TABLE TB_Dept_Info(DeptID varchar(10) PRIMARY KEY,DeptName nvarchar(50),Description nvarchar(500))
CREATE TABLE TB_Speciality_Info(SpecialityNo varchar(8) PRIMARY KEY,SpecialityName nvarchar(50),SDescription nvarchar(400),DeptID varchar(10),FOREIGN KEY  (DeptID) REFERENCES TB_Dept_Info(DeptID))
CREATE TABLE TB_Course_info(CourseID varchar(10) PRIMARY KEY,CourseName nvarchar(50),StudyHour Smallint NOT NULL,Credit Numeric(9,1) NOT NULL,TestSty nvarchar(4) CHECK (TestSty='考试' OR TestSty='考查') DEFAULT '考试',DeptID varchar(10),Notes nvarchar(50),FOREIGN KEY  (DeptID) REFERENCES TB_Dept_Info(DeptID))
CREATE TABLE TB_Tutor_Info(TutorID varchar(10) PRIMARY KEY,TutorName nvarchar(20),Sex varchar(2) FOREIGN KEY REFERENCES TC_Sex(Sex),Category nvarchar(5) check (Category='教师' OR Category='导员') DEFAULT '教师',TutorBirthday smalldatetime,TutorLevel varchar(3),TutorDescript nvarchar(MAX),DeptID varchar(10),Email varchar(40),Tel varchar(20),FOREIGN KEY  (TutorLevel) REFERENCES TC_Tutorlevel(TutorLevel),FOREIGN KEY  (DeptID) REFERENCES TB_Dept_Info(DeptID))
CREATE TABLE TC_Class(SpecialityNo varchar(8),Grade nvarchar(4),ClassID varchar(10),InstructorID varchar(10) ,MonitorID varchar(10),FOREIGN KEY (SpecialityNo) REFERENCES TB_Speciality_Info(SpecialityNo),FOREIGN KEY (InstructorID) REFERENCES TB_Tutor_Info(TutorID))
CREATE TABLE TB_Student_Info(GradID varchar(10) PRIMARY KEY,GradName nvarchar(20),Sex varchar(2),Birthday SMALLDATETIME,NationID varchar(2),IDcardNo varchar(18),Grade nvarchar(4),ClassID varchar(10),SpecialityNo varchar(8),Tel nvarchar(20),Homeland nvarchar(50),FOREIGN KEY  (Sex) REFERENCES TC_Sex(Sex),FOREIGN KEY  (NationID) REFERENCES TC_Nation(NationID),FOREIGN KEY  (SpecialityNo) REFERENCES TB_Speciality_Info(SpecialityNo))
CREATE TABLE TB_Select_Course(GradID varchar(10),CourseID varchar(10),TutorID varchar(10),Year varchar(20),Term varchar(10),Score INT,PRIMARY KEY(GradID,CourseID,Year,Term),FOREIGN KEY  (GradID) REFERENCES TB_Student_Info(GradID),FOREIGN KEY  (CourseID) REFERENCES TB_Course_info(CourseID),FOREIGN KEY  (TutorID) REFERENCES TB_Tutor_Info(TutorID))

/*ALTER TABLE TC_Sex ADD TEST VARCHAR(10)
ALTER TABLE TC_Nation ALTER COLUMN NationName nVARCHAR(50)

CREATE TABLE TD_NewTABLE(TEST0 INT)
DROP TABLE TD_NewTABLE*/
