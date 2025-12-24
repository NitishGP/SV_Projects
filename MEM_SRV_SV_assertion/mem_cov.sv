
class mem_cov;
  mem_tx tx;
  
  covergroup cvg;
    WR_RD_CP : coverpoint tx.wr_rd  {
      bins READ = {1'b0};
      bins WRITE= {1'b1};
    }
    //ADDR_CP : coverpoint tx.addr; //implicit bin,i.e, bin created automatically (bin auto)
    ADDR_CP : coverpoint tx.addr  { //explicit bin created manually                           
      bins addr_bin[]={[0:2**ADDR_WIDTH-1]};
    }
    WDATA_CP : coverpoint tx.wdata  {
    
      bins wdata_bin[]={['0:'1]};
    }
    RDATA_CP : coverpoint tx.rdata  {
      bins rdata_bin[]={['0:'1]};
//       option.auto_bin_max=64;
    
    }
    WR_RDxWDATA_CP : cross WR_RD_CP,WDATA_CP{
      ignore_bins read_wdata = binsof(WR_RD_CP.READ);
    }
  endgroup
    
  function new();
    cvg=new;
  endfunction
  
  task run();
    $display("INSIDE COVERAGE");
    forever begin
//       $display("INSIDE FOREVER LOOP OF COV");
      mem_common::mon2cov.get(tx);
      
      cvg.sample();
      //$display("%p",cvg.WDATA_CP);
    end
  endtask
endclass
