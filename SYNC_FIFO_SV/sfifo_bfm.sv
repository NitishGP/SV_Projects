
class sfifo_bfm;
	sfifo_tx tx;
	virtual sfifo_intf  vif;

	function new();
		vif=top.pif;
	endfunction


	task run();
		$display("INSIDE BFM");
      wait(vif.rst==0);
		forever begin
			sfifo_com::gen2bfm.get(tx);
			drive(tx);
// 			tx.print("BFM");
          	sfifo_com::bfmcount++;
		end
	endtask

	task drive(sfifo_tx tx);
		begin
          @(vif.bfm_cb);
	      vif.wr_en <= tx.wr_en;
		  vif.rd_en <= tx.rd_en;
          
	      if(tx.wr_en) vif.wdata <= tx.wdata;
	      else         vif.wdata <= 0;
	      
          @(vif.bfm_cb);
	        tx.full = vif.full;
	        tx.overflow = vif.overflow;
		  	tx.empty= vif.empty;
		    tx.underflow = vif.underflow;
		  if(tx.rd_en) tx.rdata = vif.rdata;
          else tx.rdata = 0;
          

		  vif.wr_en <= 0;
		  vif.rd_en <= 0;
		  vif.wdata <= 0;
          
		end
// 	  vif.print("VIF_drive");
	endtask
endclass
