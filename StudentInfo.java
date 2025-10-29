/**
 * StudentInfo - 一个包含学生信息和相关方法的Java类
 */
public class StudentInfo {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public StudentInfo(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // 默认构造函数
    public StudentInfo() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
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
    
    public String getMajor() {
        return major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0 && age < 150) { // 年龄合理性检查
            this.age = age;
        } else {
            System.out.println("Invalid age: " + age);
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA合理性检查
            this.gpa = gpa;
        } else {
            System.out.println("Invalid GPA: " + gpa + " (GPA should be between 0.0 and 4.0)");
        }
    }
    
    // 其他实用方法
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }
    
    public String getStudentStatus() {
        if (gpa >= 3.5) {
            return "Excellent";
        } else if (gpa >= 3.0) {
            return "Good";
        } else if (gpa >= 2.0) {
            return "Average";
        } else {
            return "Needs Improvement";
        }
    }
    
    public int getGraduationYear(int enrollmentYear) {
        // 假设学制为4年
        return enrollmentYear + 4;
    }
    
    public String toString() {
        return "StudentInfo{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                ", status='" + getStudentStatus() + '\'' +
                '}';
    }
    
    public void displayStudentInfo() {
        System.out.println("=== Student Information ===");
        System.out.println("Name: " + name);
        System.out.println("Age: " + age);
        System.out.println("Student ID: " + studentId);
        System.out.println("Major: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("Status: " + getStudentStatus());
        System.out.println("============================");
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        StudentInfo student1 = new StudentInfo("张三", 20, "S001", "计算机科学", 3.7);
        StudentInfo student2 = new StudentInfo("李四", 19, "S002", "数学", 2.8);
        
        // 显示学生信息
        student1.displayStudentInfo();
        student2.displayStudentInfo();
        
        // 测试其他方法
        System.out.println(student1.getName() + " 是优秀学生吗? " + student1.isExcellentStudent());
        System.out.println(student2.getName() + " 的状态: " + student2.getStudentStatus());
        
        // 测试GPA设置
        student2.setGpa(3.9);
        System.out.println(student2.getName() + " 更新后的状态: " + student2.getStudentStatus());
    }
}