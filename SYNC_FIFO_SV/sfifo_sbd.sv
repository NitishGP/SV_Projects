
class sfifo_sbd;
  sfifo_tx tx;
  bit[WIDTH-1:0] fifo[$:DEPTH-1];
  bit[WIDTH-1:0] exp_out,actual_out,temp;

  task run();
    $display("INSIDE SBD");

    forever begin
      sfifo_com::mon2sbd.get(tx);

      if(tx.wr_en) begin
        fifo.push_back(tx.wdata);
      end
      if(tx.rd_en) begin
        exp_out=fifo.pop_front();
        actual_out=tx.rdata;
        $display("exp:%0d actual:%0d",exp_out,actual_out);
        if(exp_out==actual_out) sfifo_com::match++;
        else sfifo_com::mismatch++;
      end
    end
  endtask
endclass
