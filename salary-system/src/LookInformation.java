import Utils.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class LookInformation {
    public String serach(String ID) {
        Connection conn=null;
        PreparedStatement ps=null;
        ResultSet rs=null;
        try {
            conn= DBUtil.getConnect();
            if (conn==null){
                return "";
            }
            String sql="select * from work where eid=?";
            ps=conn.prepareStatement(sql);
            ps.setString(1,ID);
            rs=ps.executeQuery();
            if (rs.next()){
                String eid = rs.getString("eid");
                String did = rs.getString("did");
                String wtime = rs.getString("wtime");
                String wcontent = rs.getString("wcontent");
                return "工作时间："+wtime+"工作内容："+wcontent;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }finally {
            DBUtil.rsClose(rs);
            DBUtil.statClose(ps);
            try {
                conn.close();
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
        }
        return "错误";
    }
}
