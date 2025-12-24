
class mem_sbd;
 mem_tx tx;
  bit[WIDTH-1:0] actual_op,expected_op;
  bit [WIDTH-1:0] mem_ref [bit[ADDR_WIDTH-1:0]];
  
  function new();
  endfunction
  
  task run();
    $display("INSIDE SCOREBOARD");
    forever begin
//       $display("INSIDE FOREVER LOOP OF SBD");
      
      mem_common::mon2sbd.get(tx);
      
      //ref model
      if(tx.wr_rd) mem_ref[tx.addr]=tx.wdata;
      else begin
        actual_op=tx.rdata;
        expected_op=mem_ref[tx.addr];
        
        
      if(actual_op==expected_op) mem_common::match++;
      else mem_common::mismatch++;
      end
      
     // $displayh("%p",mem_ref);
      //checker
    end
  endtask
endclass
