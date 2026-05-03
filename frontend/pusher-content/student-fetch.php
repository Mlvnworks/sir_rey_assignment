<?php
require_once '../../backend/database.php';

$stmt = $conn->prepare("CALL sp_get_all_students()");
if (!$stmt) {
    exit;
}
$stmt->execute();
$result = $stmt->get_result();

while ($row = mysqli_fetch_assoc($result)) {
    echo "<tr>";
    echo "<td>" . $row['studentNo'] . "</td>";
    echo "<td>" . $row['fullName'] . "</td>";
    echo "<td>" . $row['email'] . "</td>";
    echo "<td>" . $row['yearLevel'] . "</td>";
    echo '<td>
        <div class="d-inline-flex gap-1">
            <button class="btn btn-sm btn-success" data-bs-toggle="modal" data-bs-target="#editStudentModal' . $row['studentID'] . '"><i class="bi bi-pencil-square me-1"></i>Edit</button>
            <button class="btn btn-sm btn-danger" data-bs-toggle="modal" data-bs-target="#deleteStudentModal' . $row['studentID'] . '"><i class="bi bi-trash me-1"></i>Delete</button>
        </div>
    </td>';
    include "../modal/studentModalAuth.php";
    echo "</tr>";
}
