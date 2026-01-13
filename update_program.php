<?php 
include 'db.php';
$id = $_POST['id'];
$prog = $_POST['prog'];
$desc = $_POST['desc'];
$user = $_SESSION['ID'];

$sql = mysqli_query($conn,"UPDATE `program` SET `PROGRAM`='$prog',`DESCRIPTION`='$desc' WHERE `PROGRAM_ID`='$id'");
			echo "<script>
			alert('updated successfully');
			 location.replace(document.referrer);
			</script>";
//$sql = "UPDATE `program` SET `PROGRAM`='$prog',`DESCRIPTION`='$desc' WHERE `PROGRAM_ID`='$id'";
mysqli_query($conn, "INSERT into history_log (transaction,user_id,date_added) 
		VALUES ('updated $id in the curriculum list','$user',NOW() )");

//if (mysqli_query($conn, $sql)) {
	if($sql){
	header("location:".$_SERVER['HTTP_REFERER']);

} else {
    echo "Error updating record: " . mysqli_error($conn);
}

mysqli_close($conn);

 ?>