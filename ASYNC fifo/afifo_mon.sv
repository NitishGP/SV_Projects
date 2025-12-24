
class afifo_mon;
  afifo_tx tx,tx_copy,tx_t;
	virtual afifo_intf  vif;

	function new();
		vif=top.pif;
	endfunction

	task run();
		$display("INSIDE MON");
		forever begin
          fork
            begin
			@(vif.write_cb);
          	tx=new;
			tx.wr_en = vif.wr_en;
			tx.wdata = vif.wdata;
			tx.full  = vif.full;
			tx.overflow<=vif.overflow;
            end
            
            begin
			@(vif.read_cb);
			tx.rd_en = vif.rd_en;
			tx.rdata = vif.rdata;
			tx.empty = vif.empty;
			tx.underflow=vif.underflow;
            end
          join
            if(tx_t==null) tx_t=new;
            
          if(tx_t.compare(tx)==0 && (tx.wr_en || tx.rd_en))begin
            tx_t=tx.copy();
			tx_copy=tx.copy();
            tx_copy.print("MON");
			afifo_com::mon2cov.put(tx_copy);
			afifo_com::mon2sbd.put(tx_copy);
          end
		end
	endtask
endclass
