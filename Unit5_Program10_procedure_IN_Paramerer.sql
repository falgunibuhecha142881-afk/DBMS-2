-- Procedure using IN parameter to increase Basic Pay

CREATE OR REPLACE PROCEDURE Increase_Pay(
  p_dno IN NUMBER,
  p_percent IN NUMBER
)
IS
BEGIN
  UPDATE STAFF
  SET BasicPay = BasicPay + (BasicPay * p_percent / 100)
  WHERE Dno = p_dno;

  IF SQL%FOUND THEN
    DBMS_OUTPUT.PUT_LINE(SQL%ROWCOUNT || ' staff members updated in Department ' || p_dno);
    DBMS_OUTPUT.PUT_LINE('Basic Pay increased by ' || p_percent || '%');
  ELSE
    DBMS_OUTPUT.PUT_LINE('No staff found in Department ' || p_dno);
  END IF;

  COMMIT;
END;
/

-- To call the procedure
-- Example: Increase Basic Pay by 10% for Department 10
BEGIN
  Increase_Pay(10, 10);
END;
/
