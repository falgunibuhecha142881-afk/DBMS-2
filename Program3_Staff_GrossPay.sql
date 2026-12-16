-- Create STAFF table
CREATE TABLE STAFF (
  SID NUMBER PRIMARY KEY,
  SName VARCHAR2(50),
  Dno NUMBER,
  Dname VARCHAR2(50),
  Gender VARCHAR2(10),
  Age NUMBER,
  BasicPay NUMBER
);

-- Insert sample data
INSERT INTO STAFF VALUES (101, 'Rahul', 1, 'IT', 'Male', 30, 30000);
COMMIT;

-- PL/SQL block to calculate Gross Pay
DECLARE
  v_sid STAFF.SID%TYPE := 101;
  v_basic STAFF.BasicPay%TYPE;
  v_hra NUMBER;
  v_da NUMBER;
  v_medical NUMBER := 500;
  v_pf NUMBER;
  v_gross NUMBER;
  v_name STAFF.SName%TYPE;
BEGIN
  SELECT SName, BasicPay INTO v_name, v_basic
  FROM STAFF WHERE SID = v_sid;

  v_hra := v_basic * 0.15;
  v_da := v_basic * 0.50;
  v_pf := v_basic * 0.10;

  v_gross := v_basic + (v_da + v_hra + v_medical) - v_pf;

  DBMS_OUTPUT.PUT_LINE('Staff Name: ' || v_name);
  DBMS_OUTPUT.PUT_LINE('Basic Pay: ' || v_basic);
  DBMS_OUTPUT.PUT_LINE('HRA: ' || v_hra);
  DBMS_OUTPUT.PUT_LINE('DA: ' || v_da);
  DBMS_OUTPUT.PUT_LINE('Medical: ' || v_medical);
  DBMS_OUTPUT.PUT_LINE('PF: ' || v_pf);
  DBMS_OUTPUT.PUT_LINE('Gross Pay: ' || v_gross);
END;
/
