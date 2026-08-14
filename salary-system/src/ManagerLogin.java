import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.io.BufferedWriter;
import java.io.FileWriter;
import java.io.IOException;

public class ManagerLogin extends JFrame implements ActionListener {
    JLabel lb1=new JLabel("当前是信息管理界面" );//JLabel 对象可以显示文本、图像
    JLabel lb2=new JLabel("提示：录入前请先对应编号，修改、删除根据编号修改信息");
    JTextField 工作编号;//输入学生基本信息得文本
    JRadioButton 男,女;//声明单选项对象，性别选择
    ButtonGroup group=null;//声明按钮组
    JButton 录入,查询,删除,修改,显示,返回;//声明相应的操作的按钮
    JPanel p1,p2,p3,p4,p5,p6,p7,pv,ph,pb;//调节布局的通道


    public ManagerLogin() {       //负责管理员登录的主窗口
        super("工作信息管理系统");
        工作编号 = new JTextField(10);



        group = new ButtonGroup();

        //录入=new JButton("增加学生信息");//创建按钮对象
        查询 = new JButton("查询某个工作岗位信息");
        //删除=new JButton("删除学生信息");
        // 修改.setEnabled(false);   //设置修改控件不可用
        //修改=new JButton("修改学生信息");
        显示 = new JButton("显示所有工作信息");


        pb = new JPanel();
        pb.add(lb1, JLabel.CENTER);

        p1 = new JPanel();//创建一个面板
        //p1.setLayout(new GridLayout(3,0));
        p1.add(lb2, JLabel.CENTER);
        //p1.add(new JLabel("仓库编号:",JLabel.CENTER));//JLabel.CENTER是指JLabel的中心点。CENTER是中心点的坐标
        //p1.add(仓库编号);

        p2 = new JPanel();
        p2.add(new JLabel("工作编号:", JLabel.CENTER));
        p2.add(工作编号);
        p4 = new JPanel();


        pv = new JPanel();//面板
        pv.setLayout(new GridLayout(7, 1));   //把pv组件设置成第七行1列的网格布局

        pv.add(p1);//把面板放到容器中,add()代表容器
        pv.add(p2);



        ph = new JPanel();
        // ph.add(录入);
        ph.add(查询);
        // ph.add(修改);
        // ph.add(删除);
        ph.add(显示);

        Container con = getContentPane();//建立容器对象con,取得容器面板
        con.setLayout(new BorderLayout());//设置布局为边框布局，边框布局分东南西北中5个方位来添加控件。
        //若没有指定方位，将添加到中间，上下左右都可以扩展
        con.add(pb, BorderLayout.NORTH);//Frame对象lb调用方法add（）,lb放在最北上方
        con.add(pv, BorderLayout.CENTER);//pv在中间
        con.add(ph, BorderLayout.SOUTH);//ph在南边
        setDefaultCloseOperation(EXIT_ON_CLOSE);//置一个默认的关闭操作，也就是你的JFrame窗口的关闭按钮，点击它时，退出程序
        setBounds(100, 100, 600, 350);//setBounds(x,y,width,height); x:组件在容器X轴上的起点 y:组件在容器Y轴上的起点 width:组件的长度 height:组件的高度
        setVisible(true);//目的是使控件可以显示出来,如果该控件已经被显示出来

        //添加监听
        //显示全部学生信息
        显示.addActionListener(new ActionListener() {
            public void actionPerformed(ActionEvent e) {
                new MainView();
            }
        });

        //查询某个工作信息
        查询.addActionListener(new ActionListener() {
            public void actionPerformed(ActionEvent e) {

                String sno = 工作编号.getText();
                if (sno.equals(""))
                    sno = "--";
                LookInformation lookInformation=new LookInformation();
                String serach = lookInformation.serach(sno);
                new ShowWork(serach);
                }

        });


    }

    @Override
    public void actionPerformed(ActionEvent e) {

    }
}
