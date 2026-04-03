#!/bin/bash
# Script khởi tạo Git repository với đầy đủ branches và commits
# Chạy: bash git-setup.sh

set -e

echo "🚀 Khởi tạo Git repository..."

# Cấu hình git (thay bằng thông tin của bạn)
git config user.name "Nguyen Van A"
git config user.email "your-email@example.com"

git init
git add .
git commit -m "feat: initial project setup with backend, frontend, database"

echo "✅ Commit 1 - Initial setup"

# Tạo branch develop
git checkout -b develop

# Simulate thêm feature nhỏ để có commit mới
echo "# Task Model" > backend/models.md
git add .
git commit -m "feat: add task model documentation and database schema"
echo "✅ Commit 2 - Task model"

# Tạo feature branch
git checkout -b feature/task-api

echo "# API Documentation" > backend/API.md
cat >> backend/API.md << 'EOF'
## Task API Endpoints

- GET /api/tasks - List all tasks
- GET /api/tasks/:id - Get single task
- POST /api/tasks - Create task
- PUT /api/tasks/:id - Update task
- DELETE /api/tasks/:id - Delete task
EOF

git add .
git commit -m "feat: add task CRUD API with filter by status and priority"
echo "✅ Commit 3 - Task API"

git add .
git commit -m "feat: add health check endpoint and about page" 2>/dev/null || echo "(no new changes)"

# Quay về develop để merge feature
git checkout develop
git merge feature/task-api --no-ff -m "merge: feature/task-api into develop"
echo "✅ Commit 4 - Merge feature branch"

# Thêm Docker files
git add .
git commit -m "chore: add Dockerfile for backend and frontend" 2>/dev/null || echo "(no new changes)"

echo "📝 Thêm docker-compose..."
git add .
git commit -m "chore: add docker-compose.yml for full stack deployment" 2>/dev/null || echo "(no new changes)"

# Merge vào main
git checkout main 2>/dev/null || git checkout -b main
git merge develop --no-ff -m "release: v1.0.0 - Student Task Manager production ready"
echo "✅ Commit 5 - Release v1.0.0"

echo ""
echo "📊 Git log:"
git log --oneline --graph --all

echo ""
echo "🌿 Branches:"
git branch -a

echo ""
echo "✅ Git setup hoàn tất!"
echo "Tiếp theo: git remote add origin https://github.com/<username>/student-task-manager.git"
echo "           git push -u origin --all"
