public class Student {
    // 私有属性
    private String name;
    private int age;
    private String studentId;
    private double gpa;
    private String major;

    // 构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.gpa = 0.0;
        this.major = "";
    }

    public Student(String name, int age, String studentId, double gpa, String major) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
        this.major = major;
    }

    // Getter方法
    public String getName() {
        return name;
    }

    public int getAge() {
        return age;
    }

    public String getStudentId() {
        return studentId;
    }

    public double getGpa() {
        return gpa;
    }

    public String getMajor() {
        return major;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }

    public void setMajor(String major) {
        this.major = major;
    }

    // 其他方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
        System.out.println("专业: " + major);
    }

    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    public int getGraduationYear(int currentYear) {
        // 假设学生需要4年毕业
        return currentYear + 4;
    }

    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", gpa=" + gpa +
                ", major='" + major + '\'' +
                '}';
    }

    // 主方法用于测试
    public static void main(String[] args) {
        Student student1 = new Student("张三", 20, "2021001", 3.8, "计算机科学");
        Student student2 = new Student();

        student1.displayInfo();
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        System.out.println("预计毕业年份: " + student1.getGraduationYear(2023));
        System.out.println("学生对象信息: " + student1.toString());

        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setGpa(3.2);
        student2.setMajor("数学");

        System.out.println("\n学生2信息:");
        System.out.println("姓名: " + student2.getName());
        System.out.println("是否为优秀学生: " + student2.isExcellentStudent());
    }
}