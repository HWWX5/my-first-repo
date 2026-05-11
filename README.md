# 实验一：Spring MVC 用户管理系统

一个基于 Spring MVC 的用户注册与登录系统，使用 JSP 作为视图层，内存 Map 模拟数据库。

## 技术栈

- **后端框架**：Spring MVC 5.3.23
- **视图层**：JSP + JSTL
- **构建工具**：Maven
- **Web 容器**：Tomcat（通过 maven 插件内嵌运行）
- **JDK 版本**：Java 8

## 项目结构

```
exp_1/
├── pom.xml                          # Maven 依赖配置
├── .gitignore                       # Git 忽略规则
├── src/main/
│   ├── java/com/exp1/
│   │   ├── config/
│   │   │   └── WebConfig.java       # Spring MVC 配置（视图解析器）
│   │   ├── controller/
│   │   │   ├── IndexController.java # 首页、登录页、注册页路由
│   │   │   └── UserController.java  # 登录、注册、主页业务逻辑
│   │   ├── pojo/
│   │   │   └── UserForm.java        # 用户表单数据模型
│   │   └── service/
│   │       ├── UserService.java     # 用户服务接口
│   │       └── UserServiceImpl.java # 用户服务实现（内存存储）
│   └── webapp/
│       ├── index.jsp                # 首页
│       └── WEB-INF/
│           ├── web.xml              # Servlet 配置
│           └── jsp/
│               ├── login.jsp        # 登录页面
│               ├── register.jsp     # 注册页面
│               └── main.jsp         # 登录成功主页
```

## 运行方式

确保已安装 JDK 8 和 Maven，然后在项目根目录执行：

```bash
mvn tomcat7:run
```

启动后访问：http://localhost:8081/exp_1/

## 预设账号

| 用户名 | 密码 |
|--------|------|
| admin  | 123456 |
| user   | password |

## 功能说明

1. **首页** — 提供登录和注册入口
2. **注册** — 输入用户名和密码，提交后跳转到登录页
3. **登录** — 验证用户名密码，成功后进入主页，失败返回登录页
