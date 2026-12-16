-- PL/SQL block to explain use of ZERO_DIVIDE exception

DECLARE
  v_num1 NUMBER := 100;
  v_num2 NUMBER := 0;
  v_result NUMBER;
BEGIN
  DBMS_OUTPUT.PUT_LINE('Number 1: ' || v_num1);
  DBMS_OUTPUT.PUT_LINE('Number 2: ' || v_num2);

  -- This will raise ZERO_DIVIDE exception because divisor is 0
  v_result := v_num1 / v_num2;

  DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);

EXCEPTION
  WHEN ZERO_DIVIDE THEN
    DBMS_OUTPUT.PUT_LINE('Error: Division by zero is not allowed!');
    DBMS_OUTPUT.PUT_LINE('Please enter a divisor other than zero.');
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Some other error occurred: ' || SQLERRM);
END;
/
