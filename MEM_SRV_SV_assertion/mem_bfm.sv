
class mem_bfm;
  mem_tx tx;

  virtual mem_interface vif;

  function new();
    vif=top.pif;
  endfunction

  task run();
    $display("INSIDE BUS FUNCTION MODEL");
    wait(vif.rst==0);
    forever begin
      mem_common::gen2bfm.get(tx);
     // tx.print("BFM");
      drive_tx(tx);
      mem_common::bfmcount++;
    //  $display("%p",mem_common::gen2bfm);
    end
  endtask

  task drive_tx(mem_tx tx);
    
    @(vif.bfm_cb);
    vif.bfm_cb.valid <= 1;
    vif.bfm_cb.addr  <= tx.addr;
    vif.bfm_cb.wr_rd <= tx.wr_rd;
    if(tx.wr_rd) vif.bfm_cb.wdata <= tx.wdata;
    else vif.bfm_cb.wdata <= 0;

    wait(vif.bfm_cb.ready==1);
    @(vif.bfm_cb);
    if(!tx.wr_rd) tx.rdata=vif.bfm_cb.rdata;
    else tx.rdata=0;
    vif.bfm_cb.valid<=0;
    vif.bfm_cb.addr <=0;
    vif.bfm_cb.wdata<=0;
    vif.bfm_cb.wr_rd<=0;

//     vif.print("BFM drive");
  endtask
endclass
