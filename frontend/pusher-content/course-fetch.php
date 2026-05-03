<?php
require_once '../../backend/database.php';

$stmt = $conn->prepare("CALL sp_get_all_courses()");
if (!$stmt) {
    exit;
}
$stmt->execute();
$result = $stmt->get_result();

while ($row = mysqli_fetch_assoc($result)) {
    echo "<tr>";
    echo "<td>" . $row['courseName'] . "</td>";
    echo "<td>" . $row['courseDesc'] . "</td>";
    echo '<td>
        <div class="d-inline-flex gap-1">
            <button class="btn btn-sm btn-success" data-bs-toggle="modal" data-bs-target="#editCourseModal' . $row['courseID'] . '"><i class="bi bi-pencil-square me-1"></i>Edit</button>
            <button class="btn btn-sm btn-danger" data-bs-toggle="modal" data-bs-target="#deleteCourseModal' . $row['courseID'] . '"><i class="bi bi-trash me-1"></i>Delete</button>
        </div>
    </td>';
    include "../modal/courseModalAuth.php";
    echo "</tr>";
}
