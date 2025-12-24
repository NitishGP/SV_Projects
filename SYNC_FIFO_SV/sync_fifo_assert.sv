module sync_fifo_assert(rst,wdata,rdata,clk,full,empty,overflow,underflow,rd_en,wr_en);
  parameter WIDTH = 8;
  parameter DEPTH = 8;
  localparam PTR_WIDTH = $clog2(DEPTH);
  
  input rd_en,wr_en,clk,rst;
  input [WIDTH-1:0] wdata; 
  
  input reg [WIDTH-1:0] rdata;
  input reg full,empty, overflow, underflow;

  
  property reset_write;
    disable iff (rst)
    @(posedge clk) rst==0 |-> !$isunknown(wr_en);
   endproperty
  RST_WREN:assert property(reset_write);

   property reset_read;
     disable iff (rst)
     @(posedge clk) rst==0 |-> !$isunknown(rd_en);
   endproperty 
    RST_READ:assert property(reset_read);

    property wren_data;
      @(posedge clk) wr_en |=> !$isunknown(wdata);
    endproperty
    WREN_DATA: assert property(wren_data); 
    
    property rden_data;
      @(posedge clk) rd_en |=> !$isunknown(rdata);
    endproperty
   RDEN_DATA: assert property(rden_data); 
   
      property wr_full;
        @(posedge clk) (wr_en==1 ##1 wr_en==0) [*DEPTH]  |=> full==1;
      endproperty
     WR_FULL: assert property(wr_full);
     
      property rd_empty;
        @(posedge clk) (rd_en==1 ##1 rd_en==0) [*DEPTH] |=> empty==1;
      endproperty
      RD_EMPTY: assert property(rd_empty);
      
      property wr_overflow;
        @(posedge clk)   (full && wr_en) |-> ##1 overflow;
      endproperty
        WR_OVERFLOW: assert property(wr_overflow);
     
      property rd_underflow;
        @(posedge clk)  (empty && rd_en) |-> ##1 underflow;
      endproperty
          RD_UNDERFLOW: assert property(rd_underflow);
      
  
      
endmodule
