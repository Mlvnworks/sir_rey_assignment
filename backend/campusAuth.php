<?php
require_once 'database.php';
require_once 'pusher.php';

if (isset($_POST['campusAuth'])) {
    $campusName = trim($_POST['campusName']);
    $campusDesc = trim($_POST['campusDesc']);

    $stmt = $conn->prepare("CALL sp_check_campus_duplicate(?, 0)");

    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    
    $stmt->bind_param("s", $campusName);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();    $result->close();
    $stmt->close();
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/campus.php?allready");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_create_campus(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("ss", $campusName, $campusDesc);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/campus.php?allready");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('campus', 'create', 'Data has been saved successfully.');
    header("Location: ../frontend/campus.php?savedData");
    exit();
}

if (isset($_POST['updateCampus'])) {
    $campusID = (int) $_POST['campusID'];
    $campusName = trim($_POST['campusName']);
    $campusDesc = trim($_POST['campusDesc']);

    $stmt = $conn->prepare("CALL sp_get_campus(?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("i", $campusID);
    $stmt->execute();
    $result = $stmt->get_result();
    $campus = $result->fetch_assoc();
    $result->close();
    $stmt->close();

    if (!$campus) {
        header("Location: ../frontend/campus.php");
        exit();
    }

    if (
        $campus['campusName'] === $campusName &&
        $campus['campusDesc'] === $campusDesc
    ) {
        header("Location: ../frontend/campus.php?nothingChanged");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_check_campus_duplicate(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("si", $campusName, $campusID);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();
    $result->close();
    $stmt->close();
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/campus.php?duplicate");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_update_campus(?, ?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("iss", $campusID, $campusName, $campusDesc);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/campus.php?duplicate");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('campus', 'update', 'Data has been updated successfully.');
    header("Location: ../frontend/campus.php?updated");
    exit();
}

if (isset($_POST['deleteCampus'])) {
    $campusID = (int) $_POST['campusID'];

    date_default_timezone_set('Asia/Manila');
    $dateDeleted = date('Y-m-d');

    $stmt = $conn->prepare("CALL sp_delete_campus(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("is", $campusID, $dateDeleted);
    $stmt->execute();
    $stmt->close();

    triggerSystemEvent('campus', 'delete', 'Data has been deleted successfully.');
    header("Location: ../frontend/campus.php?deleted");
    exit();
}
?>
