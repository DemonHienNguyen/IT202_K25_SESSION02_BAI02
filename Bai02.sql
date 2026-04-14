USE `excalibur`;
SET SQL_SAFE_UPDATES = 0;
DROP TABLE CUSTOMES;
CREATE TABLE CUSTOMES (
CustomerID INT PRIMARY KEY,
FullName VARCHAR(100),
Email NVARCHAR(100),
Age INT
);
-- Phần Email không có rằng buộc là NOT NULL nên khi tìm khách hàng thì dữ liệu bị crash
-- Phần Age Không có check nên có những người có tuổi là âm dẫn dến sự sai lệch

-- Thực thi
ALTER TABLE `CUSTOMES`
MODIFY Email NVARCHAR(100) NOT NULL,
MODIFY Age INT,
ADD CONSTRAINT chk_Age CHECK (Age > 0); 
-- CONSTRAINT LÀ THÊM RẰNG BUỘC VÀO VỚI chk_Age là rằng buộc
