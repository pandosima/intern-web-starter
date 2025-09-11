# HR Management System

Hệ thống quản lý nhân sự được xây dựng với Django + Nuxt.js

## 🚀 Khởi động nhanh

### Tự động (Khuyến nghị)
```bash
cd /Users/nguyen/Downloads/CDCN/intern-web-starter
./start-hr-system.sh
```

### Thủ công
1. **Backend (Django)**:
```bash
cd backend
source ../.venv/bin/activate
python manage.py runserver 127.0.0.1:8000
```

2. **Frontend (Nuxt.js)**:
```bash
cd business
npm run dev
```

## 📊 Tính năng HR System

### ✅ Đã hoàn thành:
- **Dashboard thống kê**: Hiển thị số liệu tổng quan
- **Quản lý nhân viên**: Danh sách 10 nhân viên fake data
- **Quản lý vai trò**: 8 vai trò với phân quyền
- **Giao diện responsive**: Tailwind CSS + Vue 3
- **Authentication**: Tích hợp sẵn trong layout
- **Biểu đồ**: Canvas-based charts hiển thị thống kê

### 🎯 Fake Data bao gồm:

#### Nhân viên (10 người):
- Nguyễn Văn A (CEO)
- Trần Thị B (CTO) 
- Lê Văn C (HR Manager)
- Phạm Thị D (Developer)
- Hoàng Văn E (Designer)
- Võ Thị F (Marketing)
- Đặng Văn G (Sales)
- Bùi Thị H (Accountant)
- Lý Văn I (Support)
- Đinh Thị J (Intern)

#### Vai trò (8 roles):
- **CEO**: Toàn quyền quản lý
- **CTO**: Quản lý kỹ thuật  
- **HR Manager**: Quản lý nhân sự
- **Developer**: Phát triển sản phẩm
- **Designer**: Thiết kế UI/UX
- **Marketing**: Marketing & PR
- **Sales**: Bán hàng
- **Accountant**: Kế toán

## 🌐 URLs

### Frontend (Nuxt.js)
- **Trang chủ**: http://127.0.0.1:3008
- **HR Dashboard**: http://127.0.0.1:3008/hrm
- **Danh sách nhân viên**: http://127.0.0.1:3008/hrm/employees
- **Quản lý vai trò**: http://127.0.0.1:3008/hrm/roles

### Backend (Django)
- **API Base**: http://127.0.0.1:8000
- **Django Admin**: http://127.0.0.1:8000/admin
- **API Documentation**: http://127.0.0.1:8000/api/

## 🛠️ Cấu trúc dự án

```
intern-web-starter/
├── backend/                 # Django API
│   ├── hr/                 # HR App với Employee, Role models
│   └── manage.py
├── business/               # Nuxt.js Frontend  
│   ├── pages/hrm/         # HR Pages
│   ├── components/hrm/    # HR Components
│   └── layouts/hrm.vue    # HR Layout
└── start-hr-system.sh    # Startup script
```

## 📱 Screenshot tính năng

1. **Dashboard HR**: Cards thống kê + Charts
2. **Employee List**: Bảng danh sách + Filter + Search
3. **Role Management**: Phân quyền + Assignment
4. **Responsive Design**: Mobile-first approach

## 🔧 Tech Stack

- **Backend**: Django 5.0.4 + Django REST Framework
- **Frontend**: Nuxt.js 3.19.1 + Vue 3 + TypeScript
- **Styling**: Tailwind CSS + HeadlessUI
- **Database**: SQLite (development)
- **Authentication**: Django Auth + Nuxt Auth
- **Charts**: Canvas API (custom implementation)

## 🐛 Troubleshooting

### Lỗi compilation Vue:
```bash
# Xóa cache và restart
cd business
rm -rf .nuxt node_modules/.cache
npm run dev
```

### Lỗi Django models:
```bash
cd backend
python manage.py makemigrations hr
python manage.py migrate
```

### Reset fake data:
```bash
cd backend
python manage.py shell -c "from hr.models import Employee, Role; Employee.objects.all().delete(); Role.objects.all().delete()"
python seed_data.py
```

## ✨ Next Steps

- [ ] Thêm API endpoints cho frontend
- [ ] Authentication tích hợp
- [ ] CRUD operations cho Employee/Role
- [ ] Real-time notifications
- [ ] Export/Import data
- [ ] Advanced reporting
