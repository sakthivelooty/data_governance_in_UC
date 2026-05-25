-- Databricks notebook source

COMMENT ON TABLE `uc-test`.credit_card.transactions_table IS 'This table contains transaction information from the credit_card database';

-- COMMAND ----------

-- MAGIC %md
-- MAGIC tags

-- COMMAND ----------

ALTER TABLE
  `uc-test`.credit_card.transactions_table
SET
  TAGS (
    'business_unit' = 'finance',
    'data_sensitivity' = 'medium',
    'data_quality' = 'high'
  );

-- COMMAND ----------

-- MAGIC %md
-- MAGIC comment on column

-- COMMAND ----------

ALTER TABLE
  `uc-test`.credit_card.transactions_table
ALTER COLUMN
  Transaction_ID COMMENT 'A unique identifier for the transaction.';

-- COMMAND ----------

-- MAGIC %md
-- MAGIC add tags to column

-- COMMAND ----------

ALTER TABLE
  `uc-test`.credit_card.transactions_table
ALTER COLUMN
  Transaction_ID
SET
  TAGS (
    'data_protection' = 'non-PII',
    'isIdentifier' = 'true'
  );

-- COMMAND ----------

DESCRIBE DETAIL `uc-test`.credit_card.transactions_table;

-- COMMAND ----------

-- MAGIC %md
-- MAGIC system tables

-- COMMAND ----------

select * from `uc-test`.information_schema.table_tags

-- COMMAND ----------

SELECT
  catalog_name,
  schema_name,
  table_name,
  tag_name,
  tag_value
FROM
  `uc-test`.information_schema.table_tags
WHERE
  catalog_name = 'uc-test'
  and schema_name = 'credit_card'
  and table_name = 'transactions_table';

-- COMMAND ----------

-- MAGIC %md
-- MAGIC unset tags

-- COMMAND ----------

ALTER TABLE
  `uc-test`.credit_card.transactions_table UNSET TAGS ('business_unit', 'data_sensitivity');

-- COMMAND ----------

-- unset column tags

-- COMMAND ----------

ALTER TABLE
  de_book.credit_card.transactions_table
ALTER COLUMN
  Transaction_ID UNSET TAGS ('data_type');

-- COMMAND ----------


