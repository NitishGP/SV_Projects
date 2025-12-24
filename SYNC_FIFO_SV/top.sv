`include "sfifo_intf.sv"
module top;
  reg rst,clk;


  sfifo_intf pif(clk,rst);

  sfifo_env env;

  sync_fifo_assert #(.WIDTH(WIDTH), .DEPTH(DEPTH)) dut_assert(.rst(pif.rst),.wdata(pif.wdata),.rdata(pif.rdata),.clk(pif.clk),.full(pif.full),.empty(pif.empty),.overflow(pif.overflow),.underflow(pif.underflow),.rd_en(pif.rd_en),.wr_en(pif.wr_en));
  
  sync_fifo #(.WIDTH(WIDTH), .DEPTH(DEPTH)) dut(.rst(pif.rst),.wdata(pif.wdata),.rdata(pif.rdata),.clk(pif.clk),.full(pif.full),.empty(pif.empty),.overflow(pif.overflow),.underflow(pif.underflow),.rd_en(pif.rd_en),.wr_en(pif.wr_en));

  initial begin
    clk=0;
    rst=1;
    repeat(2) @(posedge clk);

    rst=0;
  end

  always #5 clk=~clk;

  initial begin
    assert($value$plusargs("test=%s",sfifo_com::testcase)) begin
      $display("***************************");
      $display("\t\tTestcase::%s is captured!",sfifo_com::testcase);;
      $display("***************************");
    end
    else begin
      $display("***************************");
      $display("\t\tTestcase capture failed!");
      $display("***************************");
    end
    $value$plusargs("rep=%d",sfifo_com::rep);
    env=new;
    env.run();
  end

  initial begin
    $dumpfile("dump.vcd"); $dumpvars;
    #50;
  wait(sfifo_com::gencount==sfifo_com::bfmcount);
    #50;
    $display("gc=%0d\tbc=%0d",sfifo_com::gencount,sfifo_com::bfmcount);

    if(sfifo_com::match!=sfifo_com::rep && sfifo_com::mismatch!=0)
      $display("Testcase :: %s is failed!!\nMatch   =%0d\n\tMismatch=%0d", sfifo_com::testcase, sfifo_com::match, sfifo_com::mismatch);
    else 
      $display("Testcase :: %s is passed!!\nMatch   =%0d\n\tMismatch=%0d", sfifo_com::testcase, sfifo_com::match, sfifo_com::mismatch);
    $display("Coverage         		 =%0f",$get_coverage());
    $display("WR_EN_CP Coverage 		 =%0f",env.agent.cov.c.WR_EN_CP.get_inst_coverage());
    $display("RD_EN_CP Coverage		 =%0f",env.agent.cov.c.RD_EN_CP.get_inst_coverage());
    $display("FULL_CP Coverage		 =%0f",env.agent.cov.c.FULL_CP.get_inst_coverage());
    $display("EMPTY_CP Coverage		 =%0f",env.agent.cov.c.EMPTY_CP.get_inst_coverage());
    $display("OVERFLOW_CP Coverage		 =%0f",env.agent.cov.c.OVERFLOW_CP.get_inst_coverage());
    $display("UNDERFLOW_CP Coverage		 =%0f",env.agent.cov.c.UNDERFLOW_CP.get_inst_coverage());
    $display("WDATA_CP Coverage		 =%0f",env.agent.cov.c.WDATA_CP.get_inst_coverage());
    $display("RDATA_CP Coverage		 =%0f",env.agent.cov.c.RDATA_CP.get_inst_coverage());
    $display("WDATA_WR_EN_CP Coverage	 =%0f",env.agent.cov.c.WDATA_WR_EN_CCP.get_inst_coverage());
    $display("RDATA_RD_EN_CP Coverage	 =%0f",env.agent.cov.c.RDATA_RD_EN_CCP.get_inst_coverage());
    $stop;

  end
endmodule
