<?php
require_once 'database.php';
require_once 'pusher.php';

if (isset($_POST['enrollmentAuth'])) {
    $enrollmentNo = trim($_POST['enrollmentNo']);
    $studentName = trim($_POST['studentName']);
    $courseName = trim($_POST['courseName']);
    $campusName = trim($_POST['campusName']);
    $status = trim($_POST['status']);

    $stmt = $conn->prepare("CALL sp_check_enrollment_duplicate(?, 0)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("s", $enrollmentNo);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();    $result->close();
    $stmt->close();
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/enrollment.php?allready");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_create_enrollment(?, ?, ?, ?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("sssss", $enrollmentNo, $studentName, $courseName, $campusName, $status);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/enrollment.php?allready");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('enrollment', 'create', 'Data has been saved successfully.');
    header("Location: ../frontend/enrollment.php?savedData");
    exit();
}

if (isset($_POST['updateEnrollment'])) {
    $enrollmentID = (int) $_POST['enrollmentID'];
    $enrollmentNo = trim($_POST['enrollmentNo']);
    $studentName = trim($_POST['studentName']);
    $courseName = trim($_POST['courseName']);
    $campusName = trim($_POST['campusName']);
    $status = trim($_POST['status']);

    $stmt = $conn->prepare("CALL sp_get_enrollment(?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("i", $enrollmentID);
    $stmt->execute();
    $result = $stmt->get_result();
    $enrollment = $result->fetch_assoc();
    $result->close();
    $stmt->close();

    if (!$enrollment) {
        header("Location: ../frontend/enrollment.php");
        exit();
    }

    if (
        $enrollment['enrollmentNo'] === $enrollmentNo &&
        $enrollment['studentName'] === $studentName &&
        $enrollment['courseName'] === $courseName &&
        $enrollment['campusName'] === $campusName &&
        $enrollment['status'] === $status
    ) {
        header("Location: ../frontend/enrollment.php?nothingChanged");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_check_enrollment_duplicate(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("si", $enrollmentNo, $enrollmentID);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();
    $result->close();
    $stmt->close();
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/enrollment.php?duplicate");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_update_enrollment(?, ?, ?, ?, ?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("isssss", $enrollmentID, $enrollmentNo, $studentName, $courseName, $campusName, $status);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/enrollment.php?duplicate");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('enrollment', 'update', 'Data has been updated successfully.');
    header("Location: ../frontend/enrollment.php?updated");
    exit();
}

if (isset($_POST['deleteEnrollment'])) {
    $enrollmentID = (int) $_POST['enrollmentID'];

    date_default_timezone_set('Asia/Manila');
    $dateDeleted = date('Y-m-d');

    $stmt = $conn->prepare("CALL sp_delete_enrollment(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("is", $enrollmentID, $dateDeleted);
    $stmt->execute();
    $stmt->close();

    triggerSystemEvent('enrollment', 'delete', 'Data has been deleted successfully.');
    header("Location: ../frontend/enrollment.php?deleted");
    exit();
}
?>
