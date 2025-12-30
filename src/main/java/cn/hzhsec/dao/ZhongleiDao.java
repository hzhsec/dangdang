package cn.hzhsec.dao;

import cn.hzhsec.domain.Zhonglei;

import java.util.List;

public interface ZhongleiDao {
    // 获取所有图书种类（展示在主页侧边栏）
    List<Zhonglei> listAllZhonglei();

    // 添加新的种类
    boolean addZhonglei(Zhonglei zhonglei);

    // 在 ZhongleiDao 接口中添加
//    void delZhonglei(String id);

    // 修改后的删除方法
    void delZhongleiByName(String name);
}
