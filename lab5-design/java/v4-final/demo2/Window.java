package demo2;


import java.awt.BorderLayout;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;

import javax.swing.Box;
import javax.swing.JButton;
import javax.swing.JFrame;
import javax.swing.JLabel;
import javax.swing.JPanel;
import javax.swing.JScrollPane;
import javax.swing.JTextArea;
import javax.swing.JTextField;

public class Window extends JFrame
{
    JTextField textName, textScore, textNumber,textTutor,textYear,textTerm,number1, number2,CourseID,Year,Term, number3, number4;//读取
    JTextArea showArea;//显示程序输出
    process student;//业务处理
    JButton insertStudent, searchScore, fixStudent, deleteStudent,selectall;//插入学生信息，查询，修改，删除,查询所有学生信息

    Window()//构造函数
    {
        init();
        setBounds(100,100,1200,600);
        setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        setVisible(true);
    }

    void init()//初始化函数
    {
        student = new process();
        showArea = new JTextArea();

        //插入功能
        JPanel pNorth = new JPanel();
        textName = new JTextField(10);
        textScore = new JTextField(10);
        textNumber = new JTextField(10);
        textTutor = new JTextField(10);
        textYear = new JTextField(10);
        textTerm = new JTextField(10);
        pNorth.add(new JLabel("插入选课信息"));
        pNorth.add(new JLabel("学号"));
        pNorth.add(textName);
        pNorth.add(new JLabel("课程号"));
        pNorth.add(textNumber);
        pNorth.add(new JLabel("教师号"));
        pNorth.add(textTutor);
        pNorth.add(new JLabel("学年"));
        pNorth.add(textYear);
        pNorth.add(new JLabel("学期"));
        pNorth.add(textTerm);
        pNorth.add(new JLabel("分数"));
        pNorth.add(textScore);
        insertStudent = new JButton("插入学生信息");
        insertStudent.addActionListener(new ActionListener()
                                        {
                                            public void actionPerformed(ActionEvent e)
                                            {
                                                student.insert(textName.getText(), textNumber.getText(),textTutor.getText(),textYear.getText(),textTerm.getText(), textScore.getText());
                                                showArea.append(student.search(textNumber.getText()) + "\n");
                                            }
                                        }
        );
        pNorth.add(insertStudent);

        //查询功能
        JPanel pEast = new JPanel();
        pEast.add(new JLabel("成绩查询"));
        pEast.add(new JLabel("请输入学号"));
        number1 = new JTextField(10);
        pEast.add(number1);
        searchScore = new JButton("成绩查询");
        searchScore.addActionListener(new ActionListener()
                                      {
                                          public void actionPerformed(ActionEvent e)
                                          {
                                              showArea.append(student.search(number1.getText()) + "\n");
                                          }
                                      }
        );
        pEast.add(searchScore);

        //修改功能
        JPanel pSouth = new JPanel();
        pSouth.add(new JLabel("修改信息"));
        pSouth.add(new JLabel("学号"));
        number2 = new JTextField(10);
        pSouth.add(number2);
        pSouth.add(new JLabel("课程号"));
        CourseID = new JTextField(10);
        pSouth.add(CourseID);
        pSouth.add(new JLabel("学年"));
        Year = new JTextField(10);
        pSouth.add(Year);
        pSouth.add(new JLabel("学期"));
        Term = new JTextField(10);
        pSouth.add(Term);
        pSouth.add(new JLabel("成绩修改为"));
        number3 = new JTextField(10);
        pSouth.add(number3);
        fixStudent = new JButton("修改成绩");
        fixStudent.addActionListener(new ActionListener()
                                     {
                                         public void actionPerformed(ActionEvent e)
                                         {
                                             showArea.append(student.update(number2.getText(),CourseID.getText(),Year.getText(),Term.getText(),number3.getText()) + "\n");
                                         }
                                     }
        );
        pSouth.add(fixStudent);

        //删除功能
        JPanel pWest = new JPanel();
        pWest.add(new JLabel("删除学生"));
        pWest.add(new JLabel("请输入学号"));
        number4 = new JTextField(10);
        pWest.add(number4);
        deleteStudent = new JButton("删除学生");
        deleteStudent.addActionListener(new ActionListener()
                                        {
                                            public void actionPerformed(ActionEvent e)
                                            {
                                                showArea.append(student.delete(number4.getText()) + "\n");
                                            }
                                        }
        );
        pWest.add(deleteStudent);

        //查询全表
        selectall = new JButton("学生表一览");
        selectall.addActionListener(new ActionListener()
                                    {
                                        public void actionPerformed(ActionEvent e)
                                        {
                                            showArea.append(student.selectall() + "\n");
                                        }
                                    }
        );

        //盒式布局
        Box box = Box.createVerticalBox();
        box.add(pNorth);
        box.add(pSouth);
        box.add(pEast);
        box.add(pWest);
        box.add(selectall);
        add(box,BorderLayout.NORTH);
        add(new JScrollPane(showArea));

    }

}
