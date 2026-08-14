-- =====================================================================
-- 实验二 数据查询（DBTestBed 数据库）
-- 内容：SQL 基本查询与高级查询，共约 109 条语句
-- 说明：本文件由实验报告中的查询语句整理而来，人名/学号等均为化名
-- =====================================================================

-- =====================================================================
-- 一、基本查询
-- =====================================================================

-- (1) 单表投影查询
-- 查询所有学生的所有信息
SELECT * FROM TB_Student_Info
-- 查询所有课程的课程名称、学时、学分和考核方式
SELECT CourseName,StudyHour,Credit,TestSty FROM TB_Course_info
-- 查询所有学院的学院号和学院名称
SELECT DeptID,DeptName FROM TB_Dept_Info

-- (2) 单表单条件查询
-- 查询年级为 2021 级的学生姓名、email 及家庭住址
SELECT GradName,Email,Homeland FROM TB_Student_Info WHERE Grade='2021'
-- 查询课程名为'数据库原理'的课程信息
SELECT * FROM TB_Course_info WHERE CourseName='数据库原理'
-- 消除取值重复的行（DISTINCT）：查询选修了课程的学生学号
SELECT DISTINCT GradID FROM TB_Select_Course
-- 比较大小：查询选修课程成绩大于 80 分的学生学号
SELECT GradID FROM TB_Select_Course WHERE Score>80
-- 确定范围（BETWEEN...AND...）：查询年龄在 19-21 之间的学生信息
SELECT * FROM TB_Student_Info
WHERE DATEDIFF(yyyy,Birthday,GETDATE()) BETWEEN 19 AND 21
-- 确定集合（IN）：查询民族代码为'01'、'03'或'04'的学生信息
SELECT * FROM TB_Student_Info WHERE NationID IN (01,03,04)
-- 字符匹配（LIKE）：查询课程名称含有'数据'的课程信息
SELECT * FROM TB_Course_info WHERE CourseName LIKE '%数据%'
-- NULL 值的判定：查询选修了课程但还没有成绩的学号及课程号
SELECT GradID,CourseID FROM TB_Select_Course WHERE Score IS NULL
-- 查询职称为'011'的教师 ID 和姓名
SELECT TutorID,TutorName FROM TB_Tutor_Info WHERE TutorLevel=011

-- (3) 单表多条件查询
-- 查询学院代码为'01'、职称代码为'011'的所有老师
SELECT * FROM TB_Tutor_Info WHERE DeptID=01 AND TutorLevel=011
-- 查询 1970 与 1975 之间出生或姓名中第二个字为'德'的教师代码和姓名
SELECT TutorID,TutorName FROM TB_Tutor_Info
WHERE TutorName LIKE '_德%' OR YEAR(TutorBirthday) BETWEEN 1970 AND 1975
-- 查询年龄大于 18 岁的男生的学号、姓名、身份证号信息
SELECT GradID,GradName,IDcardNo FROM TB_Student_Info
WHERE DATEDIFF(yyyy,Birthday,GETDATE())>18 AND Sex=1

-- (4) 查询结果排序
-- 按学号降序排列学生信息
SELECT * FROM TB_Student_Info ORDER BY GradID DESC
-- 按课程代码升序、成绩降序排列学生选课信息
SELECT * FROM TB_Select_Course ORDER BY CourseID,Score DESC
-- 按性别升序、身份证号降序排列学生信息
SELECT * FROM TB_Student_Info ORDER BY Sex,IDcardNo DESC

-- (5) 两表连接查询（笛卡尔积）
SELECT * FROM TB_Student_Info,TC_Nation
SELECT * FROM TB_Tutor_Info,TC_Tutorlevel
SELECT * FROM TB_Student_Info,TB_Select_Course
SELECT * FROM TB_Student_Info,TC_Policate

-- (6) 两表连接查询（非等值连接）
-- 查询比学生年龄小的教师信息及相应的学生信息
SELECT * FROM TB_Tutor_Info,TB_Student_Info
WHERE DATEDIFF(yyyy,TB_Tutor_Info.TutorBirthday,TB_Student_Info.Birthday)<0
-- 查询出生日期比学生小的教师信息及相应的学生信息
SELECT * FROM TB_Tutor_Info,TB_Student_Info
WHERE TB_Tutor_Info.TutorBirthday<TB_Student_Info.Birthday
-- 查询年龄比学生大的教师姓名、出生日期及相应的学生姓名、出生日期
SELECT TB_Tutor_Info.TutorName,TB_Tutor_Info.TutorBirthday,
       TB_Student_Info.GradName,TB_Student_Info.Birthday
FROM TB_Tutor_Info,TB_Student_Info
WHERE DATEDIFF(yyyy,TB_Tutor_Info.TutorBirthday,TB_Student_Info.Birthday)>0

-- (7) 两表连接查询（一般等值连接）
-- 查询学生'张三'的所有信息以及所在专业信息
SELECT * FROM TB_Student_Info,TB_Speciality_Info
WHERE TB_Student_Info.GradName='张三'
  AND TB_Student_Info.SpecialityNo=TB_Speciality_Info.SpecialityNo
-- 查询民族为'汉族'所有学生的信息及其所属民族代码和民族名称
SELECT TB_Student_Info.*,TC_Nation.NationID,TC_Nation.NationName
FROM TB_Student_Info,TC_Nation
WHERE TC_Nation.NationName='汉族'
  AND TB_Student_Info.NationID=TC_Nation.NationID
-- 查询与某个学生同龄的教师信息及相应的学生信息
SELECT * FROM TB_Tutor_Info,TB_Student_Info
WHERE TB_Tutor_Info.TutorBirthday=TB_Student_Info.Birthday
-- 查询性别为'女'所有学生的学生信息及其所属性别信息
SELECT * FROM TB_Student_Info,TC_Sex
WHERE TB_Student_Info.Sex=TC_Sex.Sex AND TC_Sex.SexName='女'

-- (8) 两表连接查询（自然连接和投影）
-- 查询所有学生的学号、姓名、所在专业的代码和专业名称
SELECT TB_Student_Info.GradID,TB_Student_Info.GradName,
       TB_Student_Info.SpecialityNo,TB_Speciality_Info.SpecialityName
FROM TB_Student_Info,TB_Speciality_Info
WHERE TB_Student_Info.SpecialityNo=TB_Speciality_Info.SpecialityNo
-- 查询所有专业所在的院系代码、院系名称、专业代码和专业名称
SELECT TB_Dept_Info.DeptID,TB_Dept_Info.DeptName,
       TB_Speciality_Info.SpecialityNo,TB_Speciality_Info.SpecialityName
FROM TB_Dept_Info,TB_Speciality_Info
WHERE TB_Dept_Info.DeptID=TB_Speciality_Info.DeptID
-- 查询性别为'女'所有学生的学号、姓名、性别号及其所属性别的名称
SELECT TB_Student_Info.GradID,TB_Student_Info.GradName,
       TB_Student_Info.Sex,TC_Sex.SexName
FROM TB_Student_Info,TC_Sex
WHERE TB_Student_Info.Sex=TC_Sex.Sex AND TC_Sex.SexName='女'

-- (9) 单表自身连接查询
-- 查询与'张三'在同一个专业的学生的姓名、电话、email 和家庭住址
SELECT B.GradName,B.Tel,B.Email,B.Homeland
FROM TB_Student_Info A,TB_Student_Info B
WHERE A.GradName='张三' AND A.SpecialityNo=B.SpecialityNo
-- 查询'数据库原理'课程的先修课程的课程号和名称
SELECT B.CourseID,B.CourseName FROM TB_Course_info A,TB_Course_info B
WHERE A.CourseName='数据库原理' AND A.PCourseID=B.CourseID
-- 查询与'教师A'老师在同一个学院的老师的姓名
SELECT B.TutorName FROM TB_Tutor_Info A,TB_Tutor_Info B
WHERE A.TutorName='教师A' AND A.DeptID=B.DeptID

-- (10) 三表连接查询
-- 查询'信息科学技术学院'2021 级所有学生的学号、姓名、性别代码和专业名称
SELECT TB_Student_Info.GradID,TB_Student_Info.GradName,
       TB_Student_Info.Sex,TB_Speciality_Info.SpecialityName
FROM TB_Dept_Info,TB_Student_Info,TB_Speciality_Info
WHERE TB_Dept_Info.DeptName='信息科学技术学院'
  AND TB_Speciality_Info.DeptID=TB_Dept_Info.DeptID
  AND TB_Student_Info.SpecialityNo=TB_Speciality_Info.SpecialityNo
  AND TB_Student_Info.Grade=2021
-- 查询姓名为'张三'的学生的学号、姓名、性别名称和民族名称
SELECT S.GradID,S.GradName,TC_Sex.SexName,N.NationName
FROM TB_Student_Info S,TC_Sex,TC_Nation N
WHERE S.GradName='张三' AND S.Sex=TC_Sex.Sex AND S.NationID=N.NationID
-- 查询选修'数据库原理'课程的学生学号、姓名及成绩
SELECT S.GradID,S.GradName,SC.Score
FROM TB_Student_Info S,TB_Course_info C,TB_Select_Course SC
WHERE C.CourseName='数据库原理' AND C.CourseID=SC.CourseID AND SC.GradID=S.GradID
-- 查询讲授'数据库原理'课程的任课教师的教师号、姓名、学时及成绩
SELECT T.TutorID,T.TutorName,C.StudyHour,SC.Score
FROM TB_Tutor_Info T,TB_Course_info C,TB_Select_Course SC
WHERE C.CourseName='数据库原理' AND C.CourseID=SC.CourseID AND SC.TutorID=T.TutorID
-- 查询姓名为'李四'的学生的学号、姓名、政治面貌名称和专业名称
SELECT S.GradID,S.GradName,P.Policatename,SP.SpecialityName
FROM TB_Student_Info S,TC_Policate P,TB_Speciality_Info SP
WHERE S.GradName='李四' AND S.PolicateID=P.Policateid
  AND S.SpecialityNo=SP.SpecialityNo

-- (11) 四表连接查询
-- 查询'信息科学技术学院'2021 级所有学生的学号、姓名、年龄、专业名称以及民族名称
SELECT S.GradID,S.GradName,DATEDIFF(yyyy,Birthday,GETDATE()) 年龄,
       SP.SpecialityName,N.NationName
FROM TB_Student_Info S,TB_Speciality_Info SP,TB_Dept_Info D,TC_Nation N
WHERE D.DeptName='信息科学技术学院'
  AND D.DeptID=SP.DeptID
  AND SP.SpecialityNo=S.SpecialityNo
  AND S.Grade=2021
  AND S.NationID=N.NationID
-- 查询选修'数据库原理'课程的学生学号、姓名、选课成绩以及任课教师姓名和电话
SELECT S.GradID,S.GradName,SC.Score,T.TutorName,T.Tel
FROM TB_Student_Info S,TB_Select_Course SC,TB_Tutor_Info T,TB_Course_info C
WHERE C.CourseName='数据库原理'
  AND C.CourseID=SC.CourseID AND SC.TutorID=T.TutorID AND SC.GradID=S.GradID
-- 查询'信息科学技术学院'的教师所讲授的课程号、课程名、教师号、教师名
SELECT C.CourseID,C.CourseName,T.TutorID,T.TutorName
FROM TB_Select_Course SC,TB_Tutor_Info T,TB_Course_info C,TB_Dept_Info D
WHERE DeptName='信息科学技术学院'
  AND D.DeptID=T.DeptID AND T.TutorID=SC.TutorID AND SC.CourseID=C.CourseID
-- 查询'信息科学技术学院'学生的学号、姓名及所选课程的课号和成绩
SELECT S.GradID,S.GradName,SC.CourseID,SC.Score
FROM TB_Dept_Info D,TB_Student_Info S,TB_Select_Course SC,TB_Speciality_Info SPE
WHERE D.DeptName='信息科学技术学院'
  AND D.DeptID=SPE.DeptID AND SPE.SpecialityNo=S.SpecialityNo AND S.GradID=SC.GradID
-- 查询'信息科学技术学院'所有学生的学号、姓名、专业名称以及政治面貌名称
SELECT S.GradID,S.GradName,SPE.SpecialityName,P.Policatename
FROM TB_Student_Info S,TB_Speciality_Info SPE,TB_Dept_Info D,TC_Policate P
WHERE D.DeptName='信息科学技术学院'
  AND D.DeptID=SPE.DeptID AND SPE.SpecialityNo=S.SpecialityNo
  AND S.PolicateID=P.Policateid

-- (12) 五表连接查询
-- 查询'信息科学技术学院'的教师姓名及其所讲授课程名称、学分、选课学生姓名和成绩
SELECT T.TutorName,C.CourseName,C.Credit,S.GradName,SC.Score
FROM TB_Tutor_Info T LEFT JOIN TB_Select_Course SC ON(T.TutorID=SC.TutorID)
LEFT JOIN TB_Course_info C ON(SC.CourseID=C.CourseID)
LEFT JOIN TB_Student_Info S ON(S.GradID=SC.GradID)
LEFT JOIN TB_Dept_Info D ON(D.DeptID=T.DeptID)
WHERE D.DeptName='信息科学技术学院'
-- 查询开课院系与任课教师均属'信息科学技术学院'的授课信息
SELECT T.TutorName,C.CourseName,C.Credit,S.GradName,SC.Score
FROM TB_Tutor_Info T LEFT JOIN TB_Select_Course SC ON(T.TutorID=SC.TutorID),
     TB_Course_info C,TB_Student_Info S,TB_Dept_Info D
WHERE D.DeptName='信息科学技术学院' AND D.DeptID=T.DeptID
  AND D.DeptID=C.DeptID AND T.TutorID=SC.TutorID
  AND SC.CourseID=C.CourseID AND SC.GradID=S.GradID
-- 查询任课教师为'信息科学技术学院'的授课信息（教师姓名、课程名称、课时、学生姓名和选课时间）
SELECT T.TutorName,C.CourseName,C.StudyHour,S.GradName,SC.SelCourseDate
FROM TB_Tutor_Info T,TB_Select_Course SC,TB_Course_info C,
     TB_Student_Info S,TB_Dept_Info D
WHERE D.DeptName='信息科学技术学院'
  AND D.DeptID=C.DeptID AND T.TutorID=SC.TutorID
  AND SC.CourseID=C.CourseID AND SC.GradID=S.GradID

-- (13) 更复杂表间连接查询
-- 查询开课院系为'信息科学技术学院'的教师授课信息（教师姓名、职称名称、课程名称、学分、学生姓名和成绩）
SELECT T.TutorName,L.LevelName,C.CourseName,C.Credit,S.GradName,SC.Score
FROM TC_Tutorlevel L,TB_Tutor_Info T,TB_Select_Course SC,
     TB_Course_info C,TB_Student_Info S,TB_Dept_Info D
WHERE D.DeptName='信息科学技术学院'
  AND T.TutorLevel=L.TutorLevel AND D.DeptID=T.DeptID AND D.DeptID=C.DeptID
  AND T.TutorID=SC.TutorID AND SC.CourseID=C.CourseID AND SC.GradID=S.GradID
-- 查询选修'数据库原理'的学生学号、姓名、政治面貌、课程、成绩、任课教师及职称信息
SELECT S.GradID,S.GradName,P.Policatename,C.CourseID,C.CourseName,SC.Score,
       T.TutorID,T.TutorName,T.TutorBirthday,T.TutorLevel,L.LevelName
FROM TC_Policate P,TC_Tutorlevel L,TB_Student_Info S,TB_Select_Course SC,
     TB_Tutor_Info T,TB_Course_info C
WHERE C.CourseName='数据库原理'
  AND C.CourseID=SC.CourseID AND SC.TutorID=T.TutorID AND SC.GradID=S.GradID
  AND S.PolicateID=P.Policateid AND T.TutorLevel=L.TutorLevel

-- =====================================================================
-- 二、高级查询
-- =====================================================================

-- 1. 常用 SQL 函数
-- 统计'2021'级'软件工程'专业有多少人
SELECT COUNT(*) FROM TB_Student_Info S,TB_Speciality_Info SPE
WHERE GRADE='2021' AND S.SpecialityNo=SPE.SpecialityNo AND SpecialityName='软件工程'
-- 求选修'教师A'老师讲授的'数据库原理'课程成绩的最高分
SELECT MAX(Score)
FROM TB_Select_Course SC,TB_Tutor_Info T,TB_Course_info C
WHERE T.TutorName='教师A' AND C.CourseName='数据库原理'
  AND C.CourseID=SC.CourseID AND SC.TutorID=T.TutorID
-- 求'教师B'老师讲授的'数据结构'课程的平均成绩
SELECT AVG(Score)
FROM TB_Select_Course SC,TB_Tutor_Info T,TB_Course_info C
WHERE T.TutorName='教师B' AND C.CourseName='数据结构'
  AND C.CourseID=SC.CourseID AND SC.TutorID=T.TutorID
-- 统计'教师C'老师讲授的'C语言程序设计'课程成绩优秀人数（>=90）
SELECT COUNT(*)
FROM TB_Select_Course SC,TB_Tutor_Info T,TB_Course_info C
WHERE T.TutorName='教师C' AND C.CourseName='C语言程序设计'
  AND C.CourseID=SC.CourseID AND SC.TutorID=T.TutorID AND Score>=90
-- 查询'2021'级'软件工程'所有学生的学号、姓名、性别、年龄
SELECT S.GradID,S.GradName,TC_Sex.SexName,DATEDIFF(yyyy,Birthday,GETDATE()) 年龄
FROM TC_Sex,TB_Student_Info S,TB_Speciality_Info SPE
WHERE SPE.SpecialityName='软件工程' AND SPE.SpecialityNo=S.SpecialityNo
  AND S.Grade=2021 AND S.Sex=TC_Sex.Sex
-- 查询学生电话号码号段在'137'、'138'的学生信息
SELECT * FROM TB_Student_Info
WHERE LEFT(Tel,3)='137' OR LEFT(Tel,3)='138'
-- 查询身份证号码后四位相同的学生信息
SELECT * FROM TB_Student_Info A,TB_Student_Info B
WHERE RIGHT(A.IDcardNo,4)=RIGHT(B.IDcardNo,4) AND A.IDcardNo!=B.IDcardNo
-- 查询在同一个月份出生的学生信息（用 > 折半，避免 A-B 与 B-A 重复）
SELECT * FROM TB_Student_Info A,TB_Student_Info B
WHERE DATEDIFF(m,A.Birthday,B.Birthday)=0 AND A.GradID>B.GradID
-- 查询已经选课但还没有成绩的学生
SELECT S.GradID,S.GradName,SC.CourseID
FROM TB_Student_Info S,TB_Select_Course SC
WHERE S.GradID=SC.GradID AND SC.Score IS NULL
-- 求本学期开始第一天到今天的天数
SELECT DATEDIFF(d,'2023-01-20',GETDATE())
-- 查询姓'张'的学生信息
SELECT * FROM TB_Student_Info WHERE LEFT(GradName,1)='张'

-- 2. 不带分组过滤条件的分组统计查询
-- 统计每个学生选修课程的总学分
SELECT S.GradID,S.GradName,COUNT(C.Credit) 总学分
FROM TB_Student_Info S LEFT JOIN TB_Select_Course SC ON(S.GradID=SC.GradID)
LEFT JOIN TB_Course_info C ON(SC.CourseID=C.CourseID)
GROUP BY S.GradID,S.GradName
-- 统计每个学生选修课程的平均成绩
SELECT S.GradID,S.GradName,AVG(SC.Score) 平均成绩
FROM TB_Student_Info S LEFT JOIN TB_Select_Course SC ON(S.GradID=SC.GradID)
GROUP BY S.GradID,S.GradName
-- 统计各个院系开设的所有课程门数（左外连接保证 0 门课的院系也被统计）
SELECT D.DeptID,D.DeptName,COUNT(C.CourseID) 课程门数
FROM TB_Dept_Info D LEFT JOIN TB_Course_info C ON(D.DeptID=C.DeptID)
GROUP BY D.DeptID,D.DeptName
-- 统计每位教师讲授课程的总门数
SELECT T.TutorID,T.TutorName,COUNT(DISTINCT SC.CourseID) 课程门数
FROM TB_Tutor_Info T,TB_Select_Course SC
WHERE T.TutorID=SC.TutorID
GROUP BY T.TutorID,T.TutorName
-- 统计各民族在各个学院的学生人数情况
SELECT N.NationName,D.DeptName,COUNT(S.GradID) 人数
FROM TC_Nation N LEFT JOIN TB_Student_Info S ON (N.NationID=S.NationID)
LEFT JOIN TB_Speciality_Info SPE ON(SPE.SpecialityNo=S.SpecialityNo)
LEFT JOIN TB_Dept_Info D ON (D.DeptID=SPE.DeptID)
GROUP BY N.NationName,D.DeptName
-- 统计每个学院所开课程的选修情况（每门课程选修人数、最高分、最低分及平均成绩）
SELECT D.DeptName,C.CourseName,COUNT(DISTINCT SC.GradID) 人数,
       MAX(SC.Score) 最高分,MIN(SC.Score) 最低分,AVG(SC.Score) 平均成绩
FROM TB_Dept_Info D,TB_Select_Course SC,TB_Course_info C,
     TB_Student_Info S,TB_Speciality_Info SPE
WHERE D.DeptID=SPE.DeptID AND SPE.SpecialityNo=S.SpecialityNo
  AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
GROUP BY D.DeptName,C.CourseName
-- 按学院统计每位老师所任教课程及其不及格（<60 分）学生的人数
SELECT D.DeptName,T.TutorName,C.CourseName,COUNT(SC.GradID) 未及格人数
FROM TB_Tutor_Info T,TB_Dept_Info D,TB_Select_Course SC,TB_Course_info C
WHERE D.DeptID=T.DeptID AND T.TutorID=SC.TutorID AND SC.Score<60
  AND SC.CourseID=C.CourseID
GROUP BY D.DeptName,T.TutorName,C.CourseName
-- 统计各政治面貌在各个学院的学生人数情况
SELECT P.Policatename,D.DeptName,COUNT(S.GradID) 人数
FROM TB_Student_Info S,TC_Policate P,TB_Dept_Info D,TB_Speciality_Info SPE
WHERE P.Policateid=S.PolicateID AND D.DeptID=SPE.DeptID
  AND SPE.SpecialityNo=S.SpecialityNo
GROUP BY P.Policatename,D.DeptName

-- 3. 带分组过滤条件的分组统计查询
-- 统计选修了 3 门以上课程的学生学号、姓名、年级、专业名称
SELECT S.GradID,S.GradName,S.Grade,SPE.SpecialityName
FROM TB_Student_Info S,TB_Speciality_Info SPE,TB_Select_Course SC
WHERE S.SpecialityNo=SPE.SpecialityNo AND S.GradID=SC.GradID
GROUP BY S.GradID,S.GradName,S.Grade,SPE.SpecialityName
HAVING COUNT(SC.CourseID)>=3
-- 统计任教 2 门以上课程的教师代码、姓名及授课门数
SELECT T.TutorID,T.TutorName,COUNT(SC.CourseID) 授课门数
FROM TB_Tutor_Info T,TB_Select_Course SC
WHERE T.TutorID=SC.TutorID
GROUP BY T.TutorID,T.TutorName
HAVING COUNT(SC.CourseID)>=2
-- 统计最高分大于 80 分课程的教师姓名、课程名称、最高分
SELECT T.TutorName,SC.CourseID,C.CourseName,MAX(SC.Score) 最高分
FROM TB_Tutor_Info T,TB_Select_Course SC,TB_Course_info C
WHERE T.TutorID=SC.TutorID AND SC.CourseID=C.CourseID
GROUP BY T.TutorName,SC.CourseID,C.CourseName
HAVING MAX(SC.Score)>=80

-- 4. 综合查询
-- 查询各个院系开设的所有课程的学生选课名单及成绩，并按成绩降序排列
SELECT D.DeptID,D.DeptName,C.CourseID,C.CourseName,S.GradID,S.GradName,SC.Score
FROM TB_Dept_Info D,TB_Select_Course SC,TB_Course_info C,TB_Student_Info S
WHERE D.DeptID=C.DeptID AND C.CourseID=SC.CourseID AND SC.GradID=S.GradID
ORDER BY SC.Score
-- 统计选修本学院开设课程且由本学院任课教师所讲授的课程相关信息及人数
SELECT D.DeptID,D.DeptName,C.CourseID,C.CourseName,T.TutorID,T.TutorName,
       COUNT(SC.GradID) 学生人数
FROM TB_Dept_Info D,TB_Course_info C,TB_Select_Course SC,TB_Tutor_Info T,
     TB_Speciality_Info SPE,TB_Student_Info S
WHERE D.DeptID=SPE.DeptID AND SPE.SpecialityNo=S.SpecialityNo
  AND C.DeptID=SPE.DeptID AND SC.CourseID=C.CourseID
  AND SC.GradID=S.GradID AND SC.TutorID=T.TutorID
GROUP BY D.DeptID,D.DeptName,C.CourseID,C.CourseName,T.TutorID,T.TutorName
-- 查询'信息科学技术学院'2021 级所有学生的学号、姓名、年龄、专业名称以及民族名称并按学号排序
SELECT S.GradID,S.GradName,DATEDIFF(yyyy,Birthday,GETDATE()) 年龄,
       SP.SpecialityName,N.NationName
FROM TB_Student_Info S,TB_Speciality_Info SP,TB_Dept_Info D,TC_Nation N
WHERE D.DeptName='信息科学技术学院'
  AND D.DeptID=SP.DeptID AND SP.SpecialityNo=S.SpecialityNo
  AND S.Grade=2021 AND S.NationID=N.NationID
ORDER BY S.GradID

-- 5. 单层 IN 查询
-- 查询指定学号的学生信息
SELECT * FROM TB_Student_Info
WHERE GradID IN('2220210001','2220210002','2220210003')
-- 查询学院代码为'01'、'02'或'03'的 2021 级女生信息
SELECT S.* FROM TB_Student_Info S,TC_Sex,TB_Speciality_Info SPE
WHERE S.Sex=TC_Sex.Sex AND TC_Sex.SexName='女' AND S.Grade='2021'
  AND S.SpecialityNo=SPE.SpecialityNo AND SPE.DeptID IN('01','02','03')
-- 查询教师代码不是'0001'和'0002'的教师信息
SELECT * FROM TB_Tutor_Info WHERE TutorID NOT IN('0001','0002')
-- 查询民族代码不是'01'和'02'的学生信息
SELECT * FROM TB_Student_Info WHERE NationID NOT IN('01','02')
-- 查询政治面貌代码不是'01'和'13'的学生信息
SELECT * FROM TB_Student_Info WHERE PolicateID NOT IN('01','13')

-- 6. 由 IN 谓词引出的嵌套查询
-- 查询民族名称为'满族'、'蒙古族'的学生信息
SELECT S.* FROM TB_Student_Info S
WHERE S.NationID IN(SELECT N.NationID FROM TC_Nation N
                    WHERE N.NationName IN('满族','蒙古族'))
-- 查询选修了课程号为'001'的学生信息
SELECT S.* FROM TB_Student_Info S
WHERE S.GradID IN(SELECT SC.GradID FROM TB_Select_Course SC
                  WHERE SC.CourseID IN('001'))
-- 查询'软件工程'专业'2021'级的所有学生信息
SELECT S.* FROM TB_Student_Info S
WHERE S.SpecialityNo IN(SELECT SPE.SpecialityNo FROM TB_Speciality_Info SPE
                        WHERE SPE.SpecialityName IN('软件工程'))
  AND S.Grade IN ('2021')
-- 查询'信息科学技术学院'、'2021'级的所有学生信息（三层 IN 嵌套）
SELECT S.* FROM TB_Student_Info S
WHERE S.SpecialityNo IN(SELECT SPE.SpecialityNo FROM TB_Speciality_Info SPE
    WHERE SPE.DeptID IN(SELECT D.DeptID FROM TB_Dept_Info D
        WHERE D.DeptName IN('信息科学技术学院')))
  AND S.Grade IN ('2021')
-- 查询民族名称为'汉族'、政治面貌为'群众'的学生信息
SELECT S.* FROM TB_Student_Info S
WHERE S.NationID IN(SELECT N.NationID FROM TC_Nation N
                    WHERE N.NationName IN('汉族'))
  AND S.PolicateID IN(SELECT P.Policateid FROM TC_Policate P
                      WHERE P.Policatename IN ('群众'))

-- 7. 由比较运算符引出的子查询
-- 查询成绩不低于其平均成绩的学生的学号和成绩（相关子查询）
SELECT GradID,CourseID,Score FROM TB_Select_Course SA
WHERE Score>=(SELECT AVG(Score) FROM TB_Select_Course SB
              WHERE SA.GradID=SB.GradID)
-- 查询 2021-2022 学年第 1 学期选修'003'号课程且成绩不高于该课程平均成绩的学生学号
SELECT GradID,CourseID,Score FROM TB_Select_Course SA
WHERE CourseID='003' AND Year='2021' AND Term='1'
  AND Score<=(SELECT AVG(Score) FROM TB_Select_Course SB
              WHERE SA.CourseID=SB.CourseID)
-- 查询成绩不高于其平均成绩的学生的学号和成绩
SELECT GradID,CourseID,Score FROM TB_Select_Course SA
WHERE Score<=(SELECT AVG(Score) FROM TB_Select_Course SB
              WHERE SA.GradID=SB.GradID)

-- 8. 单层 EXISTS 嵌套查询
-- 查询政治面貌为'群众'的学生信息
SELECT S.* FROM TB_Student_Info S
WHERE EXISTS(SELECT * FROM TC_Policate P
             WHERE S.PolicateID=P.Policateid AND P.Policatename='群众')
-- 查询选修课程号为'001'的学生信息
SELECT S.* FROM TB_Student_Info S
WHERE EXISTS(SELECT * FROM TB_Select_Course C
             WHERE S.GradID=C.GradID AND C.CourseID='001')
-- 查询没有选修课程号为'001'的学生信息
SELECT S.* FROM TB_Student_Info S
WHERE NOT EXISTS(SELECT * FROM TB_Select_Course C
                 WHERE S.GradID=C.GradID AND C.CourseID='001')
-- 查询与'张三'同学在同一个专业的同年级学生信息
SELECT * FROM TB_Student_Info SA
WHERE EXISTS(SELECT * FROM TB_Student_Info SB
             WHERE SB.GradName='张三' AND SA.Grade=SB.Grade
               AND SA.SpecialityNo=SB.SpecialityNo AND SA.GradID!=SB.GradID)
-- 查询与'张三'同学没有相同课程的学生信息
SELECT * FROM TB_Student_Info SA
WHERE NOT EXISTS(SELECT * FROM TB_Select_Course SCA,TB_Select_Course SCB,
                        TB_Student_Info SB
                 WHERE SA.GradID=SCA.GradID AND SB.GradName='张三'
                   AND SB.GradID=SCB.GradID AND SCA.CourseID=SCB.CourseID)

-- 9. 双层（或多层）EXISTS 嵌套查询
-- 查询为'软件工程'专业的学生讲授课程的教师基本信息
SELECT * FROM TB_Tutor_Info T
WHERE EXISTS(SELECT * FROM TB_Select_Course SC
    WHERE EXISTS(SELECT * FROM TB_Student_Info S
        WHERE EXISTS(SELECT * FROM TB_Speciality_Info SPE
            WHERE T.TutorID=SC.TutorID AND SC.GradID=S.GradID
              AND S.SpecialityNo=SPE.SpecialityNo
              AND SPE.SpecialityName='软件工程')))
-- 查询选修了全部课程的学生姓名（关系代数除法）
SELECT S.GradName FROM TB_Student_Info S
WHERE NOT EXISTS(SELECT * FROM TB_Course_info C
    WHERE NOT EXISTS(SELECT * FROM TB_Select_Course SC
        WHERE S.GradID=SC.GradID AND C.CourseID=SC.CourseID))
-- 查询至少选修了学生'2220210001'选修的全部课程的学生信息
SELECT * FROM TB_Student_Info S
WHERE NOT EXISTS(SELECT * FROM TB_Select_Course SCA
    WHERE SCA.GradID='2220210001'
      AND NOT EXISTS(SELECT * FROM TB_Select_Course SCB
          WHERE S.GradID=SCB.GradID AND SCA.CourseID=SCB.CourseID))
-- 查询至少选修了学生'李四'选修的全部课程的学生信息
SELECT * FROM TB_Student_Info SB
WHERE NOT EXISTS(SELECT * FROM TB_Select_Course SCA,TB_Student_Info SA
    WHERE SCA.GradID=SA.GradID AND SA.GradName='李四'
      AND NOT EXISTS(SELECT * FROM TB_Select_Course SCB
          WHERE SB.GradID=SCB.GradID AND SCA.CourseID=SCB.CourseID))

-- 10. 集合查询（交、并、差）
-- 查询学生'张三'和'李四'都选的课程信息（交）
SELECT C.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE S.GradName='张三' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
INTERSECT
SELECT C.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE S.GradName='李四' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
-- 查询学生'张三'和'李四'选的全部课程信息（并）
SELECT C.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE S.GradName='张三' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
UNION
SELECT C.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE S.GradName='李四' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
-- 查询学生'张三'选修过而'李四'没选修过的课程信息（差）
SELECT C.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE S.GradName='张三' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
EXCEPT
SELECT C.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE S.GradName='李四' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
-- 查询'教师A'老师和'教师B'老师都为其授过课的学生信息（交）
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Tutor_Info T
WHERE T.TutorName='教师A' AND S.GradID=SC.GradID AND SC.TutorID=T.TutorID
INTERSECT
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Tutor_Info T
WHERE T.TutorName='教师B' AND S.GradID=SC.GradID AND SC.TutorID=T.TutorID
-- 查询'教师A'老师和'教师B'老师为其授过课的所有学生信息（并）
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Tutor_Info T
WHERE T.TutorName='教师A' AND S.GradID=SC.GradID AND SC.TutorID=T.TutorID
UNION
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Tutor_Info T
WHERE T.TutorName='教师B' AND S.GradID=SC.GradID AND SC.TutorID=T.TutorID
-- 查询选修过'教师A'老师的课程却没有选修'教师B'老师课程的学生信息（差）
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Tutor_Info T
WHERE T.TutorName='教师A' AND S.GradID=SC.GradID AND SC.TutorID=T.TutorID
EXCEPT
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Tutor_Info T
WHERE T.TutorName='教师B' AND S.GradID=SC.GradID AND SC.TutorID=T.TutorID
-- 查询'数据库原理'和'数据结构'都学的学生信息（交）
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE C.CourseName='数据库原理' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
INTERSECT
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE C.CourseName='数据结构' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
-- 查询学'数据库原理'或'数据结构'的学生信息（并）
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE C.CourseName='数据库原理' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
UNION
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE C.CourseName='数据结构' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
-- 查询学'数据库原理'但不学'数据结构'的学生信息（差）
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE C.CourseName='数据库原理' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
EXCEPT
SELECT S.* FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C
WHERE C.CourseName='数据结构' AND S.GradID=SC.GradID AND SC.CourseID=C.CourseID
