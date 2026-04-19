<?php
require_once 'database.php';
session_start();

if (isset($_POST['loginAuth'])) {
    $email = trim($_POST['email']);
    $password = $_POST['password'];

    $stmt = $conn->prepare("CALL sp_login_user(?)");
    if (!$stmt) {
        die("Prepare failed: Error " . $conn->errno . " - " . $conn->error . " (Check if stored procedures are imported)");
    }
    $stmt->bind_param("s", $email);
    try {
        $stmt->execute();
        $result = $stmt->get_result();
        $row = $result->fetch_assoc();
        $result->close();
        $stmt->close();
    } catch (mysqli_sql_exception $e) {
        die("Error: " . $e->getMessage());
    }

    if ($row && password_verify($password, $row['password'])) {
        $_SESSION['userID'] = $row['userID'];
        $_SESSION['fullName'] = $row['fullName'];
        header("Location: ../frontend/dashboard.php");
        exit();
    } else {
        header("Location: ../index.php?invalid");
        exit();
    }
}
?>
