<?php
require_once 'database.php';
require_once 'pusher.php';

if (isset($_POST['courseAuth'])) {
    $courseName = trim($_POST['courseName']);
    $courseDesc = trim($_POST['courseDesc']);

    $stmt = $conn->prepare("CALL sp_check_course_duplicate(?, 0)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("s", $courseName);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();    $result->close();
    $stmt->close();
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/course.php?allready");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_create_course(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("ss", $courseName, $courseDesc);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/course.php?allready");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('course', 'create', 'Data has been saved successfully.');
    header("Location: ../frontend/course.php?savedData");
    exit();
}

if (isset($_POST['updateCourse'])) {
    $courseID = (int) $_POST['courseID'];
    $courseName = trim($_POST['courseName']);
    $courseDesc = trim($_POST['courseDesc']);

    $stmt = $conn->prepare("CALL sp_get_course(?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("i", $courseID);
    $stmt->execute();
    $result = $stmt->get_result();
    $course = $result->fetch_assoc();
    $result->close();
    $stmt->close();

    if (!$course) {
        header("Location: ../frontend/course.php");
        exit();
    }

    if (
        $course['courseName'] === $courseName &&
        $course['courseDesc'] === $courseDesc
    ) {
        header("Location: ../frontend/course.php?nothingChanged");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_check_course_duplicate(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("si", $courseName, $courseID);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();
    $result->close();
    $stmt->close();
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/course.php?duplicate");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_update_course(?, ?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("iss", $courseID, $courseName, $courseDesc);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/course.php?duplicate");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('course', 'update', 'Data has been updated successfully.');
    header("Location: ../frontend/course.php?updated");
    exit();
}

if (isset($_POST['deleteCourse'])) {
    $courseID = (int) $_POST['courseID'];

    date_default_timezone_set('Asia/Manila');
    $dateDeleted = date('Y-m-d');

    $stmt = $conn->prepare("CALL sp_delete_course(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("is", $courseID, $dateDeleted);
    $stmt->execute();
    $stmt->close();

    triggerSystemEvent('course', 'delete', 'Data has been deleted successfully.');
    header("Location: ../frontend/course.php?deleted");
    exit();
}
?>
