`include "afifo_intf.sv"
module top;
	reg rst,clk_wr,clk_rd;


	afifo_intf pif(clk_wr,clk_rd,rst);

	afifo_env env;

  async_grey_fifo #(.WIDTH(WIDTH), .DEPTH(DEPTH)) dut(pif.rst,pif.wdata,pif.rdata,pif.clk_wr,pif.clk_rd,pif.full,pif.empty,pif.overflow,pif.underflow,pif.rd_en,pif.wr_en);

	initial begin
		clk_wr=0;
		clk_rd=0;
		rst=1;
		repeat(2) @(posedge clk_wr);

		rst=0;
	end
  
	always #5 clk_wr=~clk_wr;
	always #7 clk_rd=~clk_rd;

	initial begin
      assert($value$plusargs("test=%s",afifo_com::testcase)) begin
			$display("***************************");
			$display("\t\tTestcase::%s is captured!",afifo_com::testcase);;
			$display("***************************");
		end
		else begin
			$display("***************************");
			$display("\t\tTestcase capture failed!");
			$display("***************************");
		end
      $value$plusargs("rep=%d",afifo_com::rep);
		env=new;
		env.run();
	end

	initial begin
      $dumpfile("dump.vcd"); $dumpvars;
		#100000
      $display("\tMatch   =%0d\n\tMismatch=%0d", afifo_com::match, afifo_com::mismatch);
      //wait($size(afifo_com::gen2bfm)==0);
		$stop;
	end
endmodule
