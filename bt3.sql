
-- bảo vệ quan điểm   NOT EXISTS nhanh hơn vì nó dùng cơ chế dừng sớm 
-- chỉ cần tìm thấy 1 bản ghi là dừng ngay, không phải quét toàn bộ dữ liệu như NOT IN.
select s.email
from Students s
where not exists (
    select 1
    from Payments p
    where p.student_id = s.student_id
    and year(p.payment_date) = 2024
);