CREATE TABLE savings_accounts (
    account_id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    balance NUMBER
);

CREATE TABLE employees (
    employee_id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    department VARCHAR2(50),
    salary NUMBER
);

CREATE TABLE accounts (
    account_id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    balance NUMBER
);

INSERT INTO savings_accounts VALUES (1,'Ramesh',50000);
INSERT INTO savings_accounts VALUES (2,'Suresh',30000);
INSERT INTO savings_accounts VALUES (3,'Anita',75000);

INSERT INTO employees VALUES (1,'Rahul','IT',40000);
INSERT INTO employees VALUES (2,'Neha','IT',45000);
INSERT INTO employees VALUES (3,'Amit','HR',38000);

INSERT INTO accounts VALUES (101,'Ramesh',20000);
INSERT INTO accounts VALUES (102,'Suresh',5000);

COMMIT;


CREATE OR REPLACE PROCEDURE ProcessMonthlyInterest
IS
BEGIN
    UPDATE savings_accounts
    SET balance = balance + (balance * 0.01);

    COMMIT;
END;
/


CREATE OR REPLACE PROCEDURE UpdateEmployeeBonus(
    p_dept IN VARCHAR2,
    p_bonus_pct IN NUMBER
)
IS
BEGIN
    UPDATE employees
    SET salary = salary + (salary * p_bonus_pct / 100)
    WHERE department = p_dept;

    COMMIT;
END;
/


CREATE OR REPLACE PROCEDURE TransferFunds(
    p_from_acc IN NUMBER,
    p_to_acc IN NUMBER,
    p_amount IN NUMBER
)
IS
    v_bal NUMBER;
BEGIN
    SELECT balance INTO v_bal FROM accounts WHERE account_id = p_from_acc;

    IF v_bal >= p_amount THEN
        UPDATE accounts
        SET balance = balance - p_amount
        WHERE account_id = p_from_acc;

        UPDATE accounts
        SET balance = balance + p_amount
        WHERE account_id = p_to_acc;

        COMMIT;
        DBMS_OUTPUT.PUT_LINE('transfer successful');
    ELSE
        DBMS_OUTPUT.PUT_LINE('insufficient balance');
    END IF;
END;
/


SET SERVEROUTPUT ON;

EXEC ProcessMonthlyInterest;
EXEC UpdateEmployeeBonus('IT', 10);
EXEC TransferFunds(101, 102, 5000);

SELECT * FROM savings_accounts;
SELECT * FROM employees;
SELECT * FROM accounts;