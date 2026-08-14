INSERT INTO TB_Course_info(CourseID,CourseName,StudyHour,Credit,TestSty,DeptID,PCourseID) VALUES('006','高等数学',64,6,'考试','02',NULL)
INSERT INTO TB_Student_Info(GradID,GradName,Sex,Birthday,PolicateID,NationID,IDcardNo,Grade,SpecialityNo,Tel,Email,Homeland) VALUES('2220210123','乔治皮','1','2002-02-06','03','01','110101200202060011','2021','01','13800000001','student1@example.com','山东省-东营市')
INSERT INTO TB_Tutor_Info(TutorID,TutorName,DeptID,Tel) VALUES('0006','教师D','02',ceiling(rand()*100))

UPDATE TB_Select_Course SET Score=Score*1.1
UPDATE TB_Speciality_Info SET IsUsed='True'
UPDATE TB_Student_Info SET Tel='13800000002',Email='student2@example.com' WHERE GradName='张三'
UPDATE TB_Dept_Info SET Description='研究信息科学技术' WHERE DeptName='信息科学技术学院'
DELETE FROM TB_Select_Course WHERE Score IS NULL
DELETE FROM TB_Tutor_Info WHERE TutorID='0006'
DELETE FROM TB_Select_Course

CREATE TABLE TB_Select_Course_Score(GraidID varchar(10) PRIMARY KEY,SCNum INT,AScore FLOAT)
INSERT INTO TB_Select_Course_Score(GraidID,SCNum,AScore) SELECT GradID,COUNT(CourseID),AVG(Score) FROM TB_Select_Course GROUP BY GradID

CREATE TABLE TB_Course_info1(CourseID varchar(10) PRIMARY KEY,CourseName nvarchar(50),StudyHour Smallint NOT NULL,Credit Numeric(9,1) NOT NULL,TestSty nvarchar(4) DEFAULT '考试',DeptID varchar(10),PCourseID varchar(10),FOREIGN KEY  (DeptID) REFERENCES TB_Dept_Info(DeptID),FOREIGN KEY  (PCourseID) REFERENCES TB_Course_info(CourseID))
INSERT INTO TB_Course_info1 SELECT * FROM TB_Course_info

CREATE TABLE TB_Course_info2(CourseID varchar(10) PRIMARY KEY,CourseName nvarchar(50),StudyHour Smallint NOT NULL,Credit Numeric(9,1) NOT NULL,TestSty nvarchar(4) DEFAULT '考试',DeptID varchar(10),PCourseID varchar(10),FOREIGN KEY  (DeptID) REFERENCES TB_Dept_Info(DeptID),FOREIGN KEY  (PCourseID) REFERENCES TB_Course_info(CourseID))
INSERT INTO TB_Course_info2 SELECT * FROM TB_Course_info WHERE DeptID='01'

UPDATE TB_Select_Course SET Score=Score+2 WHERE GradID IN(SELECT GradID FROM TB_Student_Info,TC_Sex WHERE TC_Sex.SexName='女' AND TB_Student_Info.Sex=TC_Sex.Sex)
UPDATE TB_Select_Course SET Score=Score+1 WHERE GradID IN(SELECT GradID FROM TB_Student_Info,TC_Sex WHERE TC_Sex.SexName='男' AND TB_Student_Info.Sex=TC_Sex.Sex)

UPDATE TB_Select_Course_Score SET AScore=(SELECT AVG(Score) FROM TB_Select_Course WHERE TB_Select_Course.GradID=TB_Select_Course_Score.GraidID GROUP BY TB_Select_Course.GradID)
UPDATE TB_Speciality_Info SET SDescription=(SELECT Description FROM TB_Dept_Info WHERE TB_Speciality_Info.DeptID=TB_Dept_Info.DeptID)

DELETE FROM TB_Select_Course WHERE TB_Select_Course.GradID IN(SELECT TB_Student_Info.GradID FROM TB_Student_Info WHERE GradName='张三')
DELETE FROM TB_Tutor_Info WHERE TB_Tutor_Info.TutorID NOT IN(SELECT TB_Select_Course.TutorID FROM TB_Select_Course)
DELETE FROM TB_Course_info WHERE TB_Course_info.CourseID NOT IN(SELECT TB_Select_Course.CourseID FROM TB_Select_Course)
