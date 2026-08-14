import javax.swing.*;
import java.awt.*;
import java.awt.event.ActionEvent;
import java.awt.event.ActionListener;
import java.sql.*;
import java.lang.*;

public class DatabaseUI extends JFrame {
    private JTextField textFieldName;
    private JTextField textFieldAge;
    private JButton buttonInsert;
    private JButton buttonDelete;
    private JButton buttonUpdate;
    private JButton buttonView;
    private JTextArea textAreaResult;

    private Connection connection;
    private Statement statement;

    public DatabaseUI() {
        // 设置窗口标题
        setTitle("数据库控制界面");

        // 创建组件
        textFieldName = new JTextField();
        textFieldAge = new JTextField();
        buttonInsert = new JButton("插入");
        buttonDelete = new JButton("删除");
        buttonUpdate = new JButton("修改");
        buttonView = new JButton("查看");
        textAreaResult = new JTextArea();

        // 设置布局
        setLayout(new BorderLayout());

        // 创建面板，并添加组件
        JPanel panelInput = new JPanel(new FlowLayout());
        panelInput.add(new JLabel("姓名："));
        panelInput.add(textFieldName);
//        panelInput.add(new JLabel("年龄："));
 //       panelInput.add(textFieldAge);

        JPanel panelButtons = new JPanel(new FlowLayout());
        panelButtons.add(buttonInsert);
        panelButtons.add(buttonDelete);
        panelButtons.add(buttonUpdate);
        panelButtons.add(buttonView);

        // 添加面板和文本区域到窗口中
        add(panelInput, BorderLayout.NORTH);
        add(panelButtons, BorderLayout.CENTER);
        add(new JScrollPane(textAreaResult), BorderLayout.SOUTH);

        // 添加事件监听器
        buttonInsert.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                insertData();
            }
        });

        buttonDelete.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                deleteData();
            }
        });

        buttonUpdate.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                updateData();
            }
        });

        buttonView.addActionListener(new ActionListener() {
            @Override
            public void actionPerformed(ActionEvent e) {
                viewData();
            }
        });

        // 初始化数据库连接
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            String url = "jdbc:sqlserver://localhost:1433;databaseName=DBFinal;integratedSecurity=true;encrypt=false;";
            connection = DriverManager.getConnection(url);
            statement = connection.createStatement();
        } catch (Exception e) {
            e.printStackTrace();
            System.exit(1);
        }
    }

    private void insertData() {
        String name = textFieldName.getText();
        int age = Integer.parseInt(textFieldAge.getText());

        try {
            String query = "INSERT INTO mytable (name, age) VALUES ('" + name + "', " + age + ")";
            statement.executeUpdate(query);
            clearFields();
            textAreaResult.append("数据插入成功！\n");
        } catch (SQLException e) {
            e.printStackTrace();
            textAreaResult.append("数据插入失败！\n");
        }
    }

    private void deleteData() {
        String name = textFieldName.getText();

        try {
            String query = "DELETE FROM mytable WHERE name = '" + name + "'";
            statement.executeUpdate(query);
            clearFields();
            textAreaResult.append("数据删除成功！\n");
        } catch (SQLException e) {
            e.printStackTrace();
            textAreaResult.append("数据删除失败！\n");
        }
    }

    private void updateData() {
        String name = textFieldName.getText();
        int age = Integer.parseInt(textFieldAge.getText());

        try {
            String query = "UPDATE mytable SET age = " + age + " WHERE name = '" + name + "'";
            statement.executeUpdate(query);
            clearFields();
            textAreaResult.append("数据更新成功！\n");
        } catch (SQLException e) {
            e.printStackTrace();
            textAreaResult.append("数据更新失败！\n");
        }
    }

    private void viewData() {
        textAreaResult.setText("");

        try {
            String query = "SELECT * FROM TB_Student_Info";
            ResultSet resultSet = statement.executeQuery(query);

            while (resultSet.next()) {
                String GradName = resultSet.getString("GradName");
//                int age = resultSet.getInt("age");
                textAreaResult.append(GradName + "\n");
                //textAreaResult.append("姓名：" + name + ", 年龄：" + age + "\n");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            textAreaResult.append("数据查询失败！\n");
        }
    }

    private void clearFields() {
        textFieldName.setText("");
        textFieldAge.setText("");
    }

    public static void main(String[] args) {
        // 创建数据库界面窗口
        DatabaseUI databaseUI = new DatabaseUI();
        databaseUI.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        databaseUI.setSize(400, 300);
        databaseUI.setVisible(true);
    }
}
