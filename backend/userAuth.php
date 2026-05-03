<?php
require_once 'database.php';
require_once 'pusher.php';

if(isset($_POST['userAuth'])){
    $fullName = trim($_POST['fullName']);
    $username = trim($_POST['username']);
    $email = trim($_POST['email']);
    $password = '12345';
    $hashedPassword = password_hash($password, PASSWORD_DEFAULT);

    $stmt = $conn->prepare("CALL sp_check_user_duplicate(?, ?, ?, 0)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("sss", $fullName, $username, $email);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();
    $result->close();
    $stmt->close();

    if($row['cnt'] > 0){
        header("Location: ../frontend/user.php?allready");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_create_user(?, ?, ?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("ssss", $fullName, $username, $email, $hashedPassword);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/user.php?allready");
            exit();
        }
        die("Error: " . $e->getMessage());
    }

    $stmt->close();
    
    triggerSystemEvent('user', 'create', 'Data has been saved successfully.');

    header("Location: ../frontend/user.php?savedData");
    exit();
}

if(isset($_POST['updateUser'])){
    $userID = (int) $_POST['userID'];
    $fullName = trim($_POST['fullName']);
    $username = trim($_POST['username']);
    $email = trim($_POST['email']);

    $stmt = $conn->prepare("CALL sp_get_user(?)");
    $stmt->bind_param("i", $userID);
    $stmt->execute();
    $result = $stmt->get_result();
    $user = $result->fetch_assoc();
    $result->close();
    $stmt->close();

    if(!$user){
        header("Location: ../frontend/user.php");
        exit();
    }

    if($user['fullName'] === $fullName && $user['username'] === $username && $user['email'] === $email){
        header("Location: ../frontend/user.php?nothingChanged");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_check_user_duplicate(?, ?, ?, ?)");
    $stmt->bind_param("sssi", $fullName, $username, $email, $userID);
    $stmt->execute();
    $result = $stmt->get_result();
    $row = $result->fetch_assoc();    $result->close();
    $stmt->close();    
    if($row['cnt'] > 0){
        header("Location: ../frontend/user.php?duplicate");
        exit();
    }

    $stmt = $conn->prepare("CALL sp_update_user(?, ?, ?, ?)");
    $stmt->bind_param("isss", $userID, $fullName, $username, $email);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        if (strpos($e->getMessage(), 'Duplicate') !== false) {
            header("Location: ../frontend/user.php?duplicate");
            exit();
        }
        die("Error: " . $e->getMessage());
    }
    
    $stmt->close();

    triggerSystemEvent('user', 'update', 'Data has been updated successfully.');
    header("Location: ../frontend/user.php?updated");
    exit();
}

if(isset($_POST['deleteUser'])){
    $userID = (int) $_POST['userID'];

    date_default_timezone_set('Asia/Manila');
    $dateDeleted = date('Y-m-d');

    $stmt = $conn->prepare("CALL sp_delete_user(?, ?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error);
    }
    $stmt->bind_param("is", $userID, $dateDeleted);
    try {
        $stmt->execute();
    } catch (mysqli_sql_exception $e) {
        $stmt->close();
        die("Error: " . $e->getMessage());
    }
    $stmt->close();

    triggerSystemEvent('user', 'delete', 'Data has been deleted successfully.');

    header("Location: ../frontend/user.php?deleted");
    exit();
}
?>
