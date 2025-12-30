package cn.hzhsec.domain;

public class Zhonglei {

    private String id;
    private String Zhonglei_name;// 图书种类名称

    public Zhonglei(String id, String zhonglei_name) {
        this.id = id;
        Zhonglei_name = zhonglei_name;
    }

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public Zhonglei() {
    }

    public String getZhonglei_name() {
        return Zhonglei_name;
    }

    public void setZhonglei_name(String zhonglei_name) {
        Zhonglei_name = zhonglei_name;
    }


    @Override
    public String toString() {
        return "Zhonglei{" +
                "id='" + id + '\'' +
                ", Zhonglei_name='" + Zhonglei_name + '\'' +
                '}';
    }
}
