-- PL/SQL block using Implicit Cursor SQL%ROWCOUNT
-- To raise BasicPay by 10% for staff in Department 10

DECLARE
  v_rows NUMBER;
BEGIN
  UPDATE STAFF
  SET BasicPay = BasicPay + (BasicPay * 0.10)
  WHERE Dno = 10;

  v_rows := SQL%ROWCOUNT;

  IF SQL%FOUND THEN
    DBMS_OUTPUT.PUT_LINE(v_rows || ' staff members updated.');
    DBMS_OUTPUT.PUT_LINE('Basic Pay increased by 10% for Department 10.');
  ELSE
    DBMS_OUTPUT.PUT_LINE('No staff members found in Department 10.');
  END IF;

  COMMIT;
END;
/
