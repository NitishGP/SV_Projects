
class afifo_cov;
	afifo_tx tx;
	cvg c;

	function new();
		c=new;
	endfunction

	task run();
		$display("INSIDE COV");
		forever begin
			afifo_com::mon2cov.get(tx);
			wdata=tx.wdata;
			wr_en=tx.wr_en;
			rd_en=tx.rd_en;
			rdata=tx.rdata;
			full=tx.full;
			empty=tx.empty;
			overflow=tx.overflow;
			underflow=tx.underflow;
			c.sample();
		end	
	endtask
endclass
