<?php
include("db.php");
mysqli_select_db($conn,"grading_db");

if(isset($_GET['id'])){
    $id=$_GET['id'];
    $message="Are you sure to Delete!!!!!!!!!!!";
    echo "<script>";
    echo "var message = '$message';";
    echo "if(confirm(message)) {";
    echo "  window.location.href = 'delete.php?id=$id&confirm=true';";
    echo "} else {";
    echo "  window.location.href = 'http://localhost/grading/grading/rms.php?page=Students';";
    echo "}";
    echo "</script>";
}

if(isset($_GET['confirm']) && $_GET['confirm'] === 'true') {
    // Execute deletion query
    $id = $_GET['id'];
    mysqli_query($conn,"DELETE FROM student_info WHERE STUDENT_ID=$id");

    // Redirect back to the students page
    header("Location: http://localhost/grading/grading/rms.php?page=Students");
    exit;
}
?>