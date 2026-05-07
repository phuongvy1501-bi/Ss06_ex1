/* * GIẢI THÍCH: 
 * - Dùng WHERE để lọc các đơn hàng thành công (tầng dữ liệu thô).
 * - Dùng HAVING để lọc tổng doanh thu > 0 (tầng dữ liệu sau khi gộp).
 */

SELECT 
    city, 
    SUM(total_price) AS revenue
FROM 
    Bookings
-- Bước 1: Loại bỏ các đơn chưa hoàn tất ngay từ đầu để tối ưu hiệu năng
WHERE 
    status = 'COMPLETED'
-- Bước 2: Gom nhóm theo từng thành phố
GROUP BY 
    city
-- Bước 3: Lọc kết quả dựa trên tổng doanh thu đã tính toán
HAVING 
    SUM(total_price) > 0;