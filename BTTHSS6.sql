use ss6;
-- Tạo bảng Danh mục bài viết
CREATE TABLE post_categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);

-- Tạo bảng Bài viết
CREATE TABLE posts (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    content TEXT,
    cat_id INT -- Khóa ngoại liên kết tới categories
);

-- Chèn dữ liệu mẫu cho Danh mục
INSERT INTO post_categories (category_name) VALUES 
('Công nghệ'),   -- ID: 1
('Đời sống'),    -- ID: 2
('Giáo dục'),    -- ID: 3
('Thể thao'),    -- ID: 4
('Ẩm thực');      -- ID: 5 (Danh mục trống)

-- Chèn dữ liệu mẫu cho Bài viết
INSERT INTO posts (title, cat_id) VALUES 
('Lộ diện iPhone 18', 1),
('AI thay đổi thế giới', 1),
('Cách nấu phở ngon', 2),
('Mẹo học tiếng Anh', 3),
('Bài viết không có danh mục 1', NULL), -- Post mồ côi
('Bài viết không có danh mục 2', NULL); -- Post mồ côi

-- Câu 1: Liệt kê danh sách các bài viết kèm theo tên danh mục của chúng. Chỉ hiển thị những bài viết nào đã được phân loại vào một danh mục cụ thể.
-- Câu 2: Hiển thị tất cả các bài viết có trong cơ sở dữ liệu. Với những bài viết chưa được gán danh mục, cột "Tên danh mục" phải hiển thị giá trị NULL.
-- Câu 3: Liệt kê tất cả các danh mục có trong hệ thống, kèm theo tiêu đề các bài viết thuộc danh mục đó (nếu có).
-- Câu 4: Tìm ra những bài viết đang ở trạng thái "mồ côi" (những bài viết chưa được đưa vào bất kỳ danh mục nào).
-- Câu 5: Xuất danh sách các danh mục hiện đang "trống" (những danh mục chưa có bất kỳ bài viết nào được đăng).
-- Câu 6: Thống kê số lượng bài viết theo từng danh mục. Yêu cầu hiển thị đầy đủ tên tất cả danh mục, danh mục nào không có bài viết thì số lượng phải hiển thị là 0.
-- Câu 7: Lấy ra danh sách các bài viết kèm tên danh mục, nhưng chỉ lọc ra những bài viết thuộc về các danh mục có tên chứa chữ "Công nghệ".
-- Câu 8: Hiển thị danh sách gồm: Tên danh mục và Tiêu đề bài viết. Kết quả phải bao gồm cả những bài viết chưa có danh mục và những danh mục chưa có bài viết (Sử dụng phép gộp kết quả).
-- Câu 9: Tìm danh mục có số lượng bài viết nhiều nhất. Hiển thị: Tên danh mục và Tổng số bài.
-- Câu 10: Hiển thị danh sách các bài viết kèm tên danh mục, sắp xếp thứ tự theo Tên danh mục từ A-Z. Nếu trùng tên danh mục thì sắp xếp theo Ngày đăng giảm dần.

-- Câu 1:
select p.post_id,p.title,p.content,pc.category_id,pc.category_name
from posts p
inner join post_categories pc
on p.cat_id = pc.category_id;
-- Câu 2:
select p.post_id,p.title,p.content,pc.category_id,pc.category_name
from posts p
left join post_categories pc
on p.cat_id = pc.category_id; 
-- Câu 3:
select p.post_id,p.title,p.content,pc.category_id,pc.category_name
from posts p
right join post_categories pc
on p.cat_id = pc.category_id; 
-- Câu 4 
select p.post_id,p.title
from posts p
where cat_id is null;
-- Câu 5
select category_id,category_name
from post_categories 
where category_id = 5;
-- Câu 6
select category_name, count(post_id)