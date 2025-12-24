
class sfifo_mon;
  sfifo_tx tx,tx_copy,tx_t;
	virtual sfifo_intf  vif;

	function new();
		vif=top.pif;
	endfunction

	task run();
		$display("INSIDE MON");
      wait(vif.rst==0);
		forever begin
              @(vif.mon_cb);
          if (vif.wr_en || vif.rd_en) begin
          	tx=new;
			tx.wdata = vif.wdata;
			tx.full  = vif.full;
			tx.overflow=vif.overflow;
			tx.rd_en = vif.rd_en;
			tx.wr_en = vif.wr_en;
			tx.rdata = vif.rdata;
			tx.empty = vif.empty;
			tx.underflow=vif.underflow;
            
          
//             tx.print("MON");
			sfifo_com::mon2cov.put(tx);
			sfifo_com::mon2sbd.put(tx);
          end
		end
	endtask
endclass
