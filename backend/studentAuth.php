<?php
require_once 'database.php';
require_once 'pusher.php';

if (isset($_POST['studentAuth'])) {
    $studentNo = trim($_POST['studentNo']);
    $fullName = trim($_POST['fullName']);
    $email = trim($_POST['email']);
    $yearLevel = trim($_POST['yearLevel']);

    $stmt = $conn->prepare("CALL sp_check_student_duplicate(?, ?, 0)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("ss", $studentNo, $email);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();    $result->close();
    $stmt->close();
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/students.php?allready");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_create_student(?, ?, ?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("ssss", $studentNo, $fullName, $email, $yearLevel);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/students.php?allready");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('student', 'create', 'Data has been saved successfully.');
    header("Location: ../frontend/students.php?savedData");
    exit();
}

if (isset($_POST['updateStudent'])) {
    $studentID = (int) $_POST['studentID'];
    $studentNo = trim($_POST['studentNo']);
    $fullName = trim($_POST['fullName']);
    $email = trim($_POST['email']);
    $yearLevel = trim($_POST['yearLevel']);

    $stmt = $conn->prepare("CALL sp_get_student(?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("i", $studentID);
    $stmt->execute();
    $result = $stmt->get_result();
    $student = $result->fetch_assoc();
    $result->close();
    $stmt->close();

    if (!$student) {
        header("Location: ../frontend/students.php");
        exit();
    }

    if (
        $student['studentNo'] === $studentNo &&
        $student['fullName'] === $fullName &&
        $student['email'] === $email &&
        $student['yearLevel'] === $yearLevel
    ) {
        header("Location: ../frontend/students.php?nothingChanged");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_check_student_duplicate(?, ?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("ssi", $studentNo, $email, $studentID);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();
    $result->close();
    $stmt->close();
    
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/students.php?duplicate");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_update_student(?, ?, ?, ?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("issss", $studentID, $studentNo, $fullName, $email, $yearLevel);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/students.php?duplicate");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('student', 'update', 'Data has been updated successfully.');
    header("Location: ../frontend/students.php?updated");
    exit();
}

if (isset($_POST['deleteStudent'])) {
    $studentID = (int) $_POST['studentID'];

    date_default_timezone_set('Asia/Manila');
    $dateDeleted = date('Y-m-d');

    $stmt = $conn->prepare("CALL sp_delete_student(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("is", $studentID, $dateDeleted);
    $stmt->execute();
    $stmt->close();

    triggerSystemEvent('student', 'delete', 'Data has been deleted successfully.');
    header("Location: ../frontend/students.php?deleted");
    exit();
}
?>

