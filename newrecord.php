 	<?php

include 'db.php';

$id = $_POST['id'];
$school = $_POST['school'];
$yr = $_POST['yr'];
$sec = $_POST['sec'];
$sy=$_POST['sy'];
$tbca = $_POST['class'];
$rank = $_POST['rank'];
$subject = $_POST['subj'];
$una = $_POST['1st'];
$ikaduwa = $_POST['2nd'];
$ikatlo = $_POST['3rd'];
$ikaapat = $_POST['4th'];
$unit = $_POST['7th'];
$f = $_POST['final'];
$a = $_POST['action'];
$five = $_POST['5th'];
$six=$_POST['6th'];
$eight=$_POST['8th'];
$y=$_POST['y'];


$search_qry = mysqli_query($conn, "SELECT * from student_year_info left join student_info on student_year_info.STUDENT_ID = student_info.STUDENT_ID WHERE student_year_info.STUDENT_ID = '$id'AND YEAR ='$yr' ");
 $row = mysqli_fetch_assoc($search_qry);
$student = $row['FIRSTNAME'] .' '. $row['LASTNAME'];
$num_row = mysqli_num_rows($search_qry);
		if($num_row >= 1){
			echo "<script>
			alert('Student Year Record is already Exist!');
			 location.replace(document.referrer);
			</script>";
			
		}else{
			
		$sql= mysqli_query($conn,"INSERT INTO `student_year_info`(`STUDENT_ID`, `SCHOOL`, `YEAR`, `SECTION`, `SCHOOL_YEAR`,  `RANK`, `TO_BE_CLASSIFIED`,`SemYear`) 
		VALUES('$id','$school', '$yr', '$sec', '$sy', '$rank', '$tbca','$y') ");
			$last_id = mysqli_insert_id($conn);
			$sc= count($subject);
			mysqli_query($conn, "INSERT into history_log (transaction,user_id,date_added) 
		VALUES ('added record of $student','$user',NOW() )");


			for($w=0;$w < $sc;$w++){
				if($subject[$w] != ''){
				mysqli_query($conn,"INSERT INTO `total_grades_subjects`(`STUDENT_ID`, `SYI_ID`, `SUBJECT`, `Assignment`, `Tutorial`, `Practical`, `Attendance`, `UNITS`, `FINAL_GRADES`, `Grade`, `Grade_Point`, `Grade Score`, `Exam`) VALUES
				 ('$id', '$last_id', '$subject[$w]','$una[$w]','$ikaduwa[$w]','$ikatlo[$w]','$ikaapat[$w]','$unit[$w]','$f[$w]','$a[$w]','$eight[$w]','$six[$w]','$five[$w]')");
			}
			}

			$query = mysqli_query($conn,"SELECT *,SUM(UNITS) as unit, SUM(Grade_Point)as totalgp FROM total_grades_subjects WHERE SYI_ID = '$last_id' ");
			while($row=mysqli_fetch_assoc($query)){
			 $tgp=$row['totalgp'];
			 $ga = $tgp / $row['unit'];
			 mysqli_query($conn,"UPDATE student_year_info SET CGPA = '$ga',Total_Grade_Point='$tgp' WHERE SYI_ID = '".$row['SYI_ID']."' ");
			}
		  
			$query2 = mysqli_query($conn,"SELECT * FROM total_grades_subjects WHERE SYI_ID = '$last_id' ");
			while($row2=mysqli_fetch_assoc($query2)){
			 
			 $counts =  mysqli_num_rows($query2);
			 $query3 = mysqli_query($conn,"SELECT * FROM grade WHERE grade_id = '$yr'");
			 $row3=mysqli_fetch_assoc($query3);
			 $tbca2 = $row3['grade'];
			 
			 if($counts > 2){
			 mysqli_query($conn,"UPDATE student_year_info SET ACTION = 'Retained',TO_BE_CLASSIFIED='$tbca2' WHERE SYI_ID = '".$row2['SYI_ID']."' "); 
			 }
			 else{
			 mysqli_query($conn,"UPDATE student_year_info SET ACTION = 'Conditional(Promoted)',TO_BE_CLASSIFIED='$tbca2' WHERE SYI_ID = '".$row2['SYI_ID']."' "); 
			 }
			}

				header('location:rms.php?page=record&id='.$id);

		}
		mysqli_close($conn);
?>