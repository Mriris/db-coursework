import javax.swing.*;
import java.awt.*;

public class ShowWork extends JFrame {
    public ShowWork(String end){
        this.setSize(500,400);
        this.setLocationRelativeTo(null);
        this.setDefaultCloseOperation(JFrame.EXIT_ON_CLOSE);
        this.setLayout(new FlowLayout());
        JLabel jLabel=new JLabel();
        jLabel.setFont(new Font("华文行楷",Font.PLAIN,20));
        jLabel.setText(end);
        this.add(jLabel);
        this.setVisible(true);
    }
}
