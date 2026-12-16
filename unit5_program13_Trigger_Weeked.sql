-- Trigger to restrict users from accessing STAFF table on weekends

CREATE OR REPLACE TRIGGER Restrict_Weekend
BEFORE INSERT OR UPDATE OR DELETE ON STAFF
BEGIN
  -- TO_CHAR(SYSDATE, 'DY') gives day like SAT, SUN
  IF TO_CHAR(SYSDATE, 'DY') IN ('SAT', 'SUN') THEN
    RAISE_APPLICATION_ERROR(-20001, 'Access Denied! STAFF table cannot be accessed on weekends.');
  END IF;
END;
/

-- To test the trigger (Run on Saturday/Sunday)
-- INSERT INTO STAFF VALUES (105, 'Test', 1, 'IT', 'Male', 28, 25000);
-- This will give Error: Access Denied! on weekends
