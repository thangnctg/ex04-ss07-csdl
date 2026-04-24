/* 
1. Khám nghiệm tử thi
Trong logic toán học, NOT IN (1, 2, NULL) tương đương với id != 1 AND id != 2 AND id != NULL. Vì mọi phép so sánh với NULL đều trả về UNKNOWN, nên cả biểu thức phức hợp này không bao giờ có thể là TRUE, dẫn đến kết quả trả về luôn trống

2. Giải pháp kiến trúc
Cần thêm mệnh đề WHERE course_id IS NOT NULL vào ngay bên trong Subquery để loại bỏ các dòng rác trước khi thực hiện phép so sánh
*/

-- code
select * from Courses 
where id not in (
select course_id 
from Enrollments 
where course_id is not null
);