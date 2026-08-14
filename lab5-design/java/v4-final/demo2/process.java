package demo2;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;

public class process
{
    Connection con;
    Statement sql;
    ResultSet rs;
    //初始化，连接数据库
    process()//初始化
    {

        try
        {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");//加载驱动
            con = DriverManager.getConnection("jdbc:sqlserver://localhost:1433;databaseName=DBFinal;integratedSecurity=true;encrypt=false;");
            sql = con.createStatement();

            rs  = con.getMetaData().getTables(null, null,  "TB_Student_Info", null );//判断表格是否存在
            if(rs.next())//若表格不存在，则建立新表
            {
                sql.execute("create table TB_Student_Info(id varchar(20) primary key not null, name varchar(20), score varchar(20))");//创建表
            }

        }
        catch(Exception e)
        {
            System.out.println(e);
        }
    }

    void insert(String a, String b, String c, String d, String g, String f)//插入学生信息
    {
        try
        {
            sql.execute("insert into TB_Select_Course values('" + a + "','" + b + "','" + c + "','" + d +"','" + g +"','" + f+"')");
        }
        catch(Exception e)
        {
            System.out.println("插入失败  " + e);
        }
    }

    String search(String s)//查询功能
    {
        int flag=0;
        String s1 = new String();
        try
        {
            rs = sql.executeQuery("SELECT S.GradID,S.GradName,SC.CourseID,C.CourseName,SC.Score FROM TB_Student_Info S,TB_Select_Course SC,TB_Course_info C WHERE S.GradID= '" + s + "' AND S.GradID=SC.GradID AND C.CourseID=SC.CourseID");
            while(rs.next()) {
                if(flag==0){
                    s1 = "找到该学生:)\n";
                    flag=1;
                }
                s1 += " 学号：" + rs.getString(1) + " 姓名：" + rs.getString(2) + " 课程号：" + rs.getString(3) +" 课程名：" + rs.getString(4) + " 成绩：" + rs.getString(5) + "\n";
            }
 /*           if(flag==0)
                s1 = "未找到该学生:(";*/
        }

        catch(Exception e)
        {
            System.out.println("查询失败  " + e);
        }
        return s1;
    }

    String update(String s, String CourseID, String Year, String Term , String newscore)//修改功能
    {
        String s1 = new String();
        try
        {
            rs = sql.executeQuery("select * from TB_Select_Course where GradID='" + s + "' AND CourseID='"+CourseID+"' AND Year='"+Year+"' AND Term='"+Term+"'");//先看有没有该学生
            if(rs.next())
            {
                sql.execute("update TB_Select_Course set Score='" + newscore + "' where GradID='" + s + "' AND CourseID='"+CourseID+"' AND Year='"+Year+"' AND Term='"+Term+"'");//修改操作
            }
            else s1 = "该学生本门课程没有录入成绩";

        }
        catch(Exception e)
        {
            System.out.println("修改失败  " + e);
            System.out.println("select * from TB_Select_Course where GradID = '" + s + "' AND CourseID='"+CourseID+"' AND Year='"+Year+"' AND Term='"+Term+"'");
            System.out.println("update TB_Select_Course set score = '" + newscore + "' where GradID = '" + s + "' AND CourseID='"+CourseID+"' AND Year='"+Year+"' AND Term='"+Term+"'");
        }
        return s1;
    }

    String delete(String s)//删除功能
    {
        try
        {
            sql.execute("delete from TB_Student_Info where GradID = '" + s + "'");
        }
        catch(Exception e)
        {
            System.out.println("删除失败  " + e);
        }
        return "该学生现已不存在于学生表";
    }

    String selectall()//查询全表
    {
        String s = new String();
        try
        {
            rs = sql.executeQuery("select * from TB_Student_Info");
            while(rs.next())
            {
                s += "学号：" + rs.getString(1) + " 姓名：" + rs.getString(2) + " 性别：" + rs.getString(3)+" 生日"+rs.getString(4)+" 民族"+ rs.getString(5)+" 身份证："+ rs.getString(6)+" 年级"+ rs.getString(7)+" 班级："+ rs.getString(8)+" 专业："+ rs.getString(9)+" 电话："+ rs.getString(10)+" 家乡："+ rs.getString(11) + "\n";
            }
        }
        catch(Exception e)
        {
            System.out.println("selectall  " + e);
        }
        return s;
    }

}
