# 数据库原理课程实验与课程设计

本仓库整理了《数据库原理》课程的五个上机实验和一个课程设计（企业薪酬管理系统）的全部核心代码与脚本。实验围绕一个高校教务管理数据库 DBTestBed 逐步展开：从数据定义、数据查询、数据更新与视图、安全性与完整性控制，到最后独立完成一个数据库综合设计（DBFinal 库 + Java 客户端）。课程设计部分是一个基于 Java Swing + JDBC 的企业薪酬（工作信息）管理系统。

实验环境：SQL Server（SSMS 作为客户端工具）、T-SQL；客户端程序使用 Java Swing + JDBC（`mssql-jdbc 12.2.0`，其中一个早期演示版本使用 MySQL JDBC）。

> 隐私说明：仓库中所有 SQL 脚本与示例数据均已脱敏。出现的人名（张三、李四、教师A～教师D 等）均为化名，学号、电话、身份证号、邮箱等均为虚构示例数据，不对应任何真实个人。

## 仓库结构

```
db-coursework/
├── lab1-ddl/                 实验一：数据定义
│   └── create_tables.sql     DBTestBed 全部 9 张表的建表/改表/删表语句
├── lab2-query/               实验二：数据查询
│   └── queries.sql           基本查询与高级查询共约 109 条语句（由实验报告整理）
├── lab3-update-view/         实验三：数据更新及视图
│   ├── dml_update.sql        INSERT/UPDATE/DELETE 及嵌套子查询更新
│   └── views.sql             六类视图的创建、查询、更新与 WITH CHECK OPTION 验证
├── lab4-security/            实验四：数据的安全性与完整性控制
│   └── security.sql          登录、用户与授权语句
├── lab5-design/              实验五：数据库综合设计（DBFinal 库）
│   ├── sql/
│   │   ├── build.sql         DBFinal 建库脚本（DBTestBed 的扩展版模式）
│   │   ├── search.sql        验证用查询与更新语句
│   │   └── check_connection.sql  连接测试
│   └── java/                 客户端程序的四个演进版本（见下文）
├── salary-system/            课程设计：企业薪酬管理系统（Java Swing + JDBC）
│   └── src/
├── data/                     基础代码表数据（CSV，来源于实验一的导入导出模板）
│   ├── TC_Nation.csv         民族代码表（58 条）
│   ├── TC_Policate.csv       政治面貌代码表（14 条）
│   └── TC_Sex.csv            性别代码表
└── docs/images/              文档插图
```

## 实验平台数据库 DBTestBed

DBTestBed 模拟一个高校学生教务管理系统，主要业务语义为：

1. 一个学院拥有多个专业，一个专业只属于一个学院；
2. 一个学生隶属一个专业，具有一种政治面貌、一个民族属性；
3. 一个院系可以开设多门课程，每门课程只能在一个院系开设，课程可以有先修课；
4. 一个学生可以在一个学年/学期选修多门课程，一门课程可以被多个学生选修；
5. 一门课程可由多个教师讲授，学生选修某教师讲授的某门课程即对应一个成绩；
6. 每位教师隶属于一个学院，具有一种职称。

据此设计出 9 张表：4 张基础代码表（TC_ 前缀）和 5 张业务表（TB_ 前缀）。

| 表名 | 说明 | 主键 |
| --- | --- | --- |
| TC_Nation | 民族代码表 | NationID |
| TC_Policate | 政治面貌代码表 | Policateid |
| TC_Tutorlevel | 职称代码表 | TutorLevel |
| TC_Sex | 性别代码表 | Sex |
| TB_Dept_Info | 院系基本信息表 | DeptID |
| TB_Speciality_Info | 专业基本信息表 | SpecialityNo |
| TB_Course_info | 课程基本信息表（含先修课自引用外键） | CourseID |
| TB_Student_Info | 学生基本信息表 | GradID |
| TB_Tutor_Info | 教师基本信息表 | TutorID |
| TB_Select_Course | 学生选课信息表 | (GradID, CourseID, TutorID) |

实体联系（E-R）如下：

```mermaid
erDiagram
    TB_Dept_Info ||--o{ TB_Speciality_Info : "开设专业"
    TB_Dept_Info ||--o{ TB_Course_info : "开设课程"
    TB_Dept_Info ||--o{ TB_Tutor_Info : "聘任教师"
    TB_Speciality_Info ||--o{ TB_Student_Info : "包含学生"
    TC_Nation ||--o{ TB_Student_Info : "民族"
    TC_Policate ||--o{ TB_Student_Info : "政治面貌"
    TC_Sex ||--o{ TB_Student_Info : "性别"
    TC_Tutorlevel ||--o{ TB_Tutor_Info : "职称"
    TB_Student_Info ||--o{ TB_Select_Course : "选课"
    TB_Course_info ||--o{ TB_Select_Course : "被选修"
    TB_Tutor_Info ||--o{ TB_Select_Course : "讲授"
    TB_Course_info |o--o{ TB_Course_info : "先修课"

    TB_Student_Info {
        varchar GradID PK "学号"
        nvarchar GradName "姓名"
        varchar Sex FK "性别码"
        smalldatetime Birthday "生日"
        varchar NationID FK "民族码"
        varchar SpecialityNo FK "专业码"
    }
    TB_Course_info {
        varchar CourseID PK "课号"
        nvarchar CourseName "课程名"
        smallint StudyHour "学时"
        numeric Credit "学分"
        nvarchar TestSty "考核方式"
        varchar PCourseID FK "先修课号"
    }
    TB_Select_Course {
        varchar GradID PK "学号"
        varchar CourseID PK "课号"
        varchar TutorID PK "教师号"
        varchar Year "学年"
        varchar Term "学期"
        int Score "成绩"
    }
```

在 SSMS 中生成的数据库模式关系图（仅含表结构与主外键约束）：

![DBTestBed 模式关系图](docs/images/dbtestbed-schema.png)

## 实验一：数据定义（lab1-ddl）

内容：熟悉 DBMS 与 SSMS 客户端工具；创建 DBTestBed 数据库；用 DDL 创建、修改、删除基本表；用 SSMS 及数据迁移工具维护数据；数据库备份/恢复与分离/附加。

`create_tables.sql` 按外键依赖顺序建出全部 9 张表，每张表带主键、外键、DEFAULT 等约束，并演示了 `ALTER TABLE ... ADD` / `ALTER COLUMN` 与 `DROP TABLE`。

实验中遇到的典型问题与解决方法（摘自实验报告）：

- 删除表时因外键引用无法删除：先删除（或解除）含有相关外键的引用表，再删除目标表；
- 还原数据库时提示"数据库被占用"：断开并重新建立数据库连接后再还原；
- 用 Excel 导入 `TC_Nation` 时代码 `01` 被 Excel 按数值处理成 `1`，导致后续导入学生表时违反参照完整性：把 Excel 单元格格式改为文本后重新导入；
- 32 位导入导出向导报错：改用 64 位导入导出工具。

`data/` 目录保留了当时用于导入导出的三张基础代码表数据（民族、政治面貌、性别），业务表数据因包含个人信息未入库。

## 实验二：数据查询（lab2-query）

内容：使用查询分析器，系统练习 SQL 基本查询与高级查询。`queries.sql` 覆盖以下类型，每种类型均有针对 DBTestBed 的多个查询：

- 基本查询：单表投影、单条件（比较、BETWEEN、IN、LIKE、NULL 判定）、多条件（AND/OR）、结果排序；
- 连接查询：笛卡尔积、非等值连接、等值连接、自然连接、自身连接、外连接，以及三表/四表/五表和更复杂的多表连接；
- 高级查询：常用 SQL 函数（COUNT/MAX/AVG/DATEDIFF/LEFT/RIGHT 等）、分组统计（GROUP BY / HAVING）、IN 与 EXISTS 嵌套查询（含相关/不相关子查询）、集合查询（INTERSECT / UNION / EXCEPT）。

实验报告中总结的几条经验：

- 自身连接查重时，用 `A.GradID > B.GradID` 代替 `!=` 可以"折半"去掉 (A,B) 与 (B,A) 的重复结果；
- 统计"课程门数为 0 的学院"这类查询必须用左外连接：`WHERE` 只筛选存在的元组，而 `LEFT JOIN ... ON` 会保留左表全部元组；
- 相关子查询需要由外向内逐行代入求值，不相关子查询只需求值一次；用 IN 限定元组范围的子查询通常可改写为内连接；
- 双层 `NOT EXISTS` 嵌套可实现关系代数中的除法运算（如"选修了全部课程的学生"），但含"至少、全部"字样的查询并不都需要除法。

## 实验三：数据更新及视图（lab3-update-view）

`dml_update.sql`：

- INSERT 基本语句（全列/部分列，含用 `ceiling(rand()*100)` 生成随机数值列）；
- UPDATE 基本语句（全表更新、按条件更新）与嵌套子查询更新（按另一张表的数据修改成绩、用院系描述回填专业描述）；
- DELETE 基本语句与嵌套子查询删除（删除某学生的选课记录、删除未授课教师、删除无人选修的课程）；
- INSERT 批量插入：`INSERT INTO ... SELECT`（建选课统计表、无条件/有条件表间数据复制）。

`views.sql` 覆盖六类视图操作：

- 创建视图：基于单表、多表连接、"基本表 + 视图"组合，以及带聚合函数（必须显式指定列名）的视图；
- 删除视图，并观察被其他视图引用时的连锁影响；
- 通过视图查询，并用视图简化实验二中的多表连接查询；
- 行列子集视图的 INSERT / UPDATE / DELETE 验证（可更新）；
- `WITH CHECK OPTION` 视图：更新结果不满足视图 WHERE 条件时被拒绝；
- 含聚合函数的视图不可更新的验证。结论：对基本表直接映射的行列子集视图可更新，含聚合/分组的视图不可更新。

## 实验四：数据的安全性与完整性控制（lab4-security）

实验内容包括：登录与用户管理（CREATE LOGIN / CREATE USER）、授权与回收（GRANT / REVOKE，含转授权 WITH GRANT OPTION 与级联回收）、角色（CREATE ROLE、给角色授权、利用角色批量授权）、系统级与对象级权限（表级/列级），以及实体完整性、参照完整性（含级联删除/修改）和用户自定义完整性（CHECK / UNIQUE / DEFAULT）约束的创建与触发验证。

`security.sql` 保留了其中的核心权限管理脚本：创建带密码的登录，为登录创建数据库用户，并将学生、选课、教师、课程四张表的全部权限授予该用户。

## 实验五：数据库综合设计（lab5-design）

按数据库设计的完整流程独立完成一个中小型数据库：需求分析、概念模型设计（E-R 图）、逻辑模型设计（关系模式达到 3NF）、物理模型设计、装载数据、SQL 验证，以及用面向对象语言实现增删改查的人机交互界面。

### DBFinal 数据库（sql/build.sql）

DBFinal 是 DBTestBed 的扩展重设计版本，主要变化：

| 变化点 | DBTestBed | DBFinal |
| --- | --- | --- |
| 班级 | 无 | 新增 TC_Class（班级表：专业、年级、辅导员、班长） |
| 教师表 | 无性别、无类别 | 增加 Sex 外键、Category 类别（教师/导员，CHECK 约束） |
| 课程表 | 先修课自引用外键 | 改为 Notes 备注列，考核方式加 CHECK（考试/考查） |
| 选课表主键 | (GradID, CourseID, TutorID) | (GradID, CourseID, Year, Term)，同一课程不同学期可重修 |
| 学生表 | 含政治面貌、Email | 精简，增加 ClassID 归属班级 |

### Java 客户端（java/）

客户端程序保留了四个演进版本，完整体现了从模板到成品的迭代过程：

```mermaid
flowchart LR
    v1["v1-mysql-demo<br>Swing 增删改查界面模板<br>（MySQL 数据源）"] --> v2["v2-connection-test<br>SQL Server 连接连通性测试<br>（Windows 集成认证）"]
    v2 --> v3["v3-sqlserver-ui<br>界面模板改接 SQL Server<br>读取 TB_Student_Info"]
    v3 --> v4["v4-final<br>选课成绩管理系统<br>（最终版）"]
```

最终版 `v4-final`（包 `demo2`）连接本机 `DBFinal` 库，提供五个功能：

- 录入学生选课信息（学号、课程号、教师号、学年、学期、成绩）；
- 按学号查询成绩（学号、姓名、课程号、课程名、成绩多表连接）；
- 按学号 + 课程号 + 学年 + 学期修改成绩（先校验记录存在）；
- 按学号删除学生；
- 一键列出全部学生信息。

程序结构：`MainClass`（入口）→ `Window`（Swing 界面与事件监听）→ `process`（JDBC 业务逻辑，构造时自动建表兜底）。

## 课程设计：企业薪酬管理系统（salary-system）

基于 Java Swing + JDBC 的工作信息管理系统，连接本机 SQL Server 的 `company` 数据库，围绕 `work` 表（员工编号 eid、部门编号 did、工作时间 wtime、工作内容 wcontent）提供查询功能。

```mermaid
flowchart LR
    A["Application<br>程序入口"] --> B["ManagerLogin<br>信息管理主窗口"]
    B -->|"显示所有工作信息"| C["MainView<br>JTable 全量列表"]
    B -->|"按工作编号查询"| D["LookInformation<br>参数化查询（PreparedStatement）"]
    D --> E["ShowWork<br>查询结果窗口"]
    C --> F["DBUtil<br>JDBC 连接工具类"]
    D --> F
    F --> G[("SQL Server<br>company 库 work 表")]
```

代码要点：

- `DBUtil` 通过 `ResourceBundle` 读取 `src/Resource/jdbc.properties` 中的驱动、URL、账号配置，并封装了连接/语句/结果集的关闭方法；
- `LookInformation` 使用 `PreparedStatement` 占位符传参，避免 SQL 拼接注入；
- 界面用 BorderLayout + GridLayout 组合布局，按钮事件用匿名 `ActionListener` 实现。

运行前请按本地环境修改 `src/Resource/jdbc.properties`：

```properties
DRIVER=com.microsoft.sqlserver.jdbc.SQLServerDriver
USER_NAME=<数据库账号>
PWD=<密码>
URL=jdbc:sqlserver://127.0.0.1:1433;DatabaseName=company
```

## 构建与运行

SQL 脚本按实验顺序在 SSMS（或 sqlcmd）中执行；脚本均为 UTF-8（带 BOM）编码。建议顺序：先执行 `lab1-ddl/create_tables.sql` 建出 DBTestBed，导入 `data/` 中的代码表数据后，再运行实验二、三、四的脚本；实验五使用独立的 `lab5-design/sql/build.sql` 建 DBFinal 库。

Java 程序编译运行（需将 `mssql-jdbc-12.2.0.jre11.jar` 加入 classpath；源码为 UTF-8 编码）：

```bat
javac -encoding UTF-8 -cp mssql-jdbc-12.2.0.jre11.jar -d out src\demo2\*.java
java -cp out;mssql-jdbc-12.2.0.jre11.jar demo2.MainClass
```

薪酬管理系统同理，注意把 `src/Resource/jdbc.properties` 一并复制到输出目录（或将 `src` 加入 classpath），使 `ResourceBundle` 能找到 `Resource/jdbc` 资源。

连接字符串说明：实验五各版本使用 Windows 集成认证（`integratedSecurity=true`，需将 `mssql-jdbc_auth-*.dll` 放入 `java.library.path`）；薪酬管理系统使用 SQL Server 账号密码认证。
