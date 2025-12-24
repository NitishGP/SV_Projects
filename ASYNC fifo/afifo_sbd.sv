
class afifo_sbd;
  afifo_tx tx;
  bit[WIDTH-1:0] fifo[$:DEPTH];
  bit[WIDTH-1:0] exp_out,actual_out;
  
	task run();
		$display("INSIDE SBD");
		forever begin
          afifo_com::mon2sbd.get(tx);
          
          if(tx.wr_en) fifo.push_back(tx.wdata);
          if(tx.rd_en) begin
            exp_out=fifo.pop_front();
            actual_out=tx.rdata;
          end
          if(exp_out==actual_out) afifo_com::match++;
          else afifo_com::mismatch++;
		end
	endtask
endclass
