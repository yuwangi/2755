# 智慧图书管理系统 (Smart Book Management System)

一个现代化的图书管理系统，采用最新的技术栈构建，提供流畅的用户体验和高效的管理功能。

## 🛠 技术栈

- **前端**: Vue 3 + Vite + Windi CSS + Element Plus
- **后端**: Spring Boot + MyBatis
- **数据库**: MySQL 8.0
- **部署**: Docker + Docker Compose

## 🚀 启动与开发指南

### 1. 环境依赖
- **Docker & Docker Compose**: 推荐用于生产或快速测试场景。
- **JDK 17**: 核心后端运行环境。
- **Node.js 20+**: 前端开发及构建。
- **Maven 3.8+**: 后端依赖管理。

### 2. 一键式容器部署 (推荐)
系统已完全容器化，支持一键部署：
```bash
# 自动构建镜像并启动所有服务（数据库、后端、前端）
docker compose up -d --build
```
启动后访问地址：
- **前端系统**: [http://localhost:32755](http://localhost:32755)
- **后端 API**: [http://localhost:12755](http://localhost:12755)
- **数据库**: `localhost:13606` (初始化账号 `root` / `root`)

### 3. 本地手动开发调试
如果您需要进行代码修改和物理机调试，可按以下步骤操作：

#### 数据库准备
1. 启动本地 MySQL 8.0。
2. 执行 `./backend/src/main/resources/schema.sql` 脚本初始化结构和数据。

#### 后端启动
```bash
cd backend
# 使用 Maven 构建并运行
mvn clean spring-boot:run
```
后端默认运行在 `8080` 端口。

#### 前端启动
```bash
cd frontend
# 安装依赖
npm install
# 启动开发服务器
npm run dev
```
前端开发服务器默认运行在 `5173` 端口，已预置 `/api` 代理转发。

---

## 🧪 测试账号
| 用户名 | 密码 | 角色 |
| :--- | :--- | :--- |
| `admin` | `123456` | 系统管理员 |

## ✨ 主要功能

- **现代化登录**: 左右布局设计，支持 JWT 认证。
- **图书管理**: 完整的 CRUD（增删改查）功能。
- **搜索过滤**: 支持按书名、作者或分类进行模糊搜索。
- **响应式排版**: 适配不同尺寸的屏幕。
- **交互细节**: 使用 Element Plus 组件库，提供美观的弹窗、提示和加载状态。
