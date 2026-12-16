-- Procedure using IN and OUT parameters to search staff

CREATE OR REPLACE PROCEDURE SEARCH_STAFF(
  p_sid IN NUMBER,
  p_name OUT VARCHAR2,
  p_found OUT VARCHAR2
)
IS
BEGIN
  SELECT SName INTO p_name
  FROM STAFF
  WHERE SID = p_sid;

  p_found := 'YES';

EXCEPTION
  WHEN NO_DATA_FOUND THEN
    p_name := 'NOT FOUND';
    p_found := 'NO';
END;
/

-- PL/SQL block to call the procedure SEARCH_STAFF
DECLARE
  v_sid NUMBER := 101;
  v_name VARCHAR2(50);
  v_found VARCHAR2(10);
BEGIN
  SEARCH_STAFF(v_sid, v_name, v_found);

  IF v_found = 'YES' THEN
    DBMS_OUTPUT.PUT_LINE('Staff Found!');
    DBMS_OUTPUT.PUT_LINE('Staff ID: ' || v_sid);
    DBMS_OUTPUT.PUT_LINE('Staff Name: ' || v_name);
  ELSE
    DBMS_OUTPUT.PUT_LINE('Error: Staff ID ' || v_sid || ' is NOT present in STAFF table.');
  END IF;
END;
/
