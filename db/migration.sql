-- Migration script to update existing database
-- This script will:
-- 1. Create users table if it doesn't exist, or alter it if it does
-- 2. Create questions table if it doesn't exist

-- Step 1: Create users table if it doesn't exist
CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('user', 'admin', 'teacher')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Step 2: Create questions table if it doesn't exist
CREATE TABLE IF NOT EXISTS questions (
    question_id SERIAL PRIMARY KEY,
    question TEXT NOT NULL,
    option_a VARCHAR(500) NOT NULL,
    option_b VARCHAR(500) NOT NULL,
    option_c VARCHAR(500) NOT NULL,
    option_d VARCHAR(500) NOT NULL,
    additional_data BYTEA,
    subject VARCHAR(100) NOT NULL,
    created_by INTEGER NOT NULL REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Step 3: Create test table if it doesn't exist
CREATE TABLE IF NOT EXISTS test (
    test_id SERIAL PRIMARY KEY,
    questions INTEGER[] NOT NULL,
    duration INTEGER NOT NULL,
    created_by INTEGER NOT NULL REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Step 4: Update any existing foreign key references if they exist
-- (This is a placeholder - you may need to update other tables that reference the old 'id' column)
-- Example: ALTER TABLE some_other_table RENAME COLUMN user_id TO user_id;

COMMIT;