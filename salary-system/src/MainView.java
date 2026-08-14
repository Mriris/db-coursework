import Utils.DBUtil;

import javax.swing.*;
import javax.swing.table.JTableHeader;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class MainView extends JFrame {
    private JScrollPane scpDemo;
    private JTableHeader jth;
    private JTable tabDemo;


    public MainView() {
        super("工作");        //JFrame的标题名称
        this.setSize(660, 500);        //控制窗体大小
        this.setLayout(null);        //自定义布局
        this.setLocation(400, 100);    //点击运行以后，窗体在屏幕的位置
        this.scpDemo = new JScrollPane();
        this.scpDemo.setBounds(10, 50, 580, 400);    //设置滚动框大小
        add(this.scpDemo);
        this.setVisible(true);
        this.setDefaultCloseOperation(EXIT_ON_CLOSE);
        pro();
    }

    public static void main(String[] args) {
        new MainView();
    }
    public void pro(){
        Connection conn=null;
        PreparedStatement ps=null;
        ResultSet rs=null;
        try {
            conn = DBUtil.getConnect();
            String sql = "select * from work";
            ps=conn.prepareStatement(sql);
            rs= ps.executeQuery();
            int count = 0;
            Object[][] info = new Object[23][4];
            while (rs.next()) {
                info[count][0] = rs.getString("eid");
                info[count][1] = rs.getString("did");
                info[count][2] = rs.getString("wtime");
                info[count][3] = rs.getString("wcontent");
                count++;
                System.out.println(count);
            }
            // 将查询获得的记录数据，转换成适合生成JTable的数据形式
            String[] title = {"员工编号", "部门编号", " 工作时间","工作内容"};
            // 创建JTable
            this.tabDemo = new JTable(info, title);
            // 显示表头
            this.jth = this.tabDemo.getTableHeader();
            // 将JTable加入到带滚动条的面板中
            this.scpDemo.getViewport().add(tabDemo);
        } catch (SQLException sqle) {
            sqle.printStackTrace();
            JOptionPane.showMessageDialog(null, "数据操作错误", "错误", JOptionPane.ERROR_MESSAGE);
        }
    }

}
