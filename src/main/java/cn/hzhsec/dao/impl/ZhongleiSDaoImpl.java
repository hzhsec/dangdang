package cn.hzhsec.dao.impl;

import cn.hzhsec.dao.ZhongleiDao;
import cn.hzhsec.domain.Zhonglei;
import cn.hzhsec.util.JDBCUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ZhongleiSDaoImpl implements ZhongleiDao {

    private Connection connection = null;

    public ZhongleiSDaoImpl() {
        try {
            connection = JDBCUtil.getConnection();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    /**
     * 查询所有图书种类
     * 对应表：lei_xing
     */
    @Override
    public List<Zhonglei> listAllZhonglei() {
        List<Zhonglei> list = new ArrayList<>();
        String sql = "SELECT * FROM lei_xing ORDER BY id ASC";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Zhonglei zl = new Zhonglei();
                // 数据库字段是 leixing_name -> 映射到实体的 Zhonglei_name
                zl.setId(rs.getString("id"));
                zl.setZhonglei_name(rs.getString("leixing_name"));
                // 数据库里目前没有 desc 字段，可以设为空或默认值
                list.add(zl);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * 添加新的图书种类
     */
    @Override
    public boolean addZhonglei(Zhonglei zhonglei) {
        String sql = "INSERT INTO lei_xing (leixing_name) VALUES (?)";
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, zhonglei.getZhonglei_name());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            // 如果触发了 UNIQUE KEY 约束（类型名重复），会进入这里
            e.printStackTrace();
        }
        return false;
    }


    @Override
// 修改后的删除方法
    public void delZhongleiByName(String name) {
        // 假设你的表名是 lei_xing，字段名是 zhonglei_name
        String sql = "DELETE FROM lei_xing WHERE leixing_name = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.executeUpdate();

            System.out.println("分类 [" + name + "] 已删除");

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
