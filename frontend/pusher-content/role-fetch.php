<?php
require_once '../../backend/database.php';

$stmt = $conn->prepare("CALL sp_get_all_roles()");
if (!$stmt) {
    exit;
}
$stmt->execute();
$result = $stmt->get_result();

while ($row = mysqli_fetch_assoc($result)) {
    echo "<tr>";
    echo "<td>" . $row['roleName'] . "</td>";
    echo "<td>" . $row['roleDesc'] . "</td>";
    echo '<td>
        <div class="d-inline-flex gap-1">
            <button class="btn btn-sm btn-success" data-bs-toggle="modal" data-bs-target="#editRoleModal' . $row['roleID'] . '"><i class="bi bi-pencil-square me-1"></i>Edit</button>
            <button class="btn btn-sm btn-danger" data-bs-toggle="modal" data-bs-target="#deleteRoleModal' . $row['roleID'] . '"><i class="bi bi-trash me-1"></i>Delete</button>
        </div>
    </td>';
    include "../modal/roleModalAuth.php";
    echo "</tr>";
}
