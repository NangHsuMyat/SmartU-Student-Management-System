<?php
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    include 'db.php';

    $id      = $_POST['id'];
    $user    = $_POST['user'];
    $pwd     =md5( $_POST['pwd']);
    $current = $_POST['admin'];

    $query = mysqli_query($conn, "SELECT * FROM user WHERE USER_ID = '$id'");
    $row   = mysqli_fetch_assoc($query);

    if (md5($current) == $row['PASSWORD']) { // or password_verify if hashed
        $sql = mysqli_query($conn, "UPDATE user SET USER = '$user', PASSWORD = '$pwd' WHERE USER_ID = '$id'");
        mysqli_query($conn,"INSERT INTO history_log (transaction,user_id,date_added)VALUES('logged in','$id',NOW()) ");
        if ($sql) {
            echo "<script>
                alert('Account updated successfully');
                location.replace(document.referrer);
            </script>";
        } else {
            echo "<script>alert('Update failed'); history.back();</script>";
        }
    } else {
        echo "<script>alert('Current password is incorrect'); history.back();</script>";
    }

    mysqli_close($conn);
}
?>
