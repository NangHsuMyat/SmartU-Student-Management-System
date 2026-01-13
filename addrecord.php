<style>
  #save{
    margin-left:400px;
  }
</style>

<!--$("#rowws").clone().appendTo("#table-body").show();-->
<script>
      $(document).ready(function(){

          $("#rowwss").hide();

          if($('#yr').val() == '1'){
            $('#class').val('1CST(first sem)');
          }else if($('#yr').val() == '2'){
            $('#class').val('1CST(second sem)');
          }else if($('#yr').val() == '3'){
            $('#class').val('2CS(first sem)');
          }else if($('#yr').val() == '4'){
            $('#class').val('2CS(second sem)');
          }else if($('#yr').val() == '5'){
            $('#class').val('2CT(first sem)');
          }else if($('#yr').val() == '6'){
            $('#class').val('2CT(second sem)');
          }else if($('#yr').val() == '7'){
            $('#class').val('3CS(first sem)');
          }else if($('#yr').val() == '8'){
            $('#class').val('3CS(second sem)');
          }else if($('#yr').val() == '9'){
            $('#class').val('3CT(first sem)');
          }else if($('#yr').val() == '10'){
            $('#class').val('3CT(second sem)');
          };
    
});
      function newrow($i){

        var data, i = $i +1;
        data = '<tr id="rowws" class="'+i+'">'+
           '<td style="width:50px;text-align:center;height:30px;font-size:12px">'+
             '<select name="subj[]" onchange="newrow('+i+')">'+
             '<option></option>'+
             ' <?php
                           include 'db.php';
                           $sql = mysqli_query($conn, " SELECT * from subjects where `FOR`='All' OR `FOR`= '".$_GET['prog']."' ");
              while($row=mysqli_fetch_assoc($sql)){
                             $id = $row['SUBJECT_ID'];
                             $subj = $row['SUBJECT'];
             ?>'+
                '<option value="<?php echo $id ?>"><?php echo $subj ?> </option>'+
                '<?php
                              }
                              mysqli_close($conn);
                              ?>'+
            '</select> </td>'+
            '<td style="width:50px;text-align:center;height:30px;font-size:12px">'+
             '<input style="width:50px" class="7th'+i+'" onkeyup="calculateSum4('+i+')" onkeydown="calculateSum4('+i+')" type="text" name="7th[]"></td>'+
             
             '<td style="width:50px;text-align:center;height:30px;font-size:12px">'+
             '<input style="width:50px" class="grade'+i+'" onkeyup="calculateSum2('+i+')" onkeydown="calculateSum2('+i+')" type="text" name="1st[]"></td><td style="width:50px;text-align:center;height:30px;font-size:12px">'+
            ' <input style="width:50px" class="grade'+i+'" onkeyup="calculateSum2('+i+')" onkeydown="calculateSum2('+i+')" type="text" name="2nd[]"></td><td style="width:50px;text-align:center;height:30px;font-size:12px">'+
             '<input style="width:50px" class="grade'+i+'" onkeyup="calculateSum2('+i+'>)" onkeydown="calculateSum2('+i+')" type="text" name="3rd[]"></td>'+
             '<td style="width:50px;text-align:center;height:30px;font-size:12px">'+
             '<input style="width:50px" class="grade'+i+'" onkeyup="calculateSum2('+i+')" onkeydown="calculateSum2('+i+')" type="text" name="4th[]"></td>'+
             '<td style="width:50px;text-align:center;height:30px;font-size:12px">'+
             '<input style="width:50px" class="grade'+i+'" onkeyup="calculateSum2('+i+')" onkeydown="calculateSum2('+i+')" type="text" name="5th[]"></td>'+
             
             
             '<td style="width:60px;text-align:center;height:30px;font-size:12px">'+
            '<input style="width:50px;text-align:center" id="fin'+i+'" type="number" name="final[]" readonly=""></td>'+
            '<td style="width:60px;text-align:center;height:30px;font-size:12px">'+
              '<input type="text" name="action[]" id="action'+i+'" style="text-align:center" readonly="" >'+

              '</td>'+
              '<td style="width:60px;text-align:center;height:30px;font-size:12px">'+
              '<input type="text" name="6th[]" id="6th'+i+'" style="text-align:center" readonly="" >'+

              '</td>'+'<td style="width:60px;text-align:center;height:30px;font-size:12px">'+
              '<input type="text" name="8th[]" id="8th'+i+'" style="text-align:center" readonly="" >'+

              '</td>'+
             ' <td><a onclick="remtrr('+i+')"  id="remtr">X</a></td>'+
              '</tr>';

              $("#table-body").append(data);
      }
      function adds(){

      }
      function remtrr($i){
        var i = $i;
       $("."+ i).remove();
      }
    </script>
  
    <?php
    include 'db.php';


    $sql=  mysqli_query($conn, "SELECT * FROM student_info where STUDENT_ID = '".$_GET['id']."' ");
    while($row = mysqli_fetch_assoc($sql)) {


    ?>

          <h1 class="page-header"><?php echo $row['FIRSTNAME'] . ' ' . $row['MIDDLENAME']. ' ' . $row['LASTNAME'] ?></h1>
          
          <?php
    } mysqli_close($conn);
      ?>
<table>

           <tr id="rowwss">
           <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <select name="subj[]">

             <?php
              include 'db.php';
              $sql = mysqli_query($conn, " SELECT * from subjects where `FOR` ='All' ");
              while($row=mysqli_fetch_assoc($sql)){
                $id = $row['SUBJECT_ID'];
                $subj = $row['SUBJECT'];
?>
                <option value="<?php echo $id ?>"><?php echo $subj ?> </option>
                <?php
              }
              mysqli_close($conn);
              ?>

            </select> </td>
            <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade" type="text" name="7th[]"></td>
             <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade" type="text" name="1st[]"></td><td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade" type="text" name="2nd[]"></td><td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade" type="text" name="3rd[]"></td>
             <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade" type="text" name="4th[]"></td>
             <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade" type="text" name="5th[]"></td>
             <td style="width:60px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" id="fin" type="text" name="final[]" readonly=""></td>
             
             <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:60px" class="grade" type="text" name="6th[]"></td>
             
             <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade" type="text" name="8th[]"></td>
             <td style="width:60px;text-align:center;height:30px;font-size:12px">
              <select name="action" id="">
               <option value="Passed">Passed</option>
               <option value="Failed">Failed</option>
             </select></td>
          </tr>
          </table>


     <form action="newrecord.php" method="post">
     <input name="id" type="hidden" value="<?php echo $_GET["id"] ?>">
     <div class="col-md-6">
       <div class="row">
       <label class="col-md-4 te" for="school">University</label>
       <div class="col-md-6">
         <input type="text" name="school" class="form-control" id ="school" value="" required>
       </div>
       </div>
       <br>
       
       <div class="row">
       <label class="col-md-4 te" for="yr">Grade</label>
       <div class="col-md-6">
      <?php 
       include 'db.php';
       $id = $_GET['id'];
      $query = mysqli_query($conn, "SELECT program.PROGRAM 
                             FROM student_info 
                             JOIN program ON student_info.PROGRAM = program.PROGRAM_ID 
                             WHERE STUDENT_ID = '$id'");

       $row1=mysqli_fetch_assoc($query);
       $gradeValue = $row1 ? $row1['PROGRAM'] : '';
      
       ?>
       <input type="text" name="yr" class="form-control" id ="yr" value="<?php echo $gradeValue ?>" required>
       </div>
       </div>
       <br>
       <div class="row">
       <label class="col-md-4 te" for="sec">Section</label>
       <div class="col-md-6">
         <input type="text" name="sec" class="form-control" id ="sec"required>
       </div>
       </div>
       <br>
       <div class="row">
       <label class="col-md-4 te" for="ra">Rank</label>
       <div class="col-md-6">
         <input type="text" name="rank" class="form-control" id ="rank" >
       </div>
       </div>
        <br>
       
       <div class="row">
       <label class="col-md-4 te" for="ra">Year</label>
       <div class="col-md-6">
         <input type="text" name="y" class="form-control" id ="y" >
       </div>
       </div>
       <br> 
       <div class="row">
       <label class="col-md-4 te" for="sy">School Year</label>
       <div class="col-md-6">
         <input type="text" name="sy" class="form-control" id ="sy" value=""  >
       </div>
       </div>
       <br>
       <div class="row" style="display:none">
       <label class="col-md-4 te" for="class">To be classified as</label>
       <div class="col-md-6">
         <input type="text" name="class" class="form-control" id ="" readonly="">
       </div>
       </div>
     </div>
     <div class="col-md-6">      
     </div>

     <div class="col-md-7">
     <br>
     <br>
       <table class="table-bordered">
         <thead>
           <tr>
           
             <th style="width:140px;text-align:center">Subject</th>
             <th style="width:60px;text-align:center">Unit</th>
             <th style="width:50px;text-align:center">Assig</th>
             <th style="width:50px;text-align:center">Tuto</th>
             <th style="width:50px;text-align:center">Partica</th>
             <th style="width:60px;text-align:center">Attent</th>
             
             <th style="width:50px;text-align:center">Exam</th>
             <th style="width:60px;text-align:center">Final</th>
             
             <th style="width:60px;text-align:center">Grade</th>
             <th style="width:60px;text-align:center">Grade Score</th>
             
             <th style="width:60px;text-align:center">Grade Point</th>
             <th style="width:50px;text-align:center"></th>
           </tr>
         </thead>
         <tbody id="table-body">
         <?php
          for($i =0 ; $i<1; $i++){
          ?>
         <tr id="rowws" class="<?php echo $i ?>">
           <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <select name="subj[]" onchange="newrow(<?php echo $i ?>)">
             <option></option>
             <?php
              include 'db.php';
              $sql = mysqli_query($conn, " SELECT * from subjects where `FOR`='All' OR `FOR`= '".$_GET['prog']."' ");
              while($row=mysqli_fetch_assoc($sql)){
                $id = $row['SUBJECT_ID'];
                $subj = $row['SUBJECT'];
?>
                <option value="<?php echo $id ?>"><?php echo $subj ?> </option>
                <?php
              }
              mysqli_close($conn);
              ?>

            </select> </td>
            <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="7th<?php echo $i ?>"  onkeyup="calculateSum4(<?php echo $i ?>)" onkeydown="calculateSum4(<?php echo $i ?>)" type="text" name="7th[]"></td>
             
             <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade<?php echo $i ?>" onkeyup="calculateSum3(<?php echo $i ?>)" onkeydown="calculateSum3(<?php echo $i ?>)" type="text" name="1st[]"></td>
             <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade<?php echo $i ?>" onkeyup="calculateSum3(<?php echo $i ?>)" onkeydown="calculateSum3(<?php echo $i ?>)" type="text" name="2nd[]"></td>
             <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade<?php echo $i ?>" onkeyup="calculateSum3(<?php echo $i ?>)" onkeydown="calculateSum3(<?php echo $i ?>)" type="text" name="3rd[]"></td>
             <td style="width:60px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade<?php echo $i ?>" onkeyup="calculateSum3(<?php echo $i ?>)" onkeydown="calculateSum3(<?php echo $i ?>)" type="text" name="4th[]"></td>
             <td style="width:50px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px" class="grade<?php echo $i ?>" onkeyup="calculateSum2(<?php echo $i ?>)" onkeydown="calculateSum2(<?php echo $i ?>)" type="text" name="5th[]"></td>
             <td style="width:60px;text-align:center;height:30px;font-size:12px">
             <input style="width:50px;text-align:center" id="fin<?php echo $i ?>" type="text" name="final[]" readonly=""></td>
             
             <td style="width:60px;text-align:center;height:30px;font-size:12px">
              <input type="text" name="action[]" id="action<?php echo $i ?>" style="text-align:center" readonly="" >
              <td style="width:60px;text-align:center;height:30px;font-size:12px">
              <input type="text" name="6th[]" id="6th<?php echo $i ?>" style="text-align:center" readonly="" >
              
              <td style="width:60px;text-align:center;height:30px;font-size:12px">
              <input type="text" name="8th[]" id="8th<?php echo $i ?>" style="text-align:center" readonly="" >
              
              <td><a onclick="remtrr(<?php echo $i ?>)"  id="remtr">X</a></td>
              </tr>
              <?php
              } ?>
           
         </tbody>

       </table>
      <!-- <div class="btn btn-success" id="addnew">Add</div>-->
       </div>
       <div class="col-md-3">
        <br>
         <br>
      
          
     <button class="btn btn-success"  id="save" type="submit">Save</button>
     </div>

    </form>
    </div>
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

 function validate(i){
    if($("#p"+i).val() > $("#dc"+i).val()){
      $("#p"+i).css("background-color","rgba(255, 0, 0, 0.49)");
    }else{
      $("#p"+i).css("background-color","white");
    }
  }
    </script>
 
 