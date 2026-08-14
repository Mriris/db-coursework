/*SELECT * FROM TB_Student_Info*/
CREATE TABLE TB_Select_Course_Score(GraidID varchar(10) PRIMARY KEY,SCNum INT,AScore FLOAT)
INSERT INTO TB_Select_Course_Score(GraidID,SCNum,AScore) SELECT GradID,COUNT(CourseID),AVG(Score) FROM TB_Select_Course GROUP BY GradID

DELETE FROM TB_Select_Course WHERE TB_Select_Course.GradID IN(SELECT TB_Student_Info.GradID FROM TB_Student_Info WHERE GradName='张三')

UPDATE TB_Student_Info SET Tel='13800000002',Homeland='湖北省-仙桃市' WHERE GradName='张三'

SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C WHERE C.CourseName='数据库原理' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID INTERSECT SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C WHERE C.CourseName='数据结构' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID

SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Tutor_Info T WHERE T.TutorName='教师A' AND S.GradID=SC.GradID AND SC.TutorID=T.TutorID AND S.GradID=SC.GradID EXCEPT SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Tutor_Info T WHERE T.TutorName='教师B' AND S.GradID=SC.GradID AND SC.TutorID=T.TutorID AND S.GradID=SC.GradID

SELECT * FROM TB_Tutor_Info T WHERE EXISTS(SELECT * FROM TB_Select_Course SC WHERE EXISTS(SELECT * FROM TB_Student_Info S WHERE EXISTS(SELECT * FROM TB_Speciality_Info SPE WHERE T.TutorID=SC.TutorID AND SC.GradID=S.GradID AND S.SpecialityNo=SPE.SpecialityNo AND SPE.SpecialityName='软件工程')))

SELECT * FROM TB_Student_Info SA WHERE NOT EXISTS(SELECT * FROM TB_Select_Course SCA,TB_Select_Course SCB,TB_Student_Info SB WHERE SA.GradID=SCA.GradID AND SB.GradName='张三' AND SB.GradID=SCB.GradID AND SCA.CourseID=SCB.CourseID)

SELECT S.GradID,S.GradName,SC.CourseID,SC.Score FROM TB_Dept_Info D,TB_Student_Info S,TB_Select_Course SC,TB_Speciality_Info SPE WHERE D.DeptName='信息科学技术学院' AND D.DeptID=SPE.DeptID AND SPE.SpecialityNo=S.SpecialityNo AND S.GradID=SC.GradID

SELECT S.* FROM TB_Student_Info S WHERE S.SpecialityNo IN(SELECT SPE.SpecialityNo FROM TB_Speciality_Info SPE WHERE SPE.SpecialityName IN('软件工程')) AND S.Grade IN ('2021')



SELECT * FROM TB_Student_Info WHERE GradID='Z887475194'
