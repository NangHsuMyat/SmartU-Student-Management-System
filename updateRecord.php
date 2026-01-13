
 <?php
 if($_POST['id'] && $_POST['request'])
 {



  ?>

   
    <div class="col-md-12">

   <?php
    include 'db.php';
    $req=$_POST['request'];
    $id = $_POST['id'];
    $sql = mysqli_query($conn, "SELECT * FROM student_year_info WHERE STUDENT_ID = '$id'");
    while ($row = mysqli_fetch_assoc($sql)) {
        // Debugging: Print out grade from student_year_info
        // echo "Grade: " . $row['Grade'] . "<br>";
        $syi = $row['SYI_ID'];
        $sql1 = mysqli_query($conn, "SELECT * FROM student_info WHERE STUDENT_ID = '$id'");
        while ($row1 = mysqli_fetch_assoc($sql1)) {
            $program_id = $row1['PROGRAM'];
            $sql3 = mysqli_query($conn, "SELECT * FROM program WHERE PROGRAM_ID = '$program_id'");
            $row2 = mysqli_fetch_assoc($sql3);
            if($row2 = mysqli_fetch_assoc($sql3))
            while ($row2 = mysqli_fetch_assoc($sql3)) {
?>
                <div id="fetch-feild">
                    <div class="col-md-12">
                      <label style="font-size:6" for="">University</label>
                      <input type="text" style="width:300px;text-align:center" value="<?php echo isset($row["SCHOOL"]) ? $row["SCHOOL"] : ''; ?>" disabled>

                      <label style="font-size:6" for="">Semester</label>
                      <input type="text" style="width:300px;text-align:center" value="<?php echo $row2["PROGRAM"].' '. $row["Grade"] ; ?>" disabled>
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


                <div class="col-xs-9" style="width:1000px">

<div class="row">
  <div class="col-xs-4 text-center" style="height:53px;width:150px;border:1px solid black;padding-right:1px">
  <br>
    <label for="" style="font-size:6">Subjects</label>
    <br>
  </div>
  <div class="col-xs-4" style="height:53px;border:1px solid black;width:300px">
  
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

<!-- <div class="col-xs-1 text-center" style="border:1px solid black;height:20px; padding-left: 2px;text-align:center;font-size:12px;width:100px">
<?php echo isset($row2['PASSED_FAILED']) ? $row2['PASSED_FAILED'] : ''; ?>
</div> -->
<br><br><br><br>

<?php
}
}

 ?>


</div>
</div>
   
       
    <!-- <div class="col-xs-3">  
    <br><br>
  <div class="row">
     <label style="font-size:10px" for="">Has advance unit in</label>
        <input type="text" name="au" style="width:162px;text-align:center" value="<?php echo $row['ADVANCE_UNIT'] ?>" >
   </div>
   <div class="row">
   <br><br>
     <label style="font-size:10px" for="">lacks unit in</label>
        <input type="text" name="lu" style="width:200px;text-align:center" value="<?php echo $row['LACK_UNIT'] ?>" >
        <br><br>
     <label style="font-size:10px" for="">To be classified as</label>
        <input type="text" name="class" style="width:170px;text-align:center" value="<?php echo $row['TO_BE_CLASSIFIED'] ?>" >
        <br><br>
     <label style="font-size:10px" for="">Total Number of<br>years in school to date</label>
        <input type="text"  style="width:145px;text-align:center" value="<?php echo $row['TOTAL_NO_OF_YEAR'] ?>" >
        <br><br>
     <label style="font-size:10px" for="">Adviser:</label>
        <input type="text" name="adviser" style="width:220px;text-align:center" 
        value="<?php echo $row['name'] ?>" >
        <br><br>
     <label style="font-size:10px" for="">Rank:</label>
        <input type="text" name="rank" style="width:232px;text-align:center" value="<?php echo $row['RANK'] ?>" >
         <br><br>
       <label style="font-size:10px" for="stats">Action</label>
         <select style="width:232px;text-align:center; border: 0;outline: 0;background: transparent;border-bottom:1px solid black;" type="text" name="stats" id ="stats" >
         <option><?php echo $row['ACTION'] ?></option>
         <option>Promoted</option>
         <option>Conditional(Promoted)</option>
         <option>Retained</option>
         </select>
         -->

        <!-- <a id="new_add" class="btn btn-info"><i class="fa fa-plus"></i>Add row</a>
   </div>
    </div> -->


    <div class="col-xs-12">
      <!-- <table class="table" style="width:940px" >
       
          <tr>
            <th style="font-size:10px;text-align:center;width:130px">Months</td>
            <th style="font-size:10px;text-align:center;width:50px">Jun</td>
            <th style="font-size:10px;text-align:center;width:50px">Jul</td>
            <th style="font-size:10px;text-align:center;width:50px">Aug</td>
            <th style="font-size:10px;text-align:center;width:50px">Sept</td>
            <th style="font-size:10px;text-align:center;width:50px">Oct</td>
            <th style="font-size:10px;text-align:center;width:50px">Nov</td>
            <th style="font-size:10px;text-align:center;width:50px">Dec</td>
            <th style="font-size:10px;text-align:center;width:50px">Jan</td>
            <th style="font-size:10px;text-align:center;width:50px">Feb</td>
            <th style="font-size:10px;text-align:center;width:50px">March</td>
            <th style="font-size:10px;text-align:center;width:50px">April</td>
            <th style="font-size:10px;text-align:center;width:50px">May</td>
            <th style="font-size:10px;text-align:center;width:130px">Total</td>
          </tr>
          <tr>
            <td style="font-size:10px;text-align:center;width:130px">Days of School</td>
            <?php
            $atten= mysqli_query($conn, "SELECT * FROM attendance where SYI_ID = '$syi' order by ATT_ID ");
            while($att=mysqli_fetch_assoc($atten)){



             ?>
            <td style="font-size:10px;text-align:center;width:50px">
            <input  type="hidden" name="att_id[]" value="<?php echo $att['ATT_ID'] ?>" >
            <input style="border-bottom:0px;width:30px" class="dc" type="text" name="dc[]" value="<?php echo $att['DAYS_OF_CLASSES'] ?>" >
             </td>
            <?php } ?>
            
            <td style="font-size:10px;text-align:center;width:130px">
            <input id="tdc" type="text" name="Tdc" style="text-align:center;width:100px;border-bottom:0px">
           </td>
          </tr>
          <tr>
            <td style="font-size:10px;text-align:center;width:130px">Days Present</td>
            <?php
            $atten2= mysqli_query($conn, "SELECT * FROM attendance where SYI_ID = '$syi' order by ATT_ID ");
            while($att2=mysqli_fetch_assoc($atten2)){



             ?>
            <td style="font-size:10px;text-align:center;width:50px">
          
            <input  type="hidden" name="att_d[]" value="<?php echo $att2['ATT_ID'] ?>" >
              <input style="border-bottom:0px;width:30px" class="p" type="text" name="pp[]" value="<?php echo $att2['DAYS_PRESENT'] ?>" >
            </td>
           <?php } ?>
            <td style="font-size:10px;text-align:center;width:130px">
              <input type="text" id="tp" name="Tp" style="text-align:center;width:100px;border-bottom:0px" >
            </td>
          </tr>
        
      </table> -->

      <!-- <button type="submit" class="btn btn-success">Update</button>
            </div>
    </div>
       </div>
    </div>
 </div> -->
    </div>

    <br>

    



        <?php

  }  
}
}}
else{
  echo "<br><br><br>";
  echo "<h3>This student does not have record in selected grade.</h3>";
}
mysqli_close($conn);


     ?> 
     <script>
      $(document).ready(function() {
    
    calculateSum();
     calculateAVE();
     acts();


    $(".dc").on("keydown keyup", function() {
        calculateSum();
    });
    $(".p").on("keydown keyup", function() {
        calculateAVE();
    });
    $("#action").on("keydown keyup", function() {
        acts();
    });
});

function calculateSum() {
    var sum = 0;
    //iterate through each textboxes and add the values
    $(".dc").each(function() {
        //add only if the value is number
        if (!isNaN(this.value) && this.value.length != 0) {
            sum += parseFloat(this.value);
            ;
        }
        else if (this.value.length != 0){
            $(this).css("background-color", "red");
        }
    });
 
  $("input#tdc").val(sum.toFixed(2));
}

function calculateSum2($i) {
    var sum = 0,
    i = $i;
    //iterate through each textboxes and add the values
    $(".grade"+ i).each(function() {
        //add only if the value is number
        if (!isNaN(this.value) && this.value.length != 0) {
            sum += parseFloat(this.value);
            $(this).css("background-color", "white");
        }
        else if (this.value.length != 0){
            $(this).css("background-color", "rgba(255, 0, 0, 0.49)");
        }
        if(this.value >60){
          $(this).css("background-color", "rgba(255, 0, 0, 0.49)");
        }else{
            $(this).css("background-color", "white");
          
        }
        if(sum >= 90 && sum<=100){
  $("input#action"+ i).val("A+");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("12");
 }
 else if(sum >= 80 && sum<=89){
  $("input#action"+ i).val("A");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("12");
 }
 else if(sum>=75 && sum<=79){
  $("input#action"+ i).val("A-");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("10");
 }
 else if(sum>=70&&sum<=74){
  $("input#action"+ i).val("B+");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("9");
 }
 else if(sum>=65&&sum<=69){
  $("input#action"+ i).val("B");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("8");
 }
 else if(sum>=60&&sum<=64){
  $("input#action"+ i).val("B-");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("7");
 }
 else if(sum>=55&&sum<=59){
  $("input#action"+ i).val("C+");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("6");
 }
 else if(sum>=50&&sum<=54){
  $("input#action"+ i).val("C");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("5");
 }
 else if(sum>=40&&sum<=49){
  $("input#action"+ i).val("D");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("4");
 }
 else if(sum>=0&&sum<=39){
  $("input#action"+ i).val("F");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("3");
 }
 else if(sum >101){
  $("input#action"+ i).val("Error");
  $("input#6th"+ i).val("Error");
  $("input#8th"+ i).val("Error");
 }
 else{
  $("input#action"+ i).val("Error");
  $("input#6th"+ i).val("Error");
  $("input#8th"+ i).val("Error");

 }
    });
 
  $("input#fin"+i).val(sum.toFixed(2));
}



function calculateSum3($i) {
    var sum = 0,
    i = $i;
    //iterate through each textboxes and add the values
    $(".grade"+ i).each(function() {
        //add only if the value is number
        if (!isNaN(this.value) && this.value.length != 0) {
            sum += parseFloat(this.value);
            $(this).css("background-color", "white");
        }
        else if (this.value.length != 0){
            $(this).css("background-color", "rgba(255, 0, 0, 0.49)");
        }
        if(this.value > 10){
          $(this).css("background-color", "rgba(255, 0, 0, 0.49)");
        }else{
            $(this).css("background-color", "white");
          
        }
        
    });
    if(sum >= 90 && sum<=100){
  $("input#action"+ i).val("A+");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("12");
 }
 else if(sum >= 80 && sum<=89){
  $("input#action"+ i).val("A");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("12");
 }
 else if(sum>=75 && sum<=79){
  $("input#action"+ i).val("A-");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("10");
 }
 else if(sum>=70&&sum<=74){
  $("input#action"+ i).val("B+");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("9");
 }
 else if(sum>=65&&sum<=69){
  $("input#action"+ i).val("B");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("8");
 }
 else if(sum>=60&&sum<=64){
  $("input#action"+ i).val("B-");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("7");
 }
 else if(sum>=55&&sum<=59){
  $("input#action"+ i).val("C+");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("6");
 }
 else if(sum>=50&&sum<=54){
  $("input#action"+ i).val("C");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("5");
 }
 else if(sum>=40&&sum<=49){
  $("input#action"+ i).val("D");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("4");
 }
 else if(sum>=0&&sum<=39){
  $("input#action"+ i).val("F");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("3");
 }
 else if(sum >101){
  $("input#action"+ i).val("Error");
  $("input#6th"+ i).val("Error");
  $("input#8th"+ i).val("Error");
 }
 else{
  $("input#action"+ i).val("Error");
  $("input#6th"+ i).val("Error");
  $("input#8th"+ i).val("Error");

 }
  $("input#fin"+i).val(sum.toFixed(2));
}
function calculateSum4($i) {
    var sum = 0,
    i = $i;
    //iterate through each textboxes and add the values
    $(".grade"+ i).each(function() {
        //add only if the value is number
        if (!isNaN(this.value) && this.value.length != 0) {
            sum *= parseFloat(this.value);
            $(this).css("background-color", "white");
        }
        else if (this.value.length != 0){
            $(this).css("background-color", "rgba(255, 0, 0, 0.49)");
        }
        
        
         if(this.value >= 4){
          $(this).css("background-color", "rgba(255, 0, 0, 0.49)");
        }
        
        else{
            $(this).css("background-color", "white");
          
        }
        
    });
  }


function calculateTotal($i) {
    // Call both functions with the same parameter
    calculateSum2($i);
    calculateSum3($i);
    i=$i;
    // Get the values calculated by each function
    var sum2 = parseFloat($("input#fin2" + i).val()); // Assuming the result of calculateSum2 is stored in an input field with id "fin2"
    var sum3 = parseFloat($("input#fin3" + i).val()); // Assuming the result of calculateSum3 is stored in an input field with id "fin3"
    // if (sum2 >=100) {
    //   //sum2 += parseFloat(this.value)* "0.6";
    //     sum2 = 60; // Set it to 60 as per your requirement
    // }
    // Calculate the total sum
    var sum = sum2 + sum3;

    // Assign grades based on the total sum if needed
    // ...

    // Assign grades based on the total sum if needed
    if(sum >= 90 && sum<=100){
  $("input#action"+ i).val("A+");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("12");
 }
 else if(sum >= 80 && sum<=89){
  $("input#action"+ i).val("A");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("12");
 }
 else if(sum>=75 && sum<=79){
  $("input#action"+ i).val("A-");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("10");
 }
 else if(sum>=70&&sum<=74){
  $("input#action"+ i).val("B+");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("9");
 }
 else if(sum>=65&&sum<=69){
  $("input#action"+ i).val("B");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("8");
 }
 else if(sum>=60&&sum<=64){
  $("input#action"+ i).val("B-");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("7");
 }
 else if(sum>=55&&sum<=59){
  $("input#action"+ i).val("C+");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("6");
 }
 else if(sum>=50&&sum<=54){
  $("input#action"+ i).val("C");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("5");
 }
 else if(sum>=40&&sum<=49){
  $("input#action"+ i).val("D");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("4");
 }
 else if(sum>=0&&sum<=39){
  $("input#action"+ i).val("F");
  $("input#6th"+ i).val("4");
  $("input#8th"+ i).val("3");
 }
 else if(sum >101){
  $("input#action"+ i).val("Error");
  $("input#6th"+ i).val("Error");
  $("input#8th"+ i).val("Error");
 }
 else{
  $("input#action"+ i).val("Error");
  $("input#6th"+ i).val("Error");
  $("input#8th"+ i).val("Error");

 }
    // You can perform other actions with the total sum here
}


function calculateAVE() {
    var sum = 0;
    //iterate through each textboxes and add the values
    $("input.p").each(function() {
        //add only if the value is number
        if (!isNaN(this.value) && this.value.length != 0) {
            sum += parseFloat(this.value) ;
            ;
        }
        else if (this.value.length != 0){
            $(this).css("background-color", "red");
        }
    });
 
  $("input#tp").val(sum.toFixed(2));
}
function acts($i){
  var i = $i;
 $("input#action"+i).each(function() {
        //add only if the value is number
        if (!isNaN(this.value) && this.value == 'FAILED') {
             $("input#stats").val('Retained');
        }
        else{
           $("input#stats").val('Promoted');
        }
    });
  
 }

    </script>