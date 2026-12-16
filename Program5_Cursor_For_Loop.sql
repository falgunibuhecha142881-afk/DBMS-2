-- PL/SQL block using Cursor FOR Loop
-- To display name and basic pay of top 3 highest paid staff members

BEGIN
  DBMS_OUTPUT.PUT_LINE('Top 3 Highest Paid Staff Members:');
  DBMS_OUTPUT.PUT_LINE('--------------------------------');

  FOR rec IN (
    SELECT SName, BasicPay
    FROM STAFF
    ORDER BY BasicPay DESC
    FETCH FIRST 3 ROWS ONLY
  ) LOOP
    DBMS_OUTPUT.PUT_LINE('Name: ' || rec.SName || ' | Basic Pay: ' || rec.BasicPay);
  END LOOP;
END;
/
