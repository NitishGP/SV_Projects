
class mem_mon;

  mem_tx tx,tx_t;
  virtual mem_interface vif;

  function new();
    vif=top.pif;

  endfunction

  task run();
    $display("INSIDE MONITOR");
    wait(vif.rst==0);
    forever begin
      @(vif.clk);
      if(vif.mon_cb.valid==1 && vif.mon_cb.ready==1)begin
        // vif.print("Mon ");
        tx=new();
        tx.addr  = vif.mon_cb.addr;
        tx.wr_rd = vif.mon_cb.wr_rd;
        if(vif.mon_cb.wr_rd)  tx.wdata=vif.mon_cb.wdata;
        else tx.wdata=0;
        if(!vif.mon_cb.wr_rd)  tx.rdata=vif.mon_cb.rdata;
        else tx.rdata=0;

        if(tx_t==null) tx_t=new;

        if(tx_t.compare(tx)==0)begin
          tx_t= new  tx;
               tx.print("MON");
          mem_common::mon2cov.put(tx);
          mem_common::mon2sbd.put(tx);
        end

      end
    end
  endtask
endclass
