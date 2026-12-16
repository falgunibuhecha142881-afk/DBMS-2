-- Program to explain use of exception trapping functions SQLCODE and SQLERRM

DECLARE
  v_num1 NUMBER := 100;
  v_num2 NUMBER := 0;
  v_result NUMBER;
  v_emp_name VARCHAR2(50);
BEGIN
  -- Example 1: ZERO_DIVIDE error
  DBMS_OUTPUT.PUT_LINE('Example 1: Division by Zero');
  v_result := v_num1 / v_num2;
  DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);

EXCEPTION
  WHEN ZERO_DIVIDE THEN
    DBMS_OUTPUT.PUT_LINE('Error Code (SQLCODE): ' || SQLCODE);
    DBMS_OUTPUT.PUT_LINE('Error Message (SQLERRM): ' || SQLERRM);
    DBMS_OUTPUT.PUT_LINE('--------------------------------');

  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Error Code (SQLCODE): ' || SQLCODE);
    DBMS_OUTPUT.PUT_LINE('Error Message (SQLERRM): ' || SQLERRM);
END;
/

-- Example 2: NO_DATA_FOUND error
DECLARE
  v_name STAFF.SName%TYPE;
BEGIN
  DBMS_OUTPUT.PUT_LINE('Example 2: No Data Found');
  SELECT SName INTO v_name FROM STAFF WHERE SID = 9999;
  DBMS_OUTPUT.PUT_LINE('Name: ' || v_name);
EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Error Code (SQLCODE): ' || SQLCODE);
    DBMS_OUTPUT.PUT_LINE('Error Message (SQLERRM): ' || SQLERRM);
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Error Code (SQLCODE): ' || SQLCODE);
    DBMS_OUTPUT.PUT_LINE('Error Message (SQLERRM): ' || SQLERRM);
END;
/
