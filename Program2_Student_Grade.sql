-- First create table STUDENT_MARKS
CREATE TABLE STUDENT_MARKS (
  Stud_ID NUMBER PRIMARY KEY,
  Stud_Name VARCHAR2(50),
  M1 NUMBER,
  M2 NUMBER,
  M3 NUMBER,
  M4 NUMBER,
  M5 NUMBER,
  Total NUMBER,
  Percentage NUMBER,
  Grade VARCHAR2(10)
);

-- Insert sample data
INSERT INTO STUDENT_MARKS (Stud_ID, Stud_Name, M1, M2, M3, M4, M5) VALUES (1, 'Falguni', 85, 90, 78, 88, 92);
COMMIT;

-- PL/SQL block to calculate Total, Percentage and Grade
DECLARE
  v_id STUDENT_MARKS.Stud_ID%TYPE := 1;
  v_total NUMBER;
  v_per NUMBER;
  v_grade VARCHAR2(10);
  v_m1 NUMBER;
  v_m2 NUMBER;
  v_m3 NUMBER;
  v_m4 NUMBER;
  v_m5 NUMBER;
BEGIN
  SELECT M1, M2, M3, M4, M5 INTO v_m1, v_m2, v_m3, v_m4, v_m5
  FROM STUDENT_MARKS WHERE Stud_ID = v_id;

  v_total := v_m1 + v_m2 + v_m3 + v_m4 + v_m5;
  v_per := v_total / 5;

  IF v_per >= 90 THEN
    v_grade := 'A+';
  ELSIF v_per >= 75 THEN
    v_grade := 'A';
  ELSIF v_per >= 60 THEN
    v_grade := 'B';
  ELSIF v_per >= 40 THEN
    v_grade := 'C';
  ELSE
    v_grade := 'Fail';
  END IF;

  UPDATE STUDENT_MARKS SET Total = v_total, Percentage = v_per, Grade = v_grade WHERE Stud_ID = v_id;
  
  DBMS_OUTPUT.PUT_LINE('Stud_ID: ' || v_id);
  DBMS_OUTPUT.PUT_LINE('Total: ' || v_total);
  DBMS_OUTPUT.PUT_LINE('Percentage: ' || v_per);
  DBMS_OUTPUT.PUT_LINE('Grade: ' || v_grade);
  COMMIT;
END;
/
