
USE leviosa_resort;
-- ==========================
-- BẢNG: ROOM_TYPES
-- ==========================
CREATE TABLE ROOM_TYPES (
    RoomTypeID INT AUTO_INCREMENT PRIMARY KEY,
    TypeName NVARCHAR(100),
    Description NVARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ==========================
-- BẢNG: ROOMS
-- ==========================
CREATE TABLE ROOMS (
    RoomID INT AUTO_INCREMENT PRIMARY KEY,
    RoomNumber NVARCHAR(10),
    RoomTypeID INT,
    Status NVARCHAR(20),
    Single_Bed INT,
    Double_Bed INT,
	PricePerNight DECIMAL(10,2),
    MaxGuests INT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (RoomTypeID) REFERENCES ROOM_TYPES(RoomTypeID)
);

-- ==========================
-- BẢNG: CUSTOMERS
-- ==========================
CREATE TABLE CUSTOMERS (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName NVARCHAR(100),
    Gender NVARCHAR(10),
    Phone NVARCHAR(20),
    Email NVARCHAR(100),
    IDNumber NVARCHAR(20),
    Address NVARCHAR(255),
    Password NVARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ==========================
-- BẢNG: STAFFS
-- ==========================
CREATE TABLE STAFFS (
    StaffID INT AUTO_INCREMENT PRIMARY KEY,
    FullName NVARCHAR(100),
    Role NVARCHAR(50),
    Phone NVARCHAR(20),
    Email NVARCHAR(100),
    password NVARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ==========================
-- BẢNG: SERVICES
-- ==========================
CREATE TABLE SERVICES (
    ServiceID INT AUTO_INCREMENT PRIMARY KEY,
    ServiceName NVARCHAR(100),
    Description NVARCHAR(255),
    Price DECIMAL(10,2),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ==========================
-- BẢNG: BOOKINGS
-- ==========================
CREATE TABLE BOOKINGS (
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    CustomerID INT,
    StaffID INT NULL,
    AdultAmount INT,
    ChildAmount INT,
    BookingDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Status NVARCHAR(30), 
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (CustomerID) REFERENCES CUSTOMERS(CustomerID),
    FOREIGN KEY (StaffID) REFERENCES STAFFS(StaffID)
);

-- ==========================
-- BẢNG: BOOKING_ROOMS
-- ==========================
CREATE TABLE BOOKING_ROOMS (
    BookingRoomID INT AUTO_INCREMENT PRIMARY KEY,
    BookingID INT,
    RoomID INT,
	CheckInDate DATE NOT NULL,
    CheckOutDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2), -- Giá phòng x số ngày ở
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (BookingID) REFERENCES BOOKINGS(BookingID),
    FOREIGN KEY (RoomID) REFERENCES ROOMS(RoomID)
);

-- ==========================
-- BẢNG: BOOKING_SERVICES
-- ==========================
CREATE TABLE BOOKING_SERVICES (
    BookingServiceID INT AUTO_INCREMENT PRIMARY KEY,
    BookingID INT,
    ServiceID INT,
    DateUsage DATETIME DEFAULT CURRENT_TIMESTAMP,
    Quantity INT,
    TotalServicePrice DECIMAL(10,2), -- Giá DV x số lượng
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (BookingID) REFERENCES BOOKINGS(BookingID),
    FOREIGN KEY (ServiceID) REFERENCES SERVICES(ServiceID)
);

-- ==========================
-- BẢNG: PAYMENTS
-- ==========================
CREATE TABLE PAYMENTS (
    PaymentID INT AUTO_INCREMENT PRIMARY KEY,
    BookingID INT,
    PaymentDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    Amount DECIMAL(10,2),
    PaymentMethod NVARCHAR(30),
    PaymentStatus NVARCHAR(20),
    Discount_Name VARCHAR(100),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
	FOREIGN KEY (Discount_Name) REFERENCES DISCOUNTS(Discount_Name),
    FOREIGN KEY (BookingID) REFERENCES BOOKINGS(BookingID)
);

-- ==========================
-- BẢNG: FEEDBACK
-- ==========================
CREATE TABLE FEEDBACK (
    FeedbackID INT AUTO_INCREMENT PRIMARY KEY,
    FullName NVARCHAR(100),
    Email NVARCHAR(100),
    Phone NVARCHAR(20),
    Message NVARCHAR(255),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE DISCOUNTS (
    Discount_Name VARCHAR(100) PRIMARY KEY,
    Percent DECIMAL(5,2)
);


INSERT INTO DISCOUNTS (Discount_Name, Percent)
VALUES
('LEVIOSA10', 10.00),         -- Giảm 10% cho khách mới
('SUMMER25', 25.00),          -- Giảm 25% cho gói nghỉ hè
('HONEYMOON15', 15.00),       -- Giảm 15% cho khách trăng mật
('WEEKEND20', 20.00),         -- Giảm 20% cho cuối tuần
('VIP30', 30.00),             -- Giảm 30% cho hội viên VIP
('LEVIOBLACK50', 50.00);      -- Giảm 50% dịp Black Friday


#INSERT DATA ROOM_TYPES
INSERT INTO ROOM_TYPES (RoomTypeName, Description)
VALUES 
(N'Standard', N'Phòng tiêu chuẩn ấm cúng, đầy đủ tiện nghi cơ bản, view sân vườn'),
(N'Superior', N'Không gian rộng rãi, hiện đại, ban công view hồ bơi.'),
(N'Deluxe', N'Hạng phòng sang trọng, diện tích lớn, nội thất cao cấp, view biển.'),
(N'Villa', N'Biệt thự riêng tư, 3 phòng ngủ, có hồ bơi và phòng khách riêng, view biển.');

-- ==========================
-- THÊM LOẠI PHÒNG SERVICE
-- ==========================
INSERT INTO ROOM_TYPES (TypeName, Description, PricePerNight, MaxGuests)
VALUES (N'Service', N'Khu dịch vụ và tiện ích, không có giường nghỉ.', 0, 0);

-- ==========================
-- DỮ LIỆU HÓA ĐƠN
-- ==========================
INSERT INTO PAYMENTS
(BookingID, PaymentDate, Amount, PaymentMethod, PaymentStatus)
VALUES
(1, '2025-06-01 10:30:00', 2500000.00, 'Credit Card', 'PAID'),
(2, '2025-06-03 14:15:00', 1800000.00, 'Bank Transfer', 'UNPAID');

-- ==========================
-- DỮ LIỆU PHÒNG
-- ==========================
-- Khu A - Leviosa Garden (Standard)
INSERT INTO ROOMS (RoomNumber, RoomTypeID, Status, Single_Bed, Double_Bed)
VALUES
-- Tầng 1
('A-101', 1, 'Available', 1, 1),
('A-102', 1, 'Available', 2, 1),
('A-103', 1, 'Available', 1, 2),
('A-104', 1, 'Available', 2, 2),
('A-105', 1, 'Available', 3, 0),

-- Tầng 2
('A-201', 1, 'Available', 4, 0),
('A-202', 1, 'Available', 1, 1),
('A-203', 1, 'Available', 2, 1),
('A-204', 1, 'Available', 1, 2),
('A-205', 1, 'Available', 2, 2),

-- Tầng 3
('A-301', 1, 'Available', 3, 0),
('A-302', 1, 'Available', 4, 0),
('A-303', 1, 'Available', 1, 1),
('A-304', 1, 'Available', 2, 1),
('A-305', 1, 'Available', 1, 2),

-- Tầng 4
('A-401', 1, 'Available', 2, 2),
('A-402', 1, 'Available', 3, 0),
('A-403', 1, 'Available', 4, 0),
('A-404', 1, 'Available', 1, 1),
('A-405', 1, 'Available', 2, 1),

-- Tầng 5
('A-501', 1, 'Available', 1, 2),
('A-502', 1, 'Available', 2, 2),
('A-503', 1, 'Available', 3, 0),
('A-504', 1, 'Available', 4, 0),
('A-505', 1, 'Available', 1, 1),

-- Tầng 6
('A-601', 1, 'Available', 2, 1),
('A-602', 1, 'Available', 1, 2),
('A-603', 1, 'Available', 2, 2),
('A-604', 1, 'Available', 3, 0),
('A-605', 1, 'Available', 4, 0),

-- Tầng 7
('A-701', 1, 'Available', 1, 1),
('A-702', 1, 'Available', 2, 1),
('A-703', 1, 'Available', 1, 2),
('A-704', 1, 'Available', 2, 2),
('A-705', 1, 'Available', 3, 0),

-- Tầng 8
('A-801', 1, 'Available', 4, 0),
('A-802', 1, 'Available', 1, 1),
('A-803', 1, 'Available', 2, 1),
('A-804', 1, 'Available', 1, 2),
('A-805', 1, 'Available', 2, 2);

-- Khu B - Leviosa Lake View (Superior)
INSERT INTO ROOMS (RoomNumber, RoomTypeID, Status, Single_Bed, Double_Bed)
VALUES
-- Tầng 1
('B-101', 2, 'Available', 1, 1),
('B-102', 2, 'Available', 2, 1),
('B-103', 2, 'Available', 1, 2),
('B-104', 2, 'Available', 2, 2),
('B-105', 2, 'Available', 3, 0),

-- Tầng 2
('B-201', 2, 'Available', 4, 0),
('B-202', 2, 'Available', 1, 1),
('B-203', 2, 'Available', 2, 1),
('B-204', 2, 'Available', 1, 2),
('B-205', 2, 'Available', 2, 2),

-- Tầng 3
('B-301', 2, 'Available', 3, 0),
('B-302', 2, 'Available', 4, 0),
('B-303', 2, 'Available', 1, 1),
('B-304', 2, 'Available', 2, 1),
('B-305', 2, 'Available', 1, 2),

-- Tầng 4
('B-401', 2, 'Available', 2, 2),
('B-402', 2, 'Available', 3, 0),
('B-403', 2, 'Available', 4, 0),
('B-404', 2, 'Available', 1, 1),
('B-405', 2, 'Available', 2, 1),

-- Tầng 5
('B-501', 2, 'Available', 1, 2),
('B-502', 2, 'Available', 2, 2),
('B-503', 2, 'Available', 3, 0),
('B-504', 2, 'Available', 4, 0),
('B-505', 2, 'Available', 1, 1),

-- Tầng 6
('B-601', 2, 'Available', 2, 1),
('B-602', 2, 'Available', 1, 2),
('B-603', 2, 'Available', 2, 2),
('B-604', 2, 'Available', 3, 0),
('B-605', 2, 'Available', 4, 0),

-- Tầng 7
('B-701', 2, 'Available', 1, 1),
('B-702', 2, 'Available', 2, 1),
('B-703', 2, 'Available', 1, 2),
('B-704', 2, 'Available', 2, 2),
('B-705', 2, 'Available', 3, 0),

-- Tầng 8
('B-801', 2, 'Available', 4, 0),
('B-802', 2, 'Available', 1, 1),
('B-803', 2, 'Available', 2, 1),
('B-804', 2, 'Available', 1, 2),
('B-805', 2, 'Available', 2, 2);

-- Khu C - Leviosa Beach Villas (Deluxe)
INSERT INTO ROOMS (RoomNumber, RoomTypeID, Status, Single_Bed, Double_Bed)
VALUES
-- Tầng 1
('C-101', 3, 'Available', 1, 1),
('C-102', 3, 'Available', 2, 1),
('C-103', 3, 'Available', 1, 2),
('C-104', 3, 'Available', 2, 2),
('C-105', 3, 'Available', 3, 0),
('C-106', 3, 'Available', 4, 0),

-- Tầng 2
('C-201', 3, 'Available', 1, 1),
('C-202', 3, 'Available', 2, 1),
('C-203', 3, 'Available', 1, 2),
('C-204', 3, 'Available', 2, 2),
('C-205', 3, 'Available', 3, 0),
('C-206', 3, 'Available', 4, 0),

-- Tầng 3
('C-301', 3, 'Available', 1, 1),
('C-302', 3, 'Available', 2, 1),
('C-303', 3, 'Available', 1, 2),
('C-304', 3, 'Available', 2, 2),

-- Tầng 4
('C-401', 3, 'Available', 1, 1),
('C-402', 3, 'Available', 2, 1),
('C-403', 3, 'Available', 1, 2),
('C-404', 3, 'Available', 2, 2),

-- Tầng 5
('C-501', 3, 'Available', 1, 1),
('C-502', 3, 'Available', 2, 1),
('C-503', 3, 'Available', 1, 2),
('C-504', 3, 'Available', 2, 2),
('C-505', 3, 'Available', 3, 0),
('C-506', 3, 'Available', 4, 0),

-- Tầng 6
('C-601', 3, 'Available', 1, 1),
('C-602', 3, 'Available', 2, 1),
('C-603', 3, 'Available', 1, 2),
('C-604', 3, 'Available', 2, 2),
('C-605', 3, 'Available', 3, 0),
('C-606', 3, 'Available', 4, 0),

-- Tầng 7
('C-701', 3, 'Available', 1, 1),
('C-702', 3, 'Available', 2, 1),
('C-703', 3, 'Available', 1, 2),
('C-704', 3, 'Available', 2, 2),

-- Tầng 8
('C-801', 3, 'Available', 1, 1),
('C-802', 3, 'Available', 2, 1),
('C-803', 3, 'Available', 1, 2),
('C-804', 3, 'Available', 2, 2);

-- Khu D - Leviosa Royal (Villa)
INSERT INTO ROOMS (RoomNumber, RoomTypeID, Status, Single_Bed, Double_Bed)
VALUES
-- Tầng 1
('D-101', 4, 'Available', 2, 2),
('D-102', 4, 'Available', 1, 3),
('D-103', 4, 'Available', 3, 1),
('D-104', 4, 'Available', 2, 2),
('D-105', 4, 'Available', 1, 3),
('D-106', 4, 'Available', 3, 1),
('D-107', 4, 'Available', 2, 2),
('D-108', 4, 'Available', 1, 3),
('D-109', 4, 'Available', 2, 2),
('D-110', 4, 'Available', 3, 1),
('D-111', 4, 'Available', 2, 2),
('D-112', 4, 'Available', 1, 3),

-- Tầng 2
('D-201', 4, 'Available', 2, 2),
('D-202', 4, 'Available', 3, 1),
('D-203', 4, 'Available', 1, 3),
('D-204', 4, 'Available', 2, 2),
('D-205', 4, 'Available', 1, 3),
('D-206', 4, 'Available', 2, 2),
('D-207', 4, 'Available', 3, 1),
('D-208', 4, 'Available', 2, 2),
('D-209', 4, 'Available', 1, 3),
('D-210', 4, 'Available', 2, 2),
('D-211', 4, 'Available', 3, 1),
('D-212', 4, 'Available', 2, 2),

-- Tầng 3
('D-301', 4, 'Available', 2, 2),
('D-302', 4, 'Available', 1, 3),
('D-303', 4, 'Available', 2, 2),
('D-304', 4, 'Available', 3, 1),

-- Tầng 4
('D-401', 4, 'Available', 2, 2),
('D-402', 4, 'Available', 3, 1),
('D-403', 4, 'Available', 1, 3),
('D-404', 4, 'Available', 2, 2),

-- Tầng 5
('D-501', 4, 'Available', 3, 1),
('D-502', 4, 'Available', 2, 2),
('D-503', 4, 'Available', 1, 3),
('D-504', 4, 'Available', 2, 2),

-- Tầng 6
('D-601', 4, 'Available', 2, 2),
('D-602', 4, 'Available', 1, 3),
('D-603', 4, 'Available', 3, 1),
('D-604', 4, 'Available', 2, 2),

-- Tầng 7
('D-701', 4, 'Available', 2, 2),
('D-702', 4, 'Available', 1, 3),
('D-703', 4, 'Available', 3, 1),
('D-704', 4, 'Available', 2, 2),

-- Tầng 8
('D-801', 4, 'Available', 3, 1),
('D-802', 4, 'Available', 2, 2),

-- Tầng 9
('D-901', 4, 'Available', 1, 3),
('D-902', 4, 'Available', 2, 2),

-- Tầng 10
('D-1001', 4, 'Available', 2, 2),
('D-1002', 4, 'Available', 3, 1);

-- Khu E - Khu dịch vụ (Service)
INSERT INTO ROOMS (RoomNumber, RoomTypeID, Status, Single_Bed, Double_Bed)
VALUES
('E-101', 5, 'Available', 0, 0),
('E-102', 5, 'Available', 0, 0),
('E-103', 5, 'Available', 0, 0),
('E-104', 5, 'Available', 0, 0),
('E-105', 5, 'Available', 0, 0),
('E-106', 5, 'Available', 0, 0),
('E-107', 5, 'Available', 0, 0),
('E-108', 5, 'Available', 0, 0),
('E-109', 5, 'Available', 0, 0),
('E-110', 5, 'Available', 0, 0),
('E-111', 5, 'Available', 0, 0),
('E-112', 5, 'Available', 0, 0),
('E-113', 5, 'Available', 0, 0),
('E-114', 5, 'Available', 0, 0),
('E-115', 5, 'Available', 0, 0),
('E-116', 5, 'Available', 0, 0),
('E-117', 5, 'Available', 0, 0),
('E-118', 5, 'Available', 0, 0),
('E-119', 5, 'Available', 0, 0),
('E-120', 5, 'Available', 0, 0),
('E-121', 5, 'Available', 0, 0),
('E-122', 5, 'Available', 0, 0),
('E-123', 5, 'Available', 0, 0),
('E-124', 5, 'Available', 0, 0),
('E-125', 5, 'Available', 0, 0);

#INSERT DATA FOR STAFFS
INSERT INTO STAFFS (FullName, Role, Phone, Email, Password)
VALUES
(N'Nguyễn Văn Hùng', N'Quản lý resort', '0901000001', 'hung@leviosa.com', 'hung123'),
(N'Lê Thị Mai', N'Lễ tân', '0901000002', 'mai@leviosa.com', 'mai123'),
(N'Phạm Minh Tuấn', N'Lễ tân', '0901000003', 'tuan@leviosa.com', 'tuan123'),
(N'Trần Thị Hạnh', N'Nhân viên dọn phòng', '0901000004', 'hanh@leviosa.com', 'hanh123'),
(N'Lý Hoàng Phúc', N'Nhân viên hồ bơi', '0901000005', 'phuc@leviosa.com', 'phuc123'),
(N'Trịnh Ngọc Anh', N'Nhân viên spa', '0901000006', 'anh@leviosa.com', 'anh123'),
(N'Bùi Thị Thu', N'Quản lý nhà hàng', '0901000007', 'thu@leviosa.com', 'thu123'),
(N'Nguyễn Thảo My', N'Hướng dẫn viên', '0901000008', 'my@leviosa.com', 'my123'),
(N'Đỗ Hoàng Khang', N'Chăm sóc khách hàng', '0901000009', 'khang@leviosa.com', 'khang123'),
(N'Võ Quỳnh Như', N'Nhân viên phục vụ', '0901000010', 'nhu@leviosa.com', 'nhu123');

#INSERT DATA FOR SERVICES
INSERT INTO SERVICES (ServiceName, Description, Price)
VALUES
(N'Spa', N'Thư giãn tuyệt đối với liệu trình spa cao cấp.', 1000000.00),
(N'Tắm bùn & Suối nước nóng', N'Tận hưởng nguồn khoáng chất tự nhiên giúp phục hồi năng lượng.', 100000.00),
(N'Nhà hàng', N'Thưởng thức ẩm thực đa dạng từ Á đến Âu.', 350000.00),
(N'Khu vui chơi', N'Không gian giải trí cho cả gia đình.', 150000.00),
(N'Fitness Center (Gym & Yoga)', N'Rèn luyện sức khỏe cùng huấn luyện viên chuyên nghiệp.', 50000.00),
(N'Hồ bơi', N'Thả mình giữa làn nước trong xanh giữa thiên nhiên.', 50000.00),
(N'Bar', N'Không gian âm nhạc và cocktail độc đáo.', 100000.00),
(N'Đặt sân thể thao', N'Cầu lông, pickleball, bóng đá, bóng bàn, bóng rổ, bóng chuyền, golf.', 100000.00),
(N'Đặt xe đưa đón', N'Đưa đón tận nơi, đảm bảo thoải mái và an toàn.', 10000.00),
(N'Đặt sảnh tổ chức sự kiện', N'Sảnh rộng rãi, sang trọng và lịch sự tạo cảm giác trang trọng.', 5000000.00),
(N'Đặt phòng karaoke', N'Dàn âm thanh “khủng”, quầy cực sung cùng hội bạn.', 200000.00),
(N'Đặt rạp chiếu phim', N'Phòng chiếu riêng tư, màn hình cực nét cho trải nghiệm sống động.', 200000.00);

#CUSTOMERS
INSERT INTO CUSTOMERS (FullName, Gender, Phone, Email, IDNumber, Address, Password)
VALUES
(N'Nguyễn Ngọc Anh Khoa', N'Nam', '0905000002', 'khoa@example.com', '987654321', N'Thủ Đức, TP.HCM', 'khoa123'),
(N'Võ Ngọc Hoàng Lân', N'Nam', '0905000003', 'lan@example.com', '123987456', N'Quận 7, TP.HCM', 'lan123'),
(N'Nguyễn Minh Hiển', N'Nam', '0905000004', 'hien@example.com', '456789123', N'Bình Định', 'hien123'),
(N'Nguyễn Phúc Lộc', N'Nam', '0905000005', 'loc@example.com', '789456123', N'Gia Lai', 'loc123'),
(N'Nguyễn Phú Toàn', N'Nam', '0905000006', 'toan@example.com', '147258369', N'Cần Thơ', 'toan123'),
(N'Lê Quang Hậu', N'Nam', '0905000007', 'hau@example.com', '963852741', N'Đăk Lăk', 'hau123'),
(N'Nguyễn Thanh Hoàng', N'Nam', '0905000008', 'hoang@example.com', '951357456', N'Vũng Tàu', 'hoang123'),
(N'Phan Trọng Nghĩa', N'Nam', '0905000009', 'nghia@example.com', '852456123', N'Huế', 'nghia123'),
(N'Bùi Kim Ngân', N'Nữ', '0905000010', 'ngan@example.com', '654321987', N'Hội An', 'ngan123');

INSERT INTO BOOKINGS (CustomerID, StaffID, AdultAmount, ChildAmount, Status)
VALUES
(1, 2, 2, 0, N'Đã thanh toán'),
(2, 3, 2, 1, N'Đã thanh toán'),
(3, 2, 1, 1, N'Đang đặt'),
(4, 3, 2, 0, N'Đang đặt'),
(5, 2, 3, 1, N'Đã thanh toán'),
(6, 3, 2, 0, N'Đã thanh toán'),
(7, 2, 2, 1, N'Đang đặt'),
(8, 3, 1, 0, N'Đang đặt'),
(9, 2, 2, 1, N'Đã thanh toán');
