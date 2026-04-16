create database h;
use h;
-- 1. Cầu trúc bảng đơn hàng hiện tại
CREATE TABLE ORDERS (
OrderID INT PRIMARY KEY auto_increment,
CustomerName VARCHAR(100),
OrderDate DATETIME,
TotalAmount DECIMAL(18, 2),
Status VARCHAR(20), -- 'Completed', 'Canceled', 'Pending'
 -- Giải pháp Soft Delete thường yêu cầu thêm cột này:
IsDeleted BIT DEFAULT 0
);
INSERT INTO ORDERS (CustomerName, OrderDate, TotalAmount, Status) VALUES
(N'Nguyên Văn A', '2023-01-10', 500000, 'Completed' ),
(N'Khách hàng vẫng lai', '2023-02-15', 1200000, 'Canceled' ), -- "Rac" cần xử lý
(N'Trần Thị B', '2023-05-20', 300000, 'Canceled' ),
(N'Lê Văn C', '2024-01-05', 850000, 'Completed' );
SELECT * FROM ORDERS WHERE Status = 'Completed';
delete from ORDERS
where Status =  'Canceled'

-- cách 1 drop đi những dữ liệu rác nhưng khi cần thì sẽ không thể lấy lại được 
-- cách 2 dùng delet khi cần thì vẫn có thể lấy ra khi kiểm toán