<?php
require_once 'database.php';
require_once 'pusher.php';

if (isset($_POST['roleAuth'])) {
    $roleName = trim($_POST['roleName']);
    $roleDesc = trim($_POST['roleDesc']);

    $stmt = $conn->prepare("CALL sp_check_role_duplicate(?, 0)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("s", $roleName);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();    $result->close();
    $stmt->close();
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/role.php?allready");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_create_role(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("ss", $roleName, $roleDesc);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/role.php?allready");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('role', 'create', 'Data has been saved successfully.');
    header("Location: ../frontend/role.php?savedData");
    exit();
}

if (isset($_POST['updateRole'])) {
    $roleID = (int) $_POST['roleID'];
    $roleName = trim($_POST['roleName']);
    $roleDesc = trim($_POST['roleDesc']);

    $stmt = $conn->prepare("CALL sp_get_role(?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("i", $roleID);
    $stmt->execute();
    $result = $stmt->get_result();
    $role = $result->fetch_assoc();
    $result->close();
    $stmt->close();

    if (!$role) {
        header("Location: ../frontend/role.php");
        exit();
    }

    if ($role['roleName'] === $roleName && $role['roleDesc'] === $roleDesc) {
        header("Location: ../frontend/role.php?nothingChanged");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_check_role_duplicate(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("si", $roleName, $roleID);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();
    $result->close();
    $stmt->close();
    if ($row['cnt'] > 0) {
        header("Location: ../frontend/role.php?duplicate");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_update_role(?, ?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("iss", $roleID, $roleName, $roleDesc);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/role.php?duplicate");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    $stmt->close();
    triggerSystemEvent('role', 'update', 'Data has been updated successfully.');
    header("Location: ../frontend/role.php?updated");
    exit();
}

if (isset($_POST['deleteRole'])) {
    $roleID = (int) $_POST['roleID'];

    date_default_timezone_set('Asia/Manila');
    $dateDeleted = date('Y-m-d');

    $stmt = $conn->prepare("CALL sp_delete_role(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("is", $roleID, $dateDeleted);
    $stmt->execute();
    $stmt->close();

    triggerSystemEvent('role', 'delete', 'Data has been deleted successfully.');
    header("Location: ../frontend/role.php?deleted");
    exit();
}
?>
