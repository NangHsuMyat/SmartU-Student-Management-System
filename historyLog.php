


     <?php include 'newaccount.php' ?>
       <div class="col-md-8">   
              <div class="panel panel-default">
        <div class="panel-heading">
          <h3 class="panel-title">History Logs</h3>
        </div> 
        <div class="panel-body">  

  <table id="students" class="table table-hover table-bordered">
    <thead>
      <tr id="heads">
        <th style="width:10%">User ID</th>
        <th style="width:40%">Transaction</th>
        <th style="width:20%">Date & Time</th>
        
      </tr>
    </thead>
    <tbody>
    <?php
    include 'db.php';
    $sql=  mysqli_query($conn, "SELECT * FROM history_log ");
    while($row = mysqli_fetch_assoc($sql)) {


    ?>
   
      <tr>
        <td><?php echo $row['user_id'] ?></td>
        <td><?php echo $row['transaction'] ?></td>
        <td><?php echo $row['date_added'] ?></td>
       </tr>
      </form>
      <?php
    } mysqli_close($conn);
      ?>
      
    </tbody>
  </table>
</div>
</div>
</div>


    
      
 <script type="text/javascript">
        $(function() {
            $("#students").dataTable(
        { "aaSorting": [[ 0, "asc" ]] }
      );
        });
    </script>
