/*
1. Bản vẽ Data Flow & Grouping Logic
- Luồng dữ liệu: Users (1) <-> Bookings (n) <-> Hotels (1)
Gruoping : Group by theo cặp (u.user_id, h.star_rating).
=> hệ thống sẽ tách biệt khách hàng chi tiền ở khách sạn có rating nào
*/

/*
Quy trình chống bẫy: Có những đơn hàng được hoàn tiền 1 phần nên total_price bị lưu là số âm (-2.000.000). Bạn xử lý dữ liệu rác này ở WHERE hay HAVING để tối ưu?
=> WHERE vì WHERE chạy trước GROUP BY → giảm dữ liệu đầu vào
*/

SELECT 
    u.user_name,
    h.star_rating,
    SUM(b.total_price) AS total_spent
FROM Bookings b
JOIN Users u 
    ON b.user_id = u.user_id
JOIN Hotels h 
    ON b.hotel_id = h.hotel_id
WHERE 
    b.status = 'COMPLETED'
    AND b.total_price > 0
GROUP BY 
    u.user_id, u.user_name, h.star_rating
HAVING 
    SUM(b.total_price) > 50000000
ORDER BY 
    h.star_rating DESC,
    total_spent DESC;