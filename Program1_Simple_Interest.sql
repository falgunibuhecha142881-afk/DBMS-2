DECLARE
  loan_amount NUMBER := 10000;
  annual_rate NUMBER := 5;
  years NUMBER := 2;
  simple_interest NUMBER;
BEGIN
  simple_interest := (loan_amount * annual_rate * years) / 100;
  DBMS_OUTPUT.PUT_LINE('Simple Interest = ' || simple_interest);
END;
/
