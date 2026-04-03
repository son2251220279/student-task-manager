# 📚 HƯỚNG DẪN NỘP BÀI - DEVOPS PROJECT

## CHECKLIST HOÀN THÀNH

- [ ] Có commit history (≥5 commits)
- [ ] Có BE + FE + DB
- [ ] Có /about
- [ ] Có /health
- [ ] Có .env
- [ ] Có Dockerfile (backend + frontend)
- [ ] Có docker-compose.yml
- [ ] Push Docker Hub

---

## BƯỚC 1: CLONE / COPY PROJECT

```bash
# Copy project này vào máy của bạn
# Hoặc tải zip và giải nén
```

---

## BƯỚC 2: ĐIỀN THÔNG TIN SINH VIÊN

Mở file `backend/.env` và sửa:
```
STUDENT_NAME=Ho Ten Cua Ban
STUDENT_ID=MSSV_cua_ban
STUDENT_CLASS=Lop_cua_ban
```

Và sửa trong `docker-compose.yml`:
```yaml
STUDENT_NAME: "Ho Ten Cua Ban"
STUDENT_ID: "MSSV"
STUDENT_CLASS: "Lop"
```

---

## BƯỚC 3: KHỞI TẠO GIT

```bash
cd student-task-manager
bash git-setup.sh
```

Kết quả: 5 commits, 3 branches (main, develop, feature/task-api)

---

## BƯỚC 4: TẠO GITHUB REPOSITORY

1. Vào https://github.com → New Repository
2. Tên: `student-task-manager`
3. Public, không init README
4. Chạy lệnh:

```bash
git remote add origin https://github.com/<USERNAME>/student-task-manager.git
git push -u origin --all
```

---

## BƯỚC 5: CHẠY VỚI DOCKER

```bash
# Build và khởi động
docker-compose up -d --build

# Kiểm tra containers đang chạy
docker ps

# Xem logs
docker-compose logs -f backend
```

Truy cập:
- Frontend: http://localhost:3000
- Backend: http://localhost:5000
- Health: http://localhost:5000/health
- About: http://localhost:5000/about

---

## BƯỚC 6: PUSH LÊN DOCKER HUB

```bash
# Đăng nhập Docker Hub
docker login

# Build images với tag
docker build -t <DOCKERHUB_USER>/taskmanager-backend:latest ./backend
docker build -t <DOCKERHUB_USER>/taskmanager-frontend:latest ./frontend

# Push
docker push <DOCKERHUB_USER>/taskmanager-backend:latest
docker push <DOCKERHUB_USER>/taskmanager-frontend:latest
```

---

## BƯỚC 7: CHỤP ẢNH MINH CHỨNG

### A. VSCode - Commit history
- Mở VSCode → Source Control → xem commits

### B. GitHub - Branches  
- Vào repo → nhấn vào "main" → thấy dropdown 3 branches

### C. Docker running
```bash
docker ps
# Chụp màn hình terminal thấy 3 containers đang Up
```

### D. Trang /about
- Mở browser: http://localhost:5000/about
- Chụp màn hình JSON response

### E. Endpoint /health
- Mở browser: http://localhost:5000/health
- Thấy: {"status":"ok",...}

### F. Trang Frontend
- Mở http://localhost:3000
- Thêm vài task để có dữ liệu
- Chụp màn hình

---

## CẤU TRÚC FILE NỘP

```
student-task-manager/
├── backend/
│   ├── server.js          ✅ Express API
│   ├── package.json       ✅
│   ├── Dockerfile         ✅
│   ├── .env               ✅ (thông tin thật)
│   └── .env.example       ✅
├── frontend/
│   ├── index.html         ✅ Full SPA
│   └── Dockerfile         ✅ Nginx
├── docker-compose.yml     ✅
├── .gitignore             ✅
└── README.md              ✅
```

---

## LƯU Ý QUAN TRỌNG

1. **Đừng push file .env lên GitHub** (đã có trong .gitignore)
2. **Đổi tên Docker Hub** thành username thật của bạn
3. **Điền thông tin sinh viên thật** vào .env và docker-compose.yml
4. Kiểm tra backend kết nối được DB trước khi chụp ảnh
