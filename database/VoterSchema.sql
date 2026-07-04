-- ===========================================================
-- Aadhaar-Based Secure Voting System
-- Oracle Database Schema
-- ===========================================================


-- Run this script after connecting to your Oracle database.
-- It creates the required table and inserts sample (fictional) voter data.


-- Create Voters Table

CREATE TABLE voters (
    aadhaar_no VARCHAR2(12) PRIMARY KEY,
    name        VARCHAR2(50) NOT NULL,
    has_voted   CHAR(1) DEFAULT 'N' CHECK (has_voted IN ('Y','N'))
);

-- ===========================================================
-- Sample Voter Data (Fictional)
-- ===========================================================

INSERT INTO voters VALUES ('123456789001', 'Anil Kumar', 'N');
INSERT INTO voters VALUES ('123456789002', 'Reena Sharma', 'N');
INSERT INTO voters VALUES ('123456789003', 'Rahul Verma', 'N');
INSERT INTO voters VALUES ('123456789004', 'Sneha Reddy', 'N');
INSERT INTO voters VALUES ('123456789005', 'Arjun Patel', 'N');
INSERT INTO voters VALUES ('123456789006', 'Priya Nair', 'N');
INSERT INTO voters VALUES ('123456789007', 'Karan Singh', 'N');
INSERT INTO voters VALUES ('123456789008', 'Meera Joshi', 'N');
INSERT INTO voters VALUES ('123456789009', 'Vikram Rao', 'N');
INSERT INTO voters VALUES ('123456789010', 'Neha Gupta', 'N');
INSERT INTO voters VALUES ('123456789011', 'Rohan Das', 'N');
INSERT INTO voters VALUES ('123456789012', 'Divya Iyer', 'N');
INSERT INTO voters VALUES ('123456789013', 'Sanjay Mishra', 'N');
INSERT INTO voters VALUES ('123456789014', 'Pooja Mehta', 'N');
INSERT INTO voters VALUES ('123456789015', 'Amit Choudhary', 'N');
INSERT INTO voters VALUES ('123456789016', 'Kavya Srinivas', 'N');
INSERT INTO voters VALUES ('123456789017', 'Nikhil Jain', 'N');
INSERT INTO voters VALUES ('123456789018', 'Ananya Roy', 'N');
INSERT INTO voters VALUES ('123456789019', 'Harish Babu', 'N');
INSERT INTO voters VALUES ('123456789020', 'Lakshmi Devi', 'N');
INSERT INTO voters VALUES ('123456789021', 'Manoj Kumar', 'N');
INSERT INTO voters VALUES ('123456789022', 'Deepika Sharma', 'N');
INSERT INTO voters VALUES ('123456789023', 'Suraj Kulkarni', 'N');
INSERT INTO voters VALUES ('123456789024', 'Aishwarya Menon', 'N');
INSERT INTO voters VALUES ('123456789025', 'Ritesh Yadav', 'N');
INSERT INTO voters VALUES ('123456789026', 'Bhavana Rao', 'N');
INSERT INTO voters VALUES ('123456789027', 'Naveen Krishna', 'N');
INSERT INTO voters VALUES ('123456789028', 'Swathi Ramesh', 'N');
INSERT INTO voters VALUES ('123456789029', 'Siddharth Reddy', 'N');
INSERT INTO voters VALUES ('123456789030', 'Keerthi Varma', 'N');

COMMIT;

-- ===========================================================
-- Verify Data
-- ===========================================================

SELECT * FROM voters;