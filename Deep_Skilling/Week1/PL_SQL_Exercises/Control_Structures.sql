CREATE TABLE customers (
    customer_id NUMBER PRIMARY KEY,
    name VARCHAR2(50),
    age NUMBER,
    balance NUMBER,
    isvip VARCHAR2(10) DEFAULT 'FALSE'
);

CREATE TABLE loans (
    loan_id NUMBER PRIMARY KEY,
    customer_id NUMBER,
    interest_rate NUMBER,
    due_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO customers VALUES (1,'Ramesh',65,15000,'FALSE');
INSERT INTO customers VALUES (2,'Suresh',45,5000,'FALSE');
INSERT INTO customers VALUES (3,'Anita',70,20000,'FALSE');
INSERT INTO customers VALUES (4,'Priya',30,12000,'FALSE');
INSERT INTO customers VALUES (5,'Mohan',62,8000,'FALSE');

INSERT INTO loans VALUES (101,1,8.5,SYSDATE+10);
INSERT INTO loans VALUES (102,2,7.0,SYSDATE+45);
INSERT INTO loans VALUES (103,3,9.0,SYSDATE+20);
INSERT INTO loans VALUES (104,4,6.5,SYSDATE+5);
INSERT INTO loans VALUES (105,5,8.0,SYSDATE+25);

COMMIT;

DECLARE
    v_id customers.customer_id%TYPE;
    v_age customers.age%TYPE;
    v_bal customers.balance%TYPE;
    v_loan_id loans.loan_id%TYPE;
    v_due loans.due_date%TYPE;

    CURSOR cust_cur IS SELECT customer_id, age, balance FROM customers;
    CURSOR loan_cur IS SELECT loan_id, customer_id, due_date FROM loans WHERE due_date BETWEEN SYSDATE AND SYSDATE+30;

BEGIN

    FOR c IN cust_cur
    LOOP
        IF c.age > 60 THEN
            UPDATE loans
            SET interest_rate = interest_rate - (interest_rate * 0.01)
            WHERE customer_id = c.customer_id;
        END IF;
    END LOOP;

    FOR c IN cust_cur
    LOOP
        IF c.balance > 10000 THEN
            UPDATE customers
            SET isvip = 'TRUE'
            WHERE customer_id = c.customer_id;
        END IF;
    END LOOP;

    FOR l IN loan_cur
    LOOP
        DBMS_OUTPUT.PUT_LINE('Reminder: Customer ID '||l.customer_id||' has loan '||l.loan_id||' due on '||l.due_date);
    END LOOP;

    COMMIT;

END;
/
