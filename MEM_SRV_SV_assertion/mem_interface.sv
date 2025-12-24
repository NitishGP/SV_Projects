
interface mem_interface(input reg clk,rst);

  logic valid;
  logic ready;
  logic [ADDR_WIDTH-1:0]addr;
  logic [WIDTH-1:0]wdata;
  logic [WIDTH-1:0]rdata;
  logic wr_rd;

  clocking bfm_cb @(posedge clk);
    default input #1 output #2;
    input ready;
    input rdata;
    output valid;
    output wr_rd;
    output wdata;
    output addr;
  endclocking

  clocking mon_cb @(posedge clk);
    default input #0;
    input ready;
    input rdata;
    input valid;
    input wr_rd;
    input wdata;
    input addr;
  endclocking
  
  function void print(string name="MEM_TX");
    $display(" %s ",name);
    $write("\t Time: %0d",$time);    
    $write("\t valid: %0h",valid);
    $write("\t ready: %0h",ready);
    $write("\t addr: %0h",addr);
    $write("\twdata: %0h",wdata);
    $write("\trdata: %0h",rdata);
    $write("\twr_rd: %0s",(wr_rd==1) ? "WRITE" : "READ\n");
  endfunction
  
endinterface
