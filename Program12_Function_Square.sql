-- Function to return square of given number

CREATE OR REPLACE FUNCTION Square_Num(
  p_num IN NUMBER
)
RETURN NUMBER
IS
  v_square NUMBER;
BEGIN
  v_square := p_num * p_num;
  RETURN v_square;
END;
/

-- 1. Execute function using a separate PL/SQL block
DECLARE
  v_result NUMBER;
BEGIN
  v_result := Square_Num(5);
  DBMS_OUTPUT.PUT_LINE('Square of 5 is: ' || v_result);

  v_result := Square_Num(12);
  DBMS_OUTPUT.PUT_LINE('Square of 12 is: ' || v_result);
END;
/

-- 2. Execute function on the Command Line / SQL Prompt
-- SELECT Square_Num(7) FROM DUAL;
-- SELECT Square_Num(9) FROM DUAL;
