/*CREATE VIEW V_Course AS SELECT * FROM TB_Course_info
CREATE VIEW V_Test_Course AS SELECT * FROM TB_Course_info WHERE TB_Course_info.TestSty='考试'
CREATE VIEW V_DeptCourse AS SELECT TB_Course_info.DeptID,DeptName,CourseID,CourseName,StudyHour,Credit FROM TB_Course_info LEFT JOIN TB_Dept_Info ON(TB_Course_info.DeptID=TB_Dept_Info.DeptID)
CREATE VIEW V_StuSelCourse AS SELECT C.CourseID,C.CourseName,C.StudyHour,C.Credit,S.GradID,S.GradName,S.Grade,S.SpecialityNo,T.TutorID,T.TutorName FROM TB_Course_info C INNER JOIN TB_Dept_Info D ON(C.DeptID=D.DeptID) LEFT JOIN TB_Select_Course SC ON(C.CourseID=SC.CourseID) LEFT JOIN TB_Student_Info S ON(SC.GradID=S.GradID) LEFT JOIN TB_Tutor_Info T ON(SC.TutorID=T.TutorID) WHERE D.DeptName='信息科学技术学院'
CREATE VIEW V_TeaCourse AS SELECT DISTINCT T.TutorID,T.TutorName,SC.CourseID,C.CourseName,C.StudyHour,C.Credit,T.DeptID,D.DeptName FROM TB_Tutor_Info T LEFT JOIN TB_Select_Course SC ON(T.TutorID=SC.TutorID) LEFT JOIN TB_Course_info C ON (C.CourseID=SC.CourseID) LEFT JOIN TB_Dept_Info D ON(T.DeptID=D.DeptID)
CREATE VIEW V_StuSelectCourse AS SELECT S.GradID,S.GradName,AVG(SC.Score) Gavg,SUM(C.Credit) TotalCredit FROM TB_Student_Info S LEFT JOIN TB_Select_Course SC ON(S.GradID=SC.GradID) LEFT JOIN TB_Course_info C ON(SC.CourseID=C.CourseID) GROUP BY S.GradID,S.GradName
DROP VIEW V_Course

SELECT * FROM V_Course WHERE Credit=1 AND TestSty='考查'
SELECT * FROM V_TeaCourse WHERE TutorName='教师A'
SELECT VSC.CourseID,VSC.CourseName,VSC.SpecialityNo,SpecialityName,VSC.GradID,VSC.GradName FROM V_StuSelCourse VSC LEFT JOIN TB_Speciality_Info SPE ON(VSC.SpecialityNo=SPE.SpecialityNo) WHERE SPE.SpecialityName='软件工程' AND VSC.Grade='2021'
SELECT S.GradID,S.GradName,TC_Sex.SexName,SPE.SpecialityName FROM TB_Student_Info S,TB_Dept_Info D,TB_Speciality_Info SPE,TC_Sex WHERE S.SpecialityNo=SPE.SpecialityNo AND SPE.DeptID=D.DeptID AND D.DeptName='信息科学技术学院' AND S.Grade='2021' AND S.Sex=TC_Sex.Sex
CREATE VIEW V_TEST AS SELECT S.GradID,S.GradName,TC_Sex.SexName,SPE.SpecialityName,DeptName,Grade FROM TB_Student_Info S,TB_Dept_Info D,TB_Speciality_Info SPE,TC_Sex WHERE S.SpecialityNo=SPE.SpecialityNo AND SPE.DeptID=D.DeptID AND S.Sex=TC_Sex.Sex
SELECT * FROM V_TEST WHERE DeptName='信息科学技术学院' AND Grade='2021'

CREATE VIEW V_Stu1 AS SELECT GradID,GradName,Birthday,IDcardNo FROM TB_Student_Info
INSERT INTO V_Stu1(GradID,GradName,Birthday,IDcardNo) VALUES('2220216666','乔治皮','2002-02-06','110101200202060012')
UPDATE V_Stu1 SET GradName='Geogepee' WHERE GradID='2220216666'
DELETE FROM V_Stu1 WHERE GradID='2220216666'
CREATE VIEW V_Course_KC AS SELECT CourseID,CourseName,StudyHour,Credit,TestSty FROM TB_Course_info
INSERT INTO V_Course_KC(CourseID,CourseName,StudyHour,Credit,TestSty) VALUES('006','马克思原理',32,4,'考试')
UPDATE V_Course_KC SET CourseName='马克思主义基本原理' WHERE CourseID='006'
DELETE FROM V_Course_KC WHERE CourseID='006'

CREATE VIEW V_Stu2 AS SELECT GradID,GradName,Birthday,IDcardNo FROM TB_Student_Info WHERE SpecialityNo='02' WITH CHECK OPTION
INSERT INTO V_Stu2(GradID,GradName,Birthday,IDcardNo) VALUES('2220216666','乔治皮','2002-02-06','110101200202060012')
CREATE VIEW V_Course_KC1 AS SELECT CourseID,CourseName,StudyHour,Credit,TestSty FROM TB_Course_info WITH CHECK OPTION
INSERT INTO V_Course_KC1(CourseID,CourseName,StudyHour,Credit,TestSty) VALUES('006','马克思原理',32,4,'考查')
UPDATE V_Course_KC1 SET CourseName='马克思主义基本原理' WHERE CourseID='006'
DELETE FROM V_Course_KC1 WHERE CourseID='006'

INSERT INTO V_Course VALUES('006','马克思原理',32,4,'考查','03',NULL)*/
DELETE FROM V_StuSelectCourse WHERE GradID='2220210001'
