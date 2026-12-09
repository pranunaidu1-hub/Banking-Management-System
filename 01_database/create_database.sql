-- Step 1: Create and select the project database.
CREATE DATABASE IF NOT EXISTS banking_management_system
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE banking_management_system;

SELECT DATABASE() AS current_database;
