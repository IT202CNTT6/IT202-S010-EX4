CREATE DATABASE ex04_ss10;
USE ex04_ss10;


CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);


INSERT INTO Pharmacy_Inventory 
(Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES
('Paracetamol 500mg', 'B001', '2025-12-31', 100),
('Amoxicillin 250mg', 'B002', '2024-10-15', 50),
('Vitamin C 1000mg', 'B003', '2026-05-20', 200),
('Paracetamol Extra', 'B004', '2025-08-10', 80),
('Ibuprofen 400mg', 'B005', '2024-06-18', 60),
('Aspirin 81mg', 'B006', '2025-01-01', 120),
('Paracetamol Cold', 'B007', '2025-11-11', 90);


CREATE INDEX idx_drug_name
ON Pharmacy_Inventory(Drug_Name);

CREATE INDEX idx_expiry_date
ON Pharmacy_Inventory(Expiry_Date);


CREATE INDEX idx_drug_expiry
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);


EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol 500mg'
AND Expiry_Date = '2025-12-31';