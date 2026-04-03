# 📋 Student Task Manager

Ứng dụng quản lý công việc cá nhân dành cho sinh viên. Được xây dựng với Node.js, PostgreSQL và triển khai bằng Docker.

---

## 👤 Thông tin sinh viên

| Trường | Thông tin |
|--------|-----------|
| **Họ tên** | Nguyen Van A |
| **MSSV** | 2021XXXXX |
| **Lớp** | CNTT01-K2021 |

---

## 🚀 Cách chạy dự án

### Yêu cầu
- Docker & Docker Compose đã cài đặt

### Chạy với Docker Compose

```bash
# Clone project
git clone https://github.com/<your-username>/student-task-manager.git
cd student-task-manager

# Khởi động toàn bộ hệ thống
docker-compose up -d

# Xem logs
docker-compose logs -f
```

Sau đó truy cập:
- **Frontend:** http://localhost:3000
- **Backend API:** http://localhost:5000
- **Health Check:** http://localhost:5000/health
- **About:** http://localhost:5000/about

---

## 🏗️ Kiến trúc hệ thống

```
┌─────────────────┐    ┌─────────────────┐    ┌─────────────────┐
│   Frontend      │    │    Backend      │    │   PostgreSQL    │
│   (Nginx:80)    │───▶│  (Node.js:5000) │───▶│   (Port:5432)   │
│   Port: 3000    │    │                 │    │                 │
└─────────────────┘    └─────────────────┘    └─────────────────┘
```

---

## 📡 API Endpoints

| Method | Endpoint | Mô tả |
|--------|----------|-------|
| GET | `/health` | Health check |
| GET | `/about` | Thông tin sinh viên |
| GET | `/api/tasks` | Lấy danh sách task |
| GET | `/api/tasks/:id` | Lấy chi tiết task |
| POST | `/api/tasks` | Tạo task mới |
| PUT | `/api/tasks/:id` | Cập nhật task |
| DELETE | `/api/tasks/:id` | Xóa task |
| GET | `/api/stats` | Thống kê task |

---

## 🐳 Docker Hub

```bash
# Build images
docker build -t <dockerhub-username>/taskmanager-backend ./backend
docker build -t <dockerhub-username>/taskmanager-frontend ./frontend

# Push lên Docker Hub
docker push <dockerhub-username>/taskmanager-backend
docker push <dockerhub-username>/taskmanager-frontend
```

---

## 🌿 Git Branch Strategy

- `main` — Production stable
- `develop` — Development branch
- `feature/task-api` — Feature branches

---

## ⚙️ Environment Variables

Xem file `.env.example` trong thư mục `backend/`.

```env
PORT=5000
APP_NAME=Student Task Manager
DB_HOST=db
DB_PORT=5432
DB_NAME=taskdb
DB_USER=postgres
DB_PASSWORD=postgres123
STUDENT_NAME=Nguyen Van A
STUDENT_ID=2021XXXXX
STUDENT_CLASS=CNTT01-K2021
```
