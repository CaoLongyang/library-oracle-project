CREATE TABLE branch (
    branch_id   NUMBER PRIMARY KEY,
    branch_name VARCHAR2(100) NOT NULL,
    branch_type VARCHAR2(10) NOT NULL,
    CONSTRAINT branch_type_ck CHECK (branch_type IN ('Main', 'Special'))
);
