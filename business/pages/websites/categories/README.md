# Website Categories Management

Hệ thống quản lý categories cho website với đầy đủ tính năng CRUD.

## Tính năng chính

### 1. Trang chính (`/websites`)

- Hiển thị thống kê tổng quan về categories
- Quick actions để truy cập nhanh các chức năng
- Danh sách categories gần đây
- Empty state khi chưa có categories

### 2. Danh sách Categories (`/websites/categories`)

- Hiển thị tất cả categories trong bảng
- Tìm kiếm categories theo tên
- Thống kê chi tiết (tổng số, có articles, mới tạo)
- Empty state với hướng dẫn tạo category đầu tiên
- Xóa categories với xác nhận

### 3. Tạo Category mới (`/websites/categories/new`)

- Form tạo category với validation
- Auto-generate slug từ tên
- Validation đầy đủ cho tất cả trường

### 4. Chỉnh sửa Category (`/websites/categories/[id]`)

- Load dữ liệu category hiện tại
- Form chỉnh sửa với validation
- Xử lý lỗi khi category không tồn tại

## Cấu trúc dữ liệu

```typescript
interface Category {
  id: string;
  name: {
    origin: string;
  };
  slug: string;
  description: string;
  created_at: string;
  updated_at: string;
  articles?: Article[];
}
```

## API Endpoints

- `GET /api/v1/websites/categories` - Lấy danh sách categories
- `GET /api/v1/websites/categories/{id}` - Lấy chi tiết category
- `POST /api/v1/websites/categories` - Tạo category mới
- `PUT /api/v1/websites/categories/{id}` - Cập nhật category
- `DELETE /api/v1/websites/categories/{id}` - Xóa category

## Error Handling

Hệ thống xử lý các loại lỗi:

- 401: Authentication required
- 403: Permission denied
- 404: Category not found
- 400: Invalid data
- 409: Duplicate name/slug
- 500: Server error

## Empty States

- Khi database trống: Hiển thị hướng dẫn tạo category đầu tiên
- Khi có lỗi: Hiển thị thông báo lỗi cụ thể
- Khi loading: Hiển thị spinner loading

## Validation Rules

- **Name**: Required, 2-255 characters
- **Slug**: Optional, max 255 characters, chỉ chứa chữ thường, số và dấu gạch ngang
- **Description**: Optional, max 1000 characters

## Cách sử dụng

1. Truy cập `/websites` để xem tổng quan
2. Click "View Categories" để xem danh sách
3. Click "Add Category" để tạo mới
4. Click "Edit" trên category để chỉnh sửa
5. Click "Delete" để xóa (có xác nhận)
