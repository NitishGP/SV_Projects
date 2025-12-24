
interface sfifo_intf(input logic clk,rst);
	
	 logic wr_en;
	 logic rd_en;
	 logic [WIDTH-1:0] wdata;
	 logic [WIDTH-1:0] rdata;
     logic full;
  	 logic empty;
  	 logic overflow;
  	 logic underflow;

function void print(string name="");
      $display("%s::time:%0t ,wr_en=%s ,wdata=%0h ,rd_en=%s ,rdata=%0h ,full=%b ,empty=%b ,overflow=%b ,underflow=%b  ",name,$time,wr_en ? "WRITE":"NO_WRITE",wdata,rd_en?"READ":"NO_READ",rdata,full,empty,overflow,underflow);
	endfunction
  
  clocking bfm_cb @(posedge clk);
//     default input #0 output #1;
		output rd_en;
		output wr_en;
		output wdata;
		input rdata;
		input empty;
		input underflow;
		input full;
		input overflow;
	endclocking
  

  clocking mon_cb @(posedge clk);
		input wr_en;
		input wdata;
		input full;
		input overflow;
		input rd_en;
		input rdata;
		input empty;
		input underflow;
	endclocking

//  property reset_write;
//     @(posedge clk_wr) rst==0 |-> wr_en;
//   endproperty
//   RST_WREN:assert property(reset_write);
  
//   property reset_read;
//     @(posedge clk_rd) rst==0 |-> rd_en;
//   endproperty 
//     RST_READ:assert property(reset_read);
  
//    property wren_data;
//      @(posedge clk_wr) wr_en |-> !$isunknown(wdata);
//    endproperty
//     WREN_DATA: assert property(wren_data); 
      
//    property rden_data;
//      @(posedge clk_rd) rd_en |-> !$isunknown(rdata);
//    endproperty
//    RDEN_DATA: assert property(rden_data); 
     
//      property wr_full;
//        @(posedge clk_wr) wr_en |-> full;
//      endproperty
//      WR_FULL: assert property(wr_full);
       
//      property rd_empty;
//        @(posedge clk_rd) rd_en |-> empty;
//      endproperty
//       RD_EMPTY: assert property(rd_empty);
        
//      property wr_overflow;
//        @(posedge clk_wr) wr_en |-> full |-> overflow;
//      endproperty
//         WR_OVERFLOW: assert property(wr_overflow);
       
//      property rd_underflow;
//        @(posedge clk_rd) rd_en |-> empty |-> underflow;
//      endproperty
//           RD_UNDERFLOW: assert property(rd_underflow);
        
endinterface
