
class afifo_bfm;
	afifo_tx tx;
	virtual afifo_intf  vif;

	function new();
		vif=top.pif;
	endfunction


	task run();
		$display("INSIDE BFM");
      wait(vif.rst==0);
		forever begin
			afifo_com::gen2bfm.get(tx);
// 			tx.print("BFM");
			drive(tx);
		end
	endtask

	task drive(afifo_tx tx);
	  fork 
		begin
	      @(vif.write_cb);
	      vif.wr_en <= tx.wr_en;
          
	      if(tx.wr_en) vif.wdata <= tx.wdata;
	      else vif.wdata <= 0;
	      
	      @(vif.write_cb);
	          tx.full = vif.full;
	      tx.overflow = vif.overflow;

		  vif.wr_en <= 0;
		  vif.wdata <= 0;
		end

	    begin
		  @(vif.read_cb);
		  vif.rd_en <= tx.rd_en;
		  
		  @(vif.read_cb);
		  if(tx.rd_en) tx.rdata = vif.rdata;
		  else tx.rdata = 0;
		  	   tx.empty= vif.empty;
		  tx.underflow = vif.underflow;
		
		  vif.rd_en <= 0;
		end
      join
// 	  vif.print("VIF_drive");
	endtask
endclass
