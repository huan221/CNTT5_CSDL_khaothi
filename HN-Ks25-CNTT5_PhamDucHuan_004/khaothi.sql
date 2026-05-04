CREATE DATABASE khaothi;
USE khaothi;

CREATE TABLE Majors (
    major_id VARCHAR(5) PRIMARY KEY NOT NULL,
    major_name VARCHAR(150) NOT NULL UNIQUE,
    department VARCHAR(100) NOT NULL,
    duration_years INT NOT NULL,
    tuition_fee DECIMAL(15,2) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Active',
    
    CONSTRAINT chk_tuition_fee CHECK (tuition_fee > 0)
);

CREATE TABLE Candidates (
    candidate_id VARCHAR(5) PRIMARY KEY NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL,
    hometown VARCHAR(100) NOT NULL,
    birth_year INT
);

CREATE TABLE Applications (
    app_id INT AUTO_INCREMENT PRIMARY KEY,
    candidate_id VARCHAR(5) NOT NULL,
    major_id VARCHAR(5) NOT NULL,
    apply_date DATE NOT NULL,
    priority_score DECIMAL(4,2),
    CONSTRAINT fk_app_candidate 
        FOREIGN KEY (candidate_id) REFERENCES Candidates(candidate_id),

    CONSTRAINT fk_app_major 
        FOREIGN KEY (major_id) REFERENCES Majors(major_id)
);

CREATE TABLE Admissions (
    admission_id INT AUTO_INCREMENT PRIMARY KEY,
    app_id INT NOT NULL,
    total_score DECIMAL(4,2) NOT NULL,
    result VARCHAR(50) NOT NULL,

    CONSTRAINT fk_admission_app 
        FOREIGN KEY (app_id) REFERENCES Applications(app_id)
);
INSERT INTO Majors (major_id, major_name, department, duration_years, tuition_fee, status)
VALUES
('M01', 'Công nghệ thông tin', 'CNTT', 4, 30000000.00, 'Active'),
('M02', 'Quản trị kinh doanh', 'Kinh tế', 4, 25000000.00, 'Active'),
('M03', 'Ngôn ngữ Anh', 'Ngoại ngữ', 4, 22000000.00, 'Full'),
('M04', 'Kỹ thuật ô tô', 'Cơ khí', 5, 28000000.00, 'Active'),
('M05', 'Trí tuệ nhân tạo', 'CNTT', 4, 45000000.00, 'Active');

INSERT INTO Candidates (candidate_id, full_name, email, phone, hometown, birth_year)
VALUES
('C01', 'Nguyễn Phan Anh', 'anh.np@gmail.com', '0912345678', 'Hà Nội', 2006),
('C02', 'Trần Thị Mai', 'mai.tt@gmail.com', '0987654321', 'Đà Nẵng', 2006),
('C03', 'Nguyễn Minh Khôi', 'khoi.nm@gmail.com', '0944556677', 'Hải Phòng', 2005),
('C04', 'Lê Bảo Châu', 'chau.lb@gmail.com', '0966112233', 'TP HCM', 2006),
('C05', 'Ngô Quang Đăng', 'dang.nq@gmail.com', '0977889900', 'Cần Thơ', 2006);

INSERT INTO Applications (app_id, candidate_id, major_id, apply_date, priority_score)
VALUES
(1, 'C01', 'M01', '2025-11-10', 0.50),
(2, 'C03', 'M05', '2025-11-12', 0.00),
(3, 'C05', 'M01', '2025-11-15', 1.00),
(4, 'C02', 'M02', '2025-12-01', 0.00),
(5, 'C01', 'M05', '2025-12-05', 0.50),
(6, 'C04', 'M03', '2025-12-10', 0.00);

INSERT INTO Admissions (admission_id, app_id, total_score, result)
VALUES
(1, 1, 27.50, 'Admitted'),
(2, 2, 24.00, 'Pending'),
(3, 3, 29.00, 'Admitted');

SELECT *
FROM Majors
WHERE tuition_fee BETWEEN 20000000 AND 30000000;

SELECT full_name, email
FROM Candidates
WHERE full_name LIKE 'Nguyễn%';

SELECT major_name, department
FROM Majors
ORDER BY tuition_fee DESC;

SELECT *
FROM Candidates
ORDER BY birth_year ASC
LIMIT 3;

SELECT *
FROM Applications
WHERE MONTH(apply_date) = 11 AND YEAR(apply_date) = 2025;

SELECT *
FROM Majors
WHERE major_name LIKE 'Công nghệ%' 
   OR major_name LIKE '%Anh';

SELECT *
FROM Applications
WHERE priority_score BETWEEN 0.25 AND 0.75;

SELECT *
FROM Candidates
ORDER BY hometown ASC;

SELECT a.app_id, c.full_name, m.major_name, a.apply_date
FROM Applications a
JOIN Candidates c ON a.candidate_id = c.candidate_id
JOIN Majors m ON a.major_id = m.major_id
WHERE c.hometown = 'Hà Nội';

SELECT department, COUNT(*) AS total_majors
FROM Majors
GROUP BY department;

SELECT m.major_name, COUNT(a.app_id) AS total_applications
FROM Majors m
LEFT JOIN Applications a ON m.major_id = a.major_id
GROUP BY m.major_id, m.major_name;

SELECT m.*
FROM Majors m
LEFT JOIN Applications a ON m.major_id = a.major_id
WHERE a.app_id IS NULL;

SELECT m.major_name, SUM(m.tuition_fee) AS total_tuition
FROM Admissions ad
JOIN Applications a ON ad.app_id = a.app_id
JOIN Majors m ON a.major_id = m.major_id
WHERE ad.result = 'Admitted'
GROUP BY m.major_id, m.major_name;

SELECT c.full_name
FROM Candidates c
JOIN Applications a ON c.candidate_id = a.candidate_id
GROUP BY c.candidate_id, c.full_name
HAVING COUNT(DISTINCT a.major_id) >= 2;

SELECT *
FROM Majors
WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM Majors);

SELECT c.*
FROM Candidates c
JOIN Applications a ON c.candidate_id = a.candidate_id
JOIN Majors m ON a.major_id = m.major_id
JOIN Admissions ad ON a.app_id = ad.app_id
WHERE c.birth_year = 2006
  AND m.department = 'CNTT'
  AND ad.result = 'Admitted';