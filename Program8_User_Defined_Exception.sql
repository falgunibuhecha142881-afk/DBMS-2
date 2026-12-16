-- Create STAFF_BACKUP table (same structure as STAFF)
CREATE TABLE STAFF_BACKUP (
  SID NUMBER,
  SName VARCHAR2(50),
  Dno NUMBER,
  Dname VARCHAR2(50),
  Gender VARCHAR2(10),
  Age NUMBER,
  BasicPay NUMBER
);

-- PL/SQL block using Cursor and User Defined Exception
DECLARE
  v_dno NUMBER := 10;
  v_count NUMBER := 0;

  -- User Defined Exception
  DEPT_NOT_AVAILABLE EXCEPTION;

  CURSOR c_staff IS
    SELECT SID, SName, Dno, Dname, Gender, Age, BasicPay
    FROM STAFF
    WHERE Dno = v_dno;

BEGIN
  FOR rec IN c_staff LOOP
    INSERT INTO STAFF_BACKUP VALUES (rec.SID, rec.SName, rec.Dno, rec.Dname, rec.Gender, rec.Age, rec.BasicPay);
    v_count := v_count + 1;
  END LOOP;

  -- If no records found, raise user-defined exception
  IF v_count = 0 THEN
    RAISE DEPT_NOT_AVAILABLE;
  ELSE
    DBMS_OUTPUT.PUT_LINE(v_count || ' records inserted into STAFF_BACKUP for Department ' || v_dno);
  END IF;

  COMMIT;

EXCEPTION
  WHEN DEPT_NOT_AVAILABLE THEN
    DBMS_OUTPUT.PUT_LINE('Error: Department ' || v_dno || ' NOT AVAILABLE. No records found.');
  WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/
