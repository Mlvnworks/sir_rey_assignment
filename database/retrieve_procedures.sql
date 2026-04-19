-- ============================================================================
-- TABLE RETRIEVAL PROCEDURES
-- Ready-to-import stored procedures for retrieving all active records
-- ============================================================================

DELIMITER $$

-- ============================================================================
-- Procedure: sp_get_all_students
-- Description: Retrieve all active students ordered by studentID DESC
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_get_all_students$$
CREATE PROCEDURE sp_get_all_students()
BEGIN
    SELECT * FROM students WHERE dateDeleted IS NULL ORDER BY studentID DESC;
END$$

-- ============================================================================
-- Procedure: sp_get_all_users
-- Description: Retrieve all active users ordered by userID DESC
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_get_all_users$$
CREATE PROCEDURE sp_get_all_users()
BEGIN
    SELECT * FROM users WHERE dateDeleted IS NULL ORDER BY userID DESC;
END$$

-- ============================================================================
-- Procedure: sp_get_all_courses
-- Description: Retrieve all active courses ordered by courseID DESC
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_get_all_courses$$
CREATE PROCEDURE sp_get_all_courses()
BEGIN
    SELECT * FROM course WHERE dateDeleted IS NULL ORDER BY courseID DESC;
END$$

-- ============================================================================
-- Procedure: sp_get_all_campuses
-- Description: Retrieve all active campuses ordered by campusID DESC
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_get_all_campuses$$
CREATE PROCEDURE sp_get_all_campuses()
BEGIN
    SELECT * FROM campus WHERE dateDeleted IS NULL ORDER BY campusID DESC;
END$$

-- ============================================================================
-- Procedure: sp_get_all_roles
-- Description: Retrieve all active roles ordered by roleID DESC
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_get_all_roles$$
CREATE PROCEDURE sp_get_all_roles()
BEGIN
    SELECT * FROM role WHERE dateDeleted IS NULL ORDER BY roleID DESC;
END$$

-- ============================================================================
-- Procedure: sp_get_all_enrollments
-- Description: Retrieve all active enrollments ordered by enrollmentID DESC
-- ============================================================================
DROP PROCEDURE IF EXISTS sp_get_all_enrollments$$
CREATE PROCEDURE sp_get_all_enrollments()
BEGIN
    SELECT * FROM enrollment WHERE dateDeleted IS NULL ORDER BY enrollmentID DESC;
END$$

DELIMITER ;
