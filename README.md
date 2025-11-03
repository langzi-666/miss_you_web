# Spring Boot Web 项目

这是一个基于 Spring Boot 的 Web 项目示例。

## 项目结构

```
.
├── pom.xml                          # Maven 配置文件
├── src
│   ├── main
│   │   ├── java
│   │   │   └── com
│   │   │       └── example
│   │   │           └── demo
│   │   │               ├── DemoApplication.java      # 主应用类
│   │   │               └── controller
│   │   │                   └── HelloController.java  # REST 控制器
│   │   └── resources
│   │       └── application.properties                # 应用配置文件
│   └── test
│       └── java                                      # 测试代码目录
└── README.md                                         # 项目说明文档
```

## 技术栈

- Java 17
- Spring Boot 3.2.0
- Maven

## 快速开始

### 前提条件

- JDK 17 或更高版本
- Maven 3.6+ 

### 运行项目

1. 使用 Maven 运行：
```bash
mvn spring-boot:run
```

2. 或者先编译再运行：
```bash
mvn clean package
java -jar target/demo-1.0.0.jar
```

### 访问应用

项目启动后，访问以下 URL：

- **便签应用**：http://localhost:8080/sticky-notes （主页面）
- **健康检查**：http://localhost:8080/api/hello
- **应用信息**：http://localhost:8080/api/info

## API 接口

### GET /api/hello

返回欢迎信息和当前时间戳。

**响应示例：**
```json
{
  "message": "你好，欢迎使用 Spring Boot Web 项目！",
  "timestamp": "2024-01-01T12:00:00",
  "status": "success"
}
```

### GET /api/info

返回应用基本信息。

**响应示例：**
```json
{
  "application": "Spring Boot Web Demo",
  "version": "1.0.0",
  "description": "这是一个 Spring Boot Web 项目示例"
}
```

## 开发说明

### 修改端口

在 `src/main/resources/application.properties` 中修改：
```properties
server.port=8080
```

### 添加新的控制器

1. 在 `src/main/java/com/example/demo/controller/` 目录下创建新的 Controller 类
2. 使用 `@RestController` 和 `@RequestMapping` 注解

### 添加依赖

在 `pom.xml` 的 `<dependencies>` 标签中添加所需依赖。

## 常见问题

### 端口被占用

如果 8080 端口被占用，可以在 `application.properties` 中修改为其他端口，例如：
```properties
server.port=8081
```

## 部署说明

详细的部署指南请查看 [DEPLOY.md](DEPLOY.md)

### 快速打包

```bash
# 打包项目（跳过测试）
mvn clean package -DskipTests

# 运行打包后的应用
java -jar target/demo-1.0.0.jar
```

## 项目创建日期

2024年 - Spring Boot Web 项目初始化

