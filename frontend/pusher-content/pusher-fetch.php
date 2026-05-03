<?php
require_once '../../backend/database.php'; //always do this in every page

                   $stmt = $conn->prepare("CALL sp_get_all_users()");
                   if ($stmt) {
                       $stmt->execute();
                       $result = $stmt->get_result();
                   } else {
                       die("Error calling procedure: " . $conn->error);
                   }
                   while($row = mysqli_fetch_assoc($result)){
                    echo "<tr>";
                    echo "<td>" . $row['fullName']. "</td>";
                    echo "<td>" . $row['username']. "</td>";
                    echo "<td>" . $row['email']. "</td>";
                    echo '<td>
                            <div class="d-inline-flex gap-1">
                                <button class="btn btn-sm btn-success" data-bs-toggle="modal" data-bs-target="#editUserModal' . $row['userID'] . '">
                                    <i class="bi bi-pencil-square me-1"></i>Edit
                                </button>
                                <button class="btn btn-sm btn-danger" data-bs-toggle="modal" data-bs-target="#deleteUserModal' . $row['userID'] . '">
                                    <i class="bi bi-trash me-1"></i>Delete
                                </button>
                            </div>
                    </td>';

        
                    include "../modal/userModalAuth.php";

                    echo "</tr>";
                   }
                   
                   ?>