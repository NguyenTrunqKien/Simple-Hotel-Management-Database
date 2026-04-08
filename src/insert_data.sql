USE QLKS

-- 1. Nạp bảng PHONG
BULK INSERT PHONG
FROM 'C:\Users\ngtru\Downloads\PHONG.csv'  -- thay thế đường dẫn thật vào đây
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '0x0a', 
    CODEPAGE = '65001',     
    TABLOCK                 
);
GO

-- 2. Nạp bảng KHACHHANG
BULK INSERT KHACHHANG
FROM 'C:\path\to\your\KHACHHANG.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '0x0a', 
    CODEPAGE = '65001',     
    TABLOCK   
);

-- 3. Nạp bảng DICHVU
BULK INSERT DICHVU
FROM 'C:\path\to\your\DICHVU.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '0x0a', 
    CODEPAGE = '65001',     
    TABLOCK   
);

-- 4. Nạp bảng DATPHONG (Bảng 100k dòng)
BULK INSERT DATPHONG
FROM 'C:\path\to\your\DATPHONG.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '0x0a', 
    CODEPAGE = '65001',     
    TABLOCK   
);

-- 5. Nạp bảng SUDUNG_DICHVU
BULK INSERT SUDUNG_DICHVU
FROM 'C:\path\to\your\SUDUNG_DICHVU.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '0x0a', 
    CODEPAGE = '65001',     
    TABLOCK   
);

-- 6. Nạp bảng HOADON
BULK INSERT HOADON
FROM 'C:\path\to\your\HOADON.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,           
    FIELDTERMINATOR = ',',  
    ROWTERMINATOR = '0x0a', 
    CODEPAGE = '65001',     
    TABLOCK   
);