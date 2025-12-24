module memory_assert(clk,rst,valid,wr_rd, addr,wdata, ready, rdata);


  parameter WIDTH=8;
  parameter DEPTH=8;
  parameter ADDR_WIDTH = $clog2(DEPTH);

  input clk,rst,valid,wr_rd; 
  input [ADDR_WIDTH-1:0]addr;
  input [WIDTH-1:0]wdata;

  //every signal is an input to the asserttion
  input reg ready;
  input reg [WIDTH-1:0]rdata;


  //Possible assertion
  //handshake acknowledgement, if handshake, wr_rd known or not, id wr_rd,wdata is there or not,etc,etc

  property handshake;
    //     @(posedge clk) valid == 1 |-> ##1 ready==1;
      disable iff(rst==1)
    @(posedge clk) valid == 1 |=>  ready==1;
  endproperty
  HANDSHAKE : assert property(handshake);

    property wr_rd_assert;
      disable iff(rst==1)
      @(posedge clk) valid == 1 ##1 ready==1 |->  wr_rd==1 || wr_rd==0;
    endproperty
    WR_RD_AST : assert property(wr_rd_assert);

      property addr_ast;
        @(posedge clk) !($isunknown(wr_rd)) |-> !($isunknown(addr));
      endproperty
      ADDR_AST : assert property(addr_ast);

        property wdata_ast;
          @(posedge clk) wr_rd == 1 |-> !($isunknown(wdata));
        endproperty
        WDATA_AST : assert property(wdata_ast);

          property rdata_ast;
            @(posedge clk) wr_rd == 0 |-> !($isunknown(rdata));
          endproperty
          RDATA_AST : assert property(rdata_ast);

            endmodule

