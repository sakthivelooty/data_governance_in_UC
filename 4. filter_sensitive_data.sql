-- Databricks notebook source
-- Create a sample table with customer information
USE CATALOG `uc-test`;
USE SCHEMA credit_card;

CREATE TABLE customer (
  id INT,
  name STRING,
  email STRING,
  phone STRING,
  ssn STRING,
  country STRING
);

-- Insert some sample data into the table
INSERT INTO customer VALUES
(1, 'Alice', 'alice@example.com', '+1-111-1111', '111--111-1111','USA'),
(2, 'Bob', 'bob@example.com', '+1-222-2222', '222-222-2222','USA'),
(3, 'Charlie', 'charlie@example.com', '+1-333-3333', '333-333-3333','USA'),
(4, 'David', 'david@example.com', '+44-444-4444','444-444-4444', 'UK'),
(5, 'Eve', 'eve@example.com', '+44-555-5555', '+555-555-5555','UK');


-- COMMAND ----------

select * from `uc-test`.credit_card.customer;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC row filters

-- COMMAND ----------

-- MAGIC %md
-- MAGIC Row filters are functions that can be applied to tables to filter the rows based on some conditions. They can be useful for restricting access to certain data or optimizing queries.

-- COMMAND ----------

-- CREATE FUNCTION <function_name> (<parameter_name> <parameter_type>, ...)
-- RETURN {filter clause whose output must be a boolean};

-- COMMAND ----------

USE CATALOG `uc-test`;
USE SCHEMA credit_card;

-- COMMAND ----------

CREATE FUNCTION country_filter_2(country STRING)
RETURN IF(IS_ACCOUNT_GROUP_MEMBER('admin'), true, country='USA');

-- COMMAND ----------

ALTER TABLE customer SET ROW FILTER country_filter_2 ON (country);

-- COMMAND ----------



-- COMMAND ----------

-- MAGIC %md
-- MAGIC modify the filter

-- COMMAND ----------

CREATE
OR REPLACE FUNCTION country_filter(country STRING) RETURN IF(
  IS_ACCOUNT_GROUP_MEMBER('admin'),
  true,
  IF(
    IS_ACCOUNT_GROUP_MEMBER('usteam')
    AND country = 'USA',
    true,
    IF(
      IS_ACCOUNT_GROUP_MEMBER('ukteam')
      AND country = 'UK',
      true,
      false
    )
  )
);

-- COMMAND ----------

ALTER TABLE customer DROP ROW FILTER;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC Drop filter

-- COMMAND ----------

DROP FUNCTION country_filter_2;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC column masks

-- COMMAND ----------

-- Create a UDF that masks the email column by replacing the domain part with '***'
CREATE FUNCTION mask_email (email STRING) RETURN CASE
  WHEN is_account_group_member('hr_dept') THEN email
  ELSE CONCAT(SPLIT(email, '@')[0], '@***')
END;

-- COMMAND ----------

ALTER TABLE customer ALTER COLUMN email SET MASK mask_email;

-- COMMAND ----------

select * from customer

-- COMMAND ----------

ALTER TABLE customer ALTER COLUMN email DROP MASK;

-- COMMAND ----------

select * from customer

-- COMMAND ----------

CREATE
OR REPLACE FUNCTION mask_email (email STRING) RETURN CASE
  WHEN is_account_group_member('hr_dept')
  OR is_account_group_member('finance_dept') THEN email
  ELSE CONCAT(SPLIT(email, '@') [0], '@***')
END;

-- COMMAND ----------

ALTER TABLE customer ALTER COLUMN email DROP MASK;
DROP FUNCTION mask_email;

-- COMMAND ----------


