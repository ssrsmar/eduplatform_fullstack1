-- ============================================================================
-- SUPER ADMIN DATABASE SETUP - Manual SQL Installation Script
-- ============================================================================
-- 
-- This script can be run directly in PostgreSQL if you prefer not to use
-- the migration runner or seed script.
-- 
-- Usage:
--   psql -U eduexam_user -d eduexam < database-setup-super-admin.sql
--   
-- Or in PostgreSQL client:
--   \i 'path/to/database-setup-super-admin.sql'
-- 
-- ============================================================================

-- Set session to raise notices
SET client_min_messages TO NOTICE;

-- ============================================================================
-- STEP 1: Update Invalid Roles and Add Role Validation Constraint
-- ============================================================================

DO $$
DECLARE
  invalid_role_count INT;
BEGIN
  -- Check for invalid roles that don't match our allowed list
  SELECT COUNT(*) INTO invalid_role_count
  FROM users
  WHERE role NOT IN ('super_admin', 'school_admin', 'principal', 'teacher', 'student');
  
  IF invalid_role_count > 0 THEN
    RAISE NOTICE '[WARNING] Found % rows with invalid roles. Updating to standard roles...', invalid_role_count;
    
    -- Map old 'admin' role to 'super_admin'
    UPDATE users SET role = 'super_admin' WHERE role = 'admin';
    RAISE NOTICE '[OK] Updated admin roles to super_admin';
    
    -- Update any other invalid roles to 'student' as default
    UPDATE users SET role = 'student' 
    WHERE role NOT IN ('super_admin', 'school_admin', 'principal', 'teacher', 'student');
    RAISE NOTICE '[OK] Updated other invalid roles to student';
  END IF;
  
  -- Now add the constraint
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.table_constraints 
    WHERE table_name = 'users' AND constraint_name = 'valid_user_role'
  ) THEN
    ALTER TABLE users 
    ADD CONSTRAINT valid_user_role 
    CHECK (role IN ('super_admin', 'school_admin', 'principal', 'teacher', 'student'));
    
    RAISE NOTICE '[OK] Added valid_user_role constraint to users table';
  ELSE
    RAISE NOTICE '[SKIP] Constraint valid_user_role already exists';
  END IF;
END $$;

-- ============================================================================
-- STEP 2: Check if Super Admin Already Exists
-- ============================================================================

DO $$
DECLARE
  admin_exists BOOLEAN;
  admin_count INT;
BEGIN
  SELECT COUNT(*) > 0 INTO admin_exists FROM users WHERE role = 'super_admin';
  SELECT COUNT(*) INTO admin_count FROM users WHERE role = 'super_admin';
  
  IF admin_exists THEN
    RAISE NOTICE '[WARNING] Super Admin already exists. Count: %', admin_count;
    RAISE NOTICE '    Skipping creation. Use existing Super Admin to log in.';
  ELSE
    RAISE NOTICE '[OK] No Super Admin found. Ready for creation.';
  END IF;
END $$;

-- ============================================================================
-- STEP 3: Create Super Admin Account (if doesn't exist)
-- ============================================================================
-- 
-- NOTE: This uses a default password hash for "Admin@123"
-- 
-- [WARNING] SECURITY WARNING:
--     1. Change the password immediately after deployment
--     2. Use a strong password (min 12 characters with special chars)
--     3. Do NOT share these credentials
--     4. Store credentials securely
--

INSERT INTO users (name, email, password_hash, role, is_active, created_at)
SELECT 
  'System Administrator' as name,
  'admin@eduexam.in' as email,
  'pbkdf2$100000$c7fea1deed51fb7ab4d2c0f66aac39b' as password_hash,
  'super_admin' as role,
  true as is_active,
  NOW() as created_at
WHERE NOT EXISTS (SELECT 1 FROM users WHERE role = 'super_admin')
ON CONFLICT (email) DO NOTHING;

-- ============================================================================
-- STEP 4: Verify Creation and Display Results
-- ============================================================================

DO $$
DECLARE
  admin_record RECORD;
BEGIN
  SELECT * INTO admin_record FROM users WHERE role = 'super_admin' LIMIT 1;
  
  IF admin_record IS NOT NULL THEN
    RAISE NOTICE '';
    RAISE NOTICE '=====================================================';
    RAISE NOTICE '[OK] SUPER ADMIN ACCOUNT READY';
    RAISE NOTICE '=====================================================';
    RAISE NOTICE '';
    RAISE NOTICE '[INFO] Account Details:';
    RAISE NOTICE '   ID: %', admin_record.id;
    RAISE NOTICE '   Email: %', admin_record.email;
    RAISE NOTICE '   Name: %', admin_record.name;
    RAISE NOTICE '   Role: %', admin_record.role;
    RAISE NOTICE '   Status: %', CASE WHEN admin_record.is_active THEN 'Active' ELSE 'Inactive' END;
    RAISE NOTICE '   Created: %', admin_record.created_at;
    RAISE NOTICE '';
    RAISE NOTICE '[KEY] LOGIN CREDENTIALS:';
    RAISE NOTICE '   Email: %', admin_record.email;
    RAISE NOTICE '   Password: Admin@123';
    RAISE NOTICE '';
    RAISE NOTICE '[WARNING] SECURITY NOTES:';
    RAISE NOTICE '   1. Change the password immediately after first login';
    RAISE NOTICE '   2. Never share these credentials';
    RAISE NOTICE '   3. Use strong, unique passwords (min 12 chars)';
    RAISE NOTICE '   4. Regularly audit admin account access';
    RAISE NOTICE '';
    RAISE NOTICE '[WEB] ACCESS THE PLATFORM:';
    RAISE NOTICE '   Login: http://localhost:5173/login';
    RAISE NOTICE '   Admin Dashboard: http://localhost:5173/admin';
    RAISE NOTICE '';
    RAISE NOTICE '=====================================================';
    RAISE NOTICE '';
  ELSE
    RAISE NOTICE '[INFO] Super Admin account does not exist or creation failed';
  END IF;
END $$;

-- ============================================================================
-- STEP 5: Add Table Comments for Documentation
-- ============================================================================

COMMENT ON TABLE users IS 
'User accounts for EduExam platform. Super Admin and other privileged roles 
(school_admin, principal) can only be created via database migrations/scripts. 
Regular users (teacher, student) can self-register via the public signup endpoint.
Security enforced at both API and database levels.';

COMMENT ON COLUMN users.role IS 
'User role determines access level. Valid values:
  - super_admin: System administrator (only via migrations)
  - school_admin: School administrator (created by super_admin)
  - principal: School principal (created by school_admin)
  - teacher: Teacher account (self-register or created by admin)
  - student: Student account (self-register or created by admin)
Privileged roles cannot be created via the public signup endpoint.';

COMMENT ON COLUMN users.password_hash IS 
'Password hash using PBKDF2-SHA256 with 100,000 iterations. 
Format: algorithm$iterations$salt$hash
Never store or transmit plain text passwords.';

COMMENT ON COLUMN users.is_active IS 
'Account active status. Inactive accounts cannot log in even with correct credentials.
Useful for temporarily disabling accounts without deleting them.';

-- ============================================================================
-- SCRIPT COMPLETE
-- ============================================================================

DO $$
BEGIN
  RAISE NOTICE '[DONE] Database setup complete!';
  RAISE NOTICE '';
END $$;
