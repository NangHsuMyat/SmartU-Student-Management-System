
<?php 
session_start();

?>
    <script src="assets/js/ie-emulation-modes-warning.js"></script>

    <script type="text/javascript">
      function getParameterByName(name, url) {
    if (!url) {
      url = window.location.href;
    }
    name = name.replace(/[\[\]]/g, "\\$&");
    var regex = new RegExp("[?&]" + name + "(=([^&#]*)|&|#|$)"),
        results = regex.exec(url);
    if (!results) return null;
    if (!results[2]) return '';
    return decodeURIComponent(results[2].replace(/\+/g, " "));
}
    </script>
   <script type="text/javascript">


$(document).ready(function()
{

    $('#fetch').on('change',function()
    {
        var value = $(this).val();
        var id = getParameterByName('id');
        var val = 'id='+ encodeURIComponent(id) + '&request='+ encodeURIComponent(value);
        
        
            $.ajax({
                type:'POST',
                url:'updateRecord.php?prog=<?php echo $_GET["prog"] ?>',
                data:val, 
                beforeSend:function()
{
 $("#fetch-feild").html('Working on Please wait ..');
},
success:function(data)
{
   $("#fetch-feild").html(data);
},
                
            }); 
        
    });
    
});
</script>

    <style>
      input {
        border: 0;
        outline: 0;
        background: transparent;
        border-bottom: 1px solid black;
    }
    table, th, td {
    border: 1px solid black;
    border-collapse: collapse;
}

    </style>
 
    <?php
    include 'db.php';
    $id = $_GET['id'];
    $sql=  mysqli_query($conn, "SELECT * FROM student_info where STUDENT_ID = '$id' ");
    while($row = mysqli_fetch_assoc($sql)) {


    ?>

          <h1 class="page-header"><?php echo $row['FIRSTNAME'] . ' ' . $row['MIDDLENAME']. ' ' . $row['LASTNAME'] ?></h1>
          <?php
    } mysqli_close($conn);
      ?>
      <div class="col-md-5">
      <div class="form-inline">
      <div class="form-group">
     
    <?php 
    include 'db.php';
    // $query=mysqli_query($conn,"SELECT * FROM grade Order by grade_id");
    // while($row=mysqli_fetch_assoc($query)){
    // ?>
     <!-- <option value="<?php echo $row['grade_id'] ?>"><?php echo $row['grade'] ?> </option> -->
     <?php   ?>
      <!-- </select> -->
    </div>
    </div>
    </div>
    <div class="col-md-7 text-right">
    <?php $query = mysqli_query($conn,"SELECT school_year FROM school_year where status='Yes'");
    
    while($sy = mysqli_fetch_assoc($query)){ ?>
      <a class='btn btn-success' href='rms.php?page=addrecord&id=<?php echo $_GET['id'] ?>&sy=<?php echo $sy['school_year'] ?>&prog=<?php echo $_GET['prog'] ?>'><i class="fa fa-plus"> Add Record</i></a>
      <?php
    } ?>
    </div>
    <br>
    <br>
    <input type="text" style="width:100%;text-align:center"  disabled>
    <br>
    <br>
 
    <?php
    include 'db.php';
    $id = $_GET['id'];

    // Debugging: Print out the ID
    // echo "Student ID: $id<br>";

    $sql = mysqli_query($conn, "SELECT * FROM student_year_info WHERE STUDENT_ID = '$id'");
    while ($row = mysqli_fetch_assoc($sql)) {
        // Debugging: Print out grade from student_year_info
        // echo "Grade: " . $row['Grade'] . "<br>";
        $syi = $row['SYI_ID'];
        $sql1 = mysqli_query($conn, "SELECT * FROM student_info WHERE STUDENT_ID = '$id'");
        while ($row1 = mysqli_fetch_assoc($sql1)) {
            $program_id = $row1['PROGRAM'];
            $sql3 = mysqli_query($conn, "SELECT program.PROGRAM 
                             FROM student_info 
                             JOIN program ON student_info.PROGRAM = program.PROGRAM_ID 
                             WHERE STUDENT_ID = '$id'");
 
            while ($row2 = mysqli_fetch_assoc($sql3)) {
              $gradeValue = $row2 ? $row2['PROGRAM'] : '';
              $getNumber=explode(' ', $gradeValue)[0];
              $Year=$getNumber;
              if($getNumber=='1'){
                $Year='First Year';
              }
               if($getNumber=='2'){
                $Year='Second Year';
              }
               if($getNumber=='3'){
                $Year='Third Year';
              }
               if($getNumber=='4'){
                $Year='Fourth Year';
              }
               if($getNumber=='5'){
                $Year='Fifth Year';
              }
?>

                <div id="fetch-feild">
                    <div class="col-md-12">
                      <label style="font-size:6" for="">University</label>
                      <input type="text" style="width:300px;text-align:center" value="<?php echo isset($row["SCHOOL"]) ? $row["SCHOOL"] : ''; ?>" disabled>

                      <label style="font-size:6" for="">Year</label>
                      <input type="text" style="width:300px;text-align:center" value="<?php echo $row["SemYear"] ?>" disabled>
                        <label style="font-size:6" for="">Section</label>
                        <input type="text" style="width:80px;text-align:center" value="<?php echo $row["SECTION"] ?>" disabled><br>  
                        <label style="font-size:6" for="">School Year</label>
                        <input type="text" style="width:150px;text-align:center" value="<?php echo $row["SCHOOL_YEAR"] ?>" disabled>
                       <label style="font-size:6" for="">Rank:</label>
                    <input type="text" style="width:80px;text-align:center" value="<?php echo $row['RANK'] ?>" disabled>
                    <label style="font-size:6" for="">Total Grade Point:</label>
                    <input type="text" style="width:175px;text-align:center" value="<?php echo $row['Total_Grade_Point'] ?>" disabled>
                    <label style="font-size:6" for="">Comulative GPA:</label>
                    <input type="text" style="width:175px;text-align:center" value="<?php echo $row['CGPA'] ?>" disabled>
                    
                        <br><br><br>
                    </div>
                </div>


        <div class="col-xs-9 text-center" style="width:1000px;">

        <div class="row">
          <div class="col-xs-4 " style="height:53px;width:150px;border:1px solid black;padding-right:1px;">
          <br>
            <label for="" style="font-size:6">Subjects</label>
            <br>
          </div>
          <div class="col-xs-4" style="height:53px;border:1px solid black;width:300px;">
          
            <label for="" style="font-size:6;text-align:center;width:300px;border-bottom:1px solid black">Periodic Rating</label>
            <br>
            <label for="" style="font-size:6;width:43px;border-right:1px solid black;text-align:center">Assig</label>
            <label for="" style="font-size:6;width:52px;border-right:1px solid black;text-align:center">Tuto</label>
            <label for="" style="font-size:6;width:52px;border-right:1px solid black;text-align:center">Partic</label>
            <label for="" style="font-size:6;width:52px;border-right:1px solid black;text-align:center">Attent</label>
            
            <label for="" style="font-size:6;width:30px;;text-align:center">Exam</label>
          </div>
          <div class="col-xs-1 text-center" style="height:53px;border:1px solid black">
          <br>
            <label for="" style="font-size:6">Final</label>
            <br>
          </div>
          <div class="col-xs-1 text-center" style="height:53px;border:1px solid black">
          <br>
            <label for="" style="font-size:6">Grade</label>
            <br>
          </div>
          <div class="col-xs-1 text-center" style="height:53px;border:1px solid black">
          <br>
            <label for="" style="font-size:6">Units</label>
            <br>
          </div>
          <div class="col-xs-1 text-center" style="height:53px;border:1px solid black">
          
            <label for="" style="font-size:6">Grade Score</label>
            
          </div>
          <div class="col-xs-1 text-center" style="height:53px;border:1px solid black">
          
            <label for="" style="font-size:6">Grade Point</label>
            
          </div>
 </div>  

        <div class="row" >
   <?php     $sql2=  mysqli_query($conn, "SELECT * FROM total_grades_subjects where SYI_ID = '$syi' order by SUBJECT ");
    while($row2 = mysqli_fetch_assoc($sql2)){
      $subj =  $row2['SUBJECT'];

         $sql3=  mysqli_query($conn, "SELECT * FROM subjects where SUBJECT_ID = '$subj' ");
    while($row3 = mysqli_fetch_assoc($sql3)){


      ?>
          <div class="col-xs-4" style="border:1px solid black;width:150px;height:20px">
           <?php
           if($row3['SUBJECT'] == "     *Music"){
            echo "&nbsp&nbsp&nbsp&nbsp&nbsp".$row3['SUBJECT'];}
            elseif($row3['SUBJECT'] == "     *Arts"){
              echo "&nbsp&nbsp&nbsp&nbsp&nbsp".$row3['SUBJECT'];
            }
            elseif($row3['SUBJECT'] == "     *Physical Education"){
              echo "&nbsp&nbsp&nbsp&nbsp&nbsp".$row3['SUBJECT'];
            }
            elseif($row3['SUBJECT'] == "     *Health"){
              echo "&nbsp&nbsp&nbsp&nbsp&nbsp".$row3['SUBJECT'];
            }
            else{
              echo $row3['SUBJECT'];

            }
            
            ?>
          </div>
          

          <div class="col-xs-4" style="border:1px solid black;width:59px;height:20px;font-size:12px;    padding-left: 5px;">
           <?php echo $row2['Assignment'] ?>
        </div> 
        <div class="col-xs-4" style="border:1px solid black;width:56px;height:20px;font-size:12px;    padding-left: 5px;">
         <?php echo $row2['Tutorial'] ?>
        </div> 
        <div class="col-xs-4" style="border:1px solid black;width:56px;height:20px;font-size:12px;    padding-left: 5px;">
         <?php echo $row2['Practical'] ?>
        </div> 
        <div class="col-xs-4" style="border:1px solid black;width:60px;height:20px;font-size:12px;    padding-left: 5px;">
         <?php echo $row2['Attendance'] ?>
        </div>   
        <div class="col-xs-4" style="border:1px solid black;width:69px;height:20px;font-size:12px;    padding-left: 5px;">
         <?php echo $row2['Exam'] ?>
        </div>    
        <div class="col-xs-1 text-center" style="font-size:12px;border:1px solid black;height:20px;padding-left:1px">
           <?php echo $row2['FINAL_GRADES'] ?>
        </div>
        <div class="col-xs-1 text-center" style="border:1px solid black;height:20px">
          <?php echo $row2['Grade'] ?>
        </div>
        <div class="col-xs-1 text-center" style="border:1px solid black;height:20px">
    <?php echo isset($row2['Units']) ? $row2['Units'] : '3'; ?>
</div>
<div class="col-xs-1 text-center" style="border:1px solid black;height:20px">
    <?php echo isset($row2['Grade Score']) ? $row2['Grade Score'] : ''; ?>
</div>
<div class="col-xs-1 text-center" style="border:1px solid black;height:20px">
    <?php echo isset($row2['Grade_Point']) ? $row2['Grade_Point'] : ''; ?>
</div>




        <?php
      }
    }
    
         ?>
    

   </div>
    </div>
      
     <br>
     <input type="text" style="width:100%;text-align:center"  disabled>
    <br>
    <br>
        <?php

  }  
}
}
mysqli_close($conn);

     ?>  


    
   

    

