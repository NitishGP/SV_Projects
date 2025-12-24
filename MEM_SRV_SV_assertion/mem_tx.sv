
class mem_tx;
  
  rand bit wr_rd;
  rand bit[WIDTH-1:0] wdata;
  rand bit[ADDR_WIDTH-1:0] addr;
  	   bit[WIDTH-1:0] rdata;
  
  function void print(string name="MEM_TX");
    $display("\n*********** %s****************",name);
    $display("\t Time: %0d",$time);    
    $display("\t addr: %0h",addr);
    $display("\twdata: %0h",wdata);
    $display("\trdata: %0h",rdata);
    $display("\twr_rd: %0s",(wr_rd==1) ? "WRITE" : "READ");
    $display("**************************************");
  endfunction
  
  function bit compare(mem_tx tx);
    if(
    	this.wr_rd == tx.wr_rd &&
    	this.wdata == tx.wdata &&
    	this.rdata == tx.rdata &&
    	this.addr  == tx.addr    
    ) return 1;
    else return 0;
  endfunction
  
endclass
