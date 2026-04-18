-- ==========================================
-- ENROLLMENT SYSTEM - STORED PROCEDURES
-- ==========================================

-- ==========================================
-- STUDENTS PROCEDURES
-- ==========================================

DELIMITER $$

DROP PROCEDURE IF EXISTS sp_create_student$$
CREATE PROCEDURE sp_create_student(
    IN p_studentNo VARCHAR(50),
    IN p_fullName VARCHAR(120),
    IN p_email VARCHAR(120),
    IN p_yearLevel VARCHAR(30)
)
BEGIN
    INSERT INTO students (studentNo, fullName, email, yearLevel) 
    VALUES (p_studentNo, p_fullName, p_email, p_yearLevel);
END$$

DROP PROCEDURE IF EXISTS sp_check_student_duplicate$$
CREATE PROCEDURE sp_check_student_duplicate(
    IN p_studentNo VARCHAR(50),
    IN p_email VARCHAR(120),
    IN p_studentID INT
)
BEGIN
    IF p_studentID = 0 THEN
        SELECT COUNT(*) as cnt FROM students 
        WHERE (studentNo = p_studentNo OR email = p_email) AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM students 
        WHERE (studentNo = p_studentNo OR email = p_email) 
        AND studentID != p_studentID AND dateDeleted IS NULL;
    END IF;
END$$

DROP PROCEDURE IF EXISTS sp_get_student$$
CREATE PROCEDURE sp_get_student(IN p_studentID INT)
BEGIN
    SELECT * FROM students WHERE studentID = p_studentID;
END$$

DROP PROCEDURE IF EXISTS sp_update_student$$
CREATE PROCEDURE sp_update_student(
    IN p_studentID INT,
    IN p_studentNo VARCHAR(50),
    IN p_fullName VARCHAR(120),
    IN p_email VARCHAR(120),
    IN p_yearLevel VARCHAR(30)
)
BEGIN
    UPDATE students 
    SET studentNo = p_studentNo, 
        fullName = p_fullName, 
        email = p_email, 
        yearLevel = p_yearLevel 
    WHERE studentID = p_studentID;
END$$

DROP PROCEDURE IF EXISTS sp_delete_student$$
CREATE PROCEDURE sp_delete_student(
    IN p_studentID INT,
    IN p_dateDeleted DATE
)
BEGIN
    UPDATE students SET dateDeleted = p_dateDeleted WHERE studentID = p_studentID;
END$$

-- ==========================================
-- USERS PROCEDURES
-- ==========================================

DROP PROCEDURE IF EXISTS sp_login_user$$
CREATE PROCEDURE sp_login_user(IN p_email VARCHAR(120))
BEGIN
    SELECT * FROM users WHERE email = p_email AND dateDeleted IS NULL;
END$$

DROP PROCEDURE IF EXISTS sp_create_user$$
CREATE PROCEDURE sp_create_user(
    IN p_fullName VARCHAR(120),
    IN p_username VARCHAR(80),
    IN p_email VARCHAR(120),
    IN p_password VARCHAR(255)
)
BEGIN
    INSERT INTO users (fullName, username, email, password) 
    VALUES (p_fullName, p_username, p_email, p_password);
END$$

DROP PROCEDURE IF EXISTS sp_check_user_duplicate$$
CREATE PROCEDURE sp_check_user_duplicate(
    IN p_fullName VARCHAR(120),
    IN p_username VARCHAR(80),
    IN p_email VARCHAR(120),
    IN p_userID INT
)
BEGIN
    IF p_userID = 0 THEN
        SELECT COUNT(*) as cnt FROM users 
        WHERE (fullName = p_fullName OR username = p_username OR email = p_email) 
        AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM users 
        WHERE (fullName = p_fullName OR username = p_username OR email = p_email) 
        AND userID != p_userID AND dateDeleted IS NULL;
    END IF;
END$$

DROP PROCEDURE IF EXISTS sp_get_user$$
CREATE PROCEDURE sp_get_user(IN p_userID INT)
BEGIN
    SELECT * FROM users WHERE userID = p_userID;
END$$

DROP PROCEDURE IF EXISTS sp_update_user$$
CREATE PROCEDURE sp_update_user(
    IN p_userID INT,
    IN p_fullName VARCHAR(120),
    IN p_username VARCHAR(80),
    IN p_email VARCHAR(120)
)
BEGIN
    UPDATE users 
    SET fullName = p_fullName, 
        username = p_username, 
        email = p_email 
    WHERE userID = p_userID;
END$$

DROP PROCEDURE IF EXISTS sp_delete_user$$
CREATE PROCEDURE sp_delete_user(
    IN p_userID INT,
    IN p_dateDeleted DATE
)
BEGIN
    UPDATE users SET dateDeleted = p_dateDeleted WHERE userID = p_userID;
END$$

-- ==========================================
-- COURSES PROCEDURES
-- ==========================================

DROP PROCEDURE IF EXISTS sp_create_course$$
CREATE PROCEDURE sp_create_course(
    IN p_courseName VARCHAR(120),
    IN p_courseDesc VARCHAR(255)
)
BEGIN
    INSERT INTO course (courseName, courseDesc) 
    VALUES (p_courseName, p_courseDesc);
END$$

DROP PROCEDURE IF EXISTS sp_check_course_duplicate$$
CREATE PROCEDURE sp_check_course_duplicate(
    IN p_courseName VARCHAR(120),
    IN p_courseID INT
)
BEGIN
    IF p_courseID = 0 THEN
        SELECT COUNT(*) as cnt FROM course 
        WHERE courseName = p_courseName AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM course 
        WHERE courseName = p_courseName 
        AND courseID != p_courseID AND dateDeleted IS NULL;
    END IF;
END$$

DROP PROCEDURE IF EXISTS sp_get_course$$
CREATE PROCEDURE sp_get_course(IN p_courseID INT)
BEGIN
    SELECT * FROM course WHERE courseID = p_courseID;
END$$

DROP PROCEDURE IF EXISTS sp_update_course$$
CREATE PROCEDURE sp_update_course(
    IN p_courseID INT,
    IN p_courseName VARCHAR(120),
    IN p_courseDesc VARCHAR(255)
)
BEGIN
    UPDATE course 
    SET courseName = p_courseName, 
        courseDesc = p_courseDesc 
    WHERE courseID = p_courseID;
END$$

DROP PROCEDURE IF EXISTS sp_delete_course$$
CREATE PROCEDURE sp_delete_course(
    IN p_courseID INT,
    IN p_dateDeleted DATE
)
BEGIN
    UPDATE course SET dateDeleted = p_dateDeleted WHERE courseID = p_courseID;
END$$

-- ==========================================
-- CAMPUS PROCEDURES
-- ==========================================

DROP PROCEDURE IF EXISTS sp_create_campus$$
CREATE PROCEDURE sp_create_campus(
    IN p_campusName VARCHAR(120),
    IN p_campusDesc VARCHAR(255)
)
BEGIN
    INSERT INTO campus (campusName, campusDesc) 
    VALUES (p_campusName, p_campusDesc);
END$$

DROP PROCEDURE IF EXISTS sp_check_campus_duplicate$$
CREATE PROCEDURE sp_check_campus_duplicate(
    IN p_campusName VARCHAR(120),
    IN p_campusID INT
)
BEGIN
    IF p_campusID = 0 THEN
        SELECT COUNT(*) as cnt FROM campus 
        WHERE campusName = p_campusName AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM campus 
        WHERE campusName = p_campusName 
        AND campusID != p_campusID AND dateDeleted IS NULL;
    END IF;
END$$

DROP PROCEDURE IF EXISTS sp_get_campus$$
CREATE PROCEDURE sp_get_campus(IN p_campusID INT)
BEGIN
    SELECT * FROM campus WHERE campusID = p_campusID;
END$$

DROP PROCEDURE IF EXISTS sp_update_campus$$
CREATE PROCEDURE sp_update_campus(
    IN p_campusID INT,
    IN p_campusName VARCHAR(120),
    IN p_campusDesc VARCHAR(255)
)
BEGIN
    UPDATE campus 
    SET campusName = p_campusName, 
        campusDesc = p_campusDesc 
    WHERE campusID = p_campusID;
END$$

DROP PROCEDURE IF EXISTS sp_delete_campus$$
CREATE PROCEDURE sp_delete_campus(
    IN p_campusID INT,
    IN p_dateDeleted DATE
)
BEGIN
    UPDATE campus SET dateDeleted = p_dateDeleted WHERE campusID = p_campusID;
END$$

-- ==========================================
-- ROLE PROCEDURES
-- ==========================================

DROP PROCEDURE IF EXISTS sp_create_role$$
CREATE PROCEDURE sp_create_role(
    IN p_roleName VARCHAR(80),
    IN p_roleDesc VARCHAR(255)
)
BEGIN
    INSERT INTO role (roleName, roleDesc) 
    VALUES (p_roleName, p_roleDesc);
END$$

DROP PROCEDURE IF EXISTS sp_check_role_duplicate$$
CREATE PROCEDURE sp_check_role_duplicate(
    IN p_roleName VARCHAR(80),
    IN p_roleID INT
)
BEGIN
    IF p_roleID = 0 THEN
        SELECT COUNT(*) as cnt FROM role 
        WHERE roleName = p_roleName AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM role 
        WHERE roleName = p_roleName 
        AND roleID != p_roleID AND dateDeleted IS NULL;
    END IF;
END$$

DROP PROCEDURE IF EXISTS sp_get_role$$
CREATE PROCEDURE sp_get_role(IN p_roleID INT)
BEGIN
    SELECT * FROM role WHERE roleID = p_roleID;
END$$

DROP PROCEDURE IF EXISTS sp_update_role$$
CREATE PROCEDURE sp_update_role(
    IN p_roleID INT,
    IN p_roleName VARCHAR(80),
    IN p_roleDesc VARCHAR(255)
)
BEGIN
    UPDATE role 
    SET roleName = p_roleName, 
        roleDesc = p_roleDesc 
    WHERE roleID = p_roleID;
END$$

DROP PROCEDURE IF EXISTS sp_delete_role$$
CREATE PROCEDURE sp_delete_role(
    IN p_roleID INT,
    IN p_dateDeleted DATE
)
BEGIN
    UPDATE role SET dateDeleted = p_dateDeleted WHERE roleID = p_roleID;
END$$

-- ==========================================
-- ENROLLMENT PROCEDURES
-- ==========================================

DROP PROCEDURE IF EXISTS sp_create_enrollment$$
CREATE PROCEDURE sp_create_enrollment(
    IN p_enrollmentNo VARCHAR(50),
    IN p_studentName VARCHAR(120),
    IN p_courseName VARCHAR(120),
    IN p_campusName VARCHAR(120),
    IN p_status VARCHAR(30)
)
BEGIN
    INSERT INTO enrollment (enrollmentNo, studentName, courseName, campusName, status) 
    VALUES (p_enrollmentNo, p_studentName, p_courseName, p_campusName, p_status);
END$$

DROP PROCEDURE IF EXISTS sp_check_enrollment_duplicate$$
CREATE PROCEDURE sp_check_enrollment_duplicate(
    IN p_enrollmentNo VARCHAR(50),
    IN p_enrollmentID INT
)
BEGIN
    IF p_enrollmentID = 0 THEN
        SELECT COUNT(*) as cnt FROM enrollment 
        WHERE enrollmentNo = p_enrollmentNo AND dateDeleted IS NULL;
    ELSE
        SELECT COUNT(*) as cnt FROM enrollment 
        WHERE enrollmentNo = p_enrollmentNo 
        AND enrollmentID != p_enrollmentID AND dateDeleted IS NULL;
    END IF;
END$$

DROP PROCEDURE IF EXISTS sp_get_enrollment$$
CREATE PROCEDURE sp_get_enrollment(IN p_enrollmentID INT)
BEGIN
    SELECT * FROM enrollment WHERE enrollmentID = p_enrollmentID;
END$$

DROP PROCEDURE IF EXISTS sp_update_enrollment$$
CREATE PROCEDURE sp_update_enrollment(
    IN p_enrollmentID INT,
    IN p_enrollmentNo VARCHAR(50),
    IN p_studentName VARCHAR(120),
    IN p_courseName VARCHAR(120),
    IN p_campusName VARCHAR(120),
    IN p_status VARCHAR(30)
)
BEGIN
    UPDATE enrollment 
    SET enrollmentNo = p_enrollmentNo, 
        studentName = p_studentName, 
        courseName = p_courseName, 
        campusName = p_campusName, 
        status = p_status 
    WHERE enrollmentID = p_enrollmentID;
END$$

DROP PROCEDURE IF EXISTS sp_delete_enrollment$$
CREATE PROCEDURE sp_delete_enrollment(
    IN p_enrollmentID INT,
    IN p_dateDeleted DATE
)
BEGIN
    UPDATE enrollment SET dateDeleted = p_dateDeleted WHERE enrollmentID = p_enrollmentID;
END$$

DELIMITER ;
