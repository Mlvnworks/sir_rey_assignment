-- ============================================================================
-- LOGIN PROCEDURE
-- Ready-to-import stored procedure for user authentication
-- ============================================================================

DELIMITER $$

-- ============================================================================
-- Procedure: sp_login_user
-- Description: Retrieve user by email for login verification
-- Parameters: p_email (VARCHAR) - User email
-- Returns: userID, email, fullName, password (hashed), dateDeleted
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_login_user$$
CREATE PROCEDURE sp_login_user(
    IN p_email VARCHAR(100)
)
BEGIN
    SELECT 
        userID, 
        email, 
        fullName, 
        password, 
        dateDeleted
    FROM users 
    WHERE email = p_email AND dateDeleted IS NULL
    LIMIT 1;
END$$

DELIMITER ;
