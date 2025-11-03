# 项目部署指南

本指南将帮助你将这个便签应用部署到互联网，让其他人可以通过网址访问。

## 📦 方案一：本地运行（快速测试）

**适用场景**：临时测试，给局域网内的人看

### 步骤：

1. **打包项目**
   ```bash
   mvn clean package
   ```

2. **运行项目**
   ```bash
   java -jar target/demo-1.0.0.jar
   ```

3. **获取你的IP地址**
   - Windows: 在命令行输入 `ipconfig`，找到 IPv4 地址（例如：192.168.1.100）
   - 确保防火墙允许 8080 端口

4. **访问地址**
   - 本地访问：http://localhost:8080/sticky-notes
   - 局域网访问：http://你的IP:8080/sticky-notes（例如：http://192.168.1.100:8080/sticky-notes）

**缺点**：需要你的电脑一直开着，且其他人必须在同一个局域网内。

---

## ☁️ 方案二：云服务器部署（推荐）

**适用场景**：正式部署，需要公网访问

### 需要的资源：
- 一台云服务器（阿里云、腾讯云、华为云等）
- 推荐配置：1核2G，系统：Ubuntu 20.04 或 CentOS 7

### 步骤：

#### 1. 准备服务器环境

连接到服务器后，安装 Java 17 和 Maven：

```bash
# Ubuntu/Debian 系统
sudo apt update
sudo apt install openjdk-17-jdk maven -y

# CentOS/RHEL 系统
sudo yum install java-17-openjdk maven -y

# 验证安装
java -version
mvn -version
```

#### 2. 上传项目文件

方法一：使用 Git（推荐）
```bash
# 在服务器上
git clone 你的项目仓库地址
cd test20251103
```

方法二：使用 scp 上传
```bash
# 在本地电脑上执行
scp -r F:\project\corsor\test20251103 root@你的服务器IP:/opt/app/
```

#### 3. 打包项目

在服务器上执行：
```bash
cd /opt/app/test20251103  # 或你的项目路径
mvn clean package -DskipTests
```

#### 4. 运行项目

**方式一：直接运行（适合测试）**
```bash
java -jar target/demo-1.0.0.jar
```

**方式二：后台运行（推荐）**
```bash
nohup java -jar target/demo-1.0.0.jar > app.log 2>&1 &
```

**方式三：使用 systemd 服务（最稳定）**

创建服务文件：
```bash
sudo nano /etc/systemd/system/sticky-notes.service
```

添加以下内容：
```ini
[Unit]
Description=Sticky Notes Application
After=network.target

[Service]
Type=simple
User=root
WorkingDirectory=/opt/app/test20251103
ExecStart=/usr/bin/java -jar /opt/app/test20251103/target/demo-1.0.0.jar
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
```

启动服务：
```bash
sudo systemctl daemon-reload
sudo systemctl enable sticky-notes
sudo systemctl start sticky-notes
sudo systemctl status sticky-notes
```

#### 5. 配置防火墙

```bash
# Ubuntu
sudo ufw allow 8080/tcp
sudo ufw reload

# CentOS
sudo firewall-cmd --permanent --add-port=8080/tcp
sudo firewall-cmd --reload
```

#### 6. 访问应用

- http://你的服务器IP:8080/sticky-notes

#### 7. （可选）配置域名和 Nginx 反向代理

如果你有域名，可以使用 Nginx：

```bash
# 安装 Nginx
sudo apt install nginx -y  # Ubuntu
# 或
sudo yum install nginx -y  # CentOS

# 配置 Nginx
sudo nano /etc/nginx/sites-available/sticky-notes
```

添加配置：
```nginx
server {
    listen 80;
    server_name 你的域名.com;  # 替换为你的域名

    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    }
}
```

启用配置：
```bash
sudo ln -s /etc/nginx/sites-available/sticky-notes /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

---

## 🚀 方案三：免费部署平台（最简单）

### 选项 A：Railway（推荐）

1. 访问 https://railway.app
2. 使用 GitHub 登录
3. 新建项目，连接你的 GitHub 仓库
4. 配置环境变量（如果需要）
5. 点击 Deploy，自动部署

**优点**：免费额度充足，自动部署，有域名

### 选项 B：Render

1. 访问 https://render.com
2. 注册账号
3. 选择 "New Web Service"
4. 连接 GitHub 仓库
5. 配置：
   - Build Command: `mvn clean package -DskipTests`
   - Start Command: `java -jar target/demo-1.0.0.jar`
   - 环境变量：`JAVA_VERSION=17`
6. 点击 Deploy

### 选项 C：Heroku（需要信用卡）

1. 访问 https://www.heroku.com
2. 创建 Procfile 文件：
   ```
   web: java -jar target/demo-1.0.0.jar
   ```
3. 创建 system.properties 文件：
   ```
   java.runtime.version=17
   ```
4. 使用 Heroku CLI 部署

---

## 📝 生产环境优化建议

### 1. 修改配置文件

编辑 `src/main/resources/application.properties`：

```properties
# 生产环境配置
server.port=8080
server.servlet.context-path=/

# 关闭 Thymeleaf 缓存（开发时）
# spring.thymeleaf.cache=false  # 生产环境应该设为 true

# 日志配置
logging.level.root=INFO
logging.level.com.example.demo=INFO  # 生产环境建议改为 INFO
```

### 2. 打包时排除开发依赖

在 `pom.xml` 中，devtools 已经在 scope 中设置为 runtime 和 optional，打包时会自动排除。

### 3. 安全建议

- 不要在生产环境使用默认端口 8080（如果可能）
- 配置 HTTPS（使用 Let's Encrypt 免费证书）
- 设置适当的防火墙规则
- 定期更新依赖版本

---

## 🐛 常见问题

### Q1: 端口被占用怎么办？

修改 `application.properties` 中的端口：
```properties
server.port=8081
```

### Q2: 如何查看应用日志？

- 如果使用 nohup：`tail -f app.log`
- 如果使用 systemd：`sudo journalctl -u sticky-notes -f`

### Q3: 如何停止应用？

- 直接运行：按 `Ctrl+C`
- 后台运行：`ps aux | grep java` 找到进程ID，然后 `kill <进程ID>`
- systemd：`sudo systemctl stop sticky-notes`

### Q4: 如何更新部署？

1. 更新代码
2. 重新打包：`mvn clean package -DskipTests`
3. 停止旧应用
4. 启动新应用：`java -jar target/demo-1.0.0.jar`

---

## ✅ 部署检查清单

- [ ] 项目已成功打包（`mvn clean package`）
- [ ] Java 17 已安装
- [ ] 端口已开放（防火墙配置）
- [ ] 应用可以正常启动
- [ ] 可以通过浏览器访问
- [ ] （可选）域名已配置
- [ ] （可选）HTTPS 已配置
- [ ] （可选）服务已配置为开机自启

---

## 📞 需要帮助？

如果遇到问题，请检查：
1. Java 版本是否正确（需要 Java 17+）
2. 端口是否被占用
3. 防火墙是否允许访问
4. 日志文件中的错误信息

祝部署顺利！🎉

