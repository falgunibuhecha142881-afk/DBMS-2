-- PL/SQL block using Parameterized Cursor and Cursor FOR Loop
-- To display department-wise basic pay and department-wise total gross pay

DECLARE
  -- Parameterized Cursor: takes Dept No as parameter
  CURSOR c_staff(p_dno NUMBER) IS
    SELECT SName, BasicPay,
           (BasicPay + (BasicPay*0.50) + (BasicPay*0.15) + 500 - (BasicPay*0.10)) AS GrossPay
    FROM STAFF
    WHERE Dno = p_dno;

  v_total_gross NUMBER;
BEGIN
  -- Loop for each Department
  FOR d IN (SELECT DISTINCT Dno, Dname FROM STAFF ORDER BY Dno) LOOP

    DBMS_OUTPUT.PUT_LINE('Department: ' || d.Dno || ' - ' || d.Dname);
    DBMS_OUTPUT.PUT_LINE('--------------------------------');

    v_total_gross := 0;

    -- Parameterized Cursor FOR Loop
    FOR rec IN c_staff(d.Dno) LOOP
      DBMS_OUTPUT.PUT_LINE('Name: ' || rec.SName || ' | Basic Pay: ' || rec.BasicPay || ' | Gross Pay: ' || rec.GrossPay);
      v_total_gross := v_total_gross + rec.GrossPay;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('Total Gross Pay for Dept ' || d.Dno || ' : ' || v_total_gross);
    DBMS_OUTPUT.PUT_LINE(' ');
  END LOOP;
END;
/
