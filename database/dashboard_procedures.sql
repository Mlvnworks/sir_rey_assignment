-- ============================================================================
-- DASHBOARD COUNT PROCEDURES
-- Ready-to-import stored procedures for dashboard statistics
-- ============================================================================

DELIMITER $$

-- ============================================================================
-- Procedure: sp_count_users
-- Description: Count active users
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_count_users$$
CREATE PROCEDURE sp_count_users()
BEGIN
    SELECT COUNT(userID) as cnt FROM users WHERE dateDeleted IS NULL;
END$$

-- ============================================================================
-- Procedure: sp_count_roles
-- Description: Count active roles
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_count_roles$$
CREATE PROCEDURE sp_count_roles()
BEGIN
    SELECT COUNT(roleID) as cnt FROM role WHERE dateDeleted IS NULL;
END$$

-- ============================================================================
-- Procedure: sp_count_courses
-- Description: Count active courses
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_count_courses$$
CREATE PROCEDURE sp_count_courses()
BEGIN
    SELECT COUNT(courseID) as cnt FROM course WHERE dateDeleted IS NULL;
END$$

-- ============================================================================
-- Procedure: sp_count_campuses
-- Description: Count active campuses
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_count_campuses$$
CREATE PROCEDURE sp_count_campuses()
BEGIN
    SELECT COUNT(campusID) as cnt FROM campus WHERE dateDeleted IS NULL;
END$$

-- ============================================================================
-- Procedure: sp_count_students
-- Description: Count active students
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_count_students$$
CREATE PROCEDURE sp_count_students()
BEGIN
    SELECT COUNT(studentID) as cnt FROM students WHERE dateDeleted IS NULL;
END$$

-- ============================================================================
-- Procedure: sp_count_enrollments
-- Description: Count active enrollments
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_count_enrollments$$
CREATE PROCEDURE sp_count_enrollments()
BEGIN
    SELECT COUNT(enrollmentID) as cnt FROM enrollment WHERE dateDeleted IS NULL;
END$$

DELIMITER ;
