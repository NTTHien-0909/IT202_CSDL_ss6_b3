-- Thiết kế I/O & Luồng
-- gom nhóm theo user_id
-- tổng số đơn count(*)
-- số đơn bị hủy với status =  'CANCELLED'  

-- from lấy dữ liệu bookings
-- group by gom nhóm user_id
-- tính tổng số đơn: count(*)
-- tính sum với status la  'CANCELLED' 
-- having để lọc tổng đơn >= 10, đơn hủy > 5

select user_id
from Bookings
group by user_id
having count(*) >= 10
and sum(status = 'CANCELLED') > 5;