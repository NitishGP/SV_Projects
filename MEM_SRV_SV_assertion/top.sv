
module top;
  mem_env env;
  reg clk,rst;
  
  mem_interface pif(clk,rst);
  
  memory_assert #(.WIDTH(WIDTH), .DEPTH(DEPTH), .ADDR_WIDTH(ADDR_WIDTH)) dut_ast(
    
    		 .clk  (pif.clk), 
             .rst  (pif.rst), 
             .valid(pif.valid), 
             .ready(pif.ready), 
             .wdata(pif.wdata), 
             .rdata(pif.rdata), 
             .addr (pif.addr), 
             .wr_rd(pif.wr_rd)
  );
  
  memory #(.WIDTH(WIDTH), .DEPTH(DEPTH), .ADDR_WIDTH(ADDR_WIDTH)) dut(
    
    		 .clk  (pif.clk), 
             .rst  (pif.rst), 
             .valid(pif.valid), 
             .ready(pif.ready), 
             .wdata(pif.wdata), 
             .rdata(pif.rdata), 
             .addr (pif.addr), 
             .wr_rd(pif.wr_rd)
  );
  
  task reset();
   pif.wdata<=0;
   pif.wr_rd<=0;
   pif.valid<=0;
   pif.addr<=0;
  endtask
  
  always #5 clk=~clk;
  
  initial begin
    if($value$plusargs("testcase=%s",mem_common::testcase))begin
      $display("################################");
      $display("\*** Testcase %s got captured! ***\t\t",mem_common::testcase);
      $display("################################");
    end
    else 
      begin
      $display("################################");
        $display("*** Testcase capture Failed! ***\t\t");
      $display("################################");
      end
  end
  
  initial begin
    clk=0;
    rst=1;
    reset();
    repeat(2) @(posedge clk);
    rst=0;
  end
  
  initial begin
    env=new();
    
    $display("INSIDE TOP");
    env.run();
  end
  
  initial begin
    #50;
    wait(mem_common::gencount==mem_common::bfmcount);
    #5000;
    //$display("gencount=%0d bfmcount=%0d",mem_common::gencount,mem_common::bfmcount);
    if(mem_common::match!=mem_common::count && mem_common::mismatch!=0)
      $display("TESTCASE \"%s\" FAILED!!\nmatch:%0d\n mismatch:%0d",mem_common::testcase,mem_common::match,mem_common::mismatch);
    else
      $display("TESTCASE \"%s\" PASSED!!\nmatch:%0d\n mismatch:%0d",mem_common::testcase,mem_common::match,mem_common::mismatch);
      
    $finish;
  end
endmodule
