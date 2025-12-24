
class afifo_tx;
	rand bit wr_en;
	rand bit rd_en;
	rand bit [WIDTH-1:0] wdata;
    bit [WIDTH-1:0] rdata;

	bit full,empty,overflow,underflow;

	function void print(string name="");
      $display("%s::time:%0t ,wr_en=%s ,wdata=%0h ,rd_en=%s ,rdata=%0h ,full=%b ,empty=%b ,overflow=%b ,underflow=%b  ",name,$time,wr_en ? "WRITE":"NO_WRITE",wdata,rd_en?"READ":"NO_READ",rdata,full,empty,overflow,underflow);
	endfunction

	function afifo_tx copy();
		afifo_tx t;
	//	t=new;
	//	t.wr_en=this.wr_en;
	//	t.rd_en=this.rd_en;
	//	t.wdata=this.wdata;
	//	t.rdata=this.rdata;
	//	t.full=this.full;
	//	t.empty=this.empty;
	//	t.overflow=this.overflow;
	//	t.underflow=this.underflow;
	//            or

		t=new this;
		return t;
	endfunction
  
  
  function bit compare(afifo_tx tx);
    if(
    	tx.rd_en==this.rd_en &&
    	tx.wr_en==this.wr_en &&
    	tx.wdata==this.wdata &&
    	tx.rdata==this.rdata &&
    	tx.full ==this.full  &&
    	tx.empty==this.empty &&
    	tx.overflow ==this.overflow &&
    	tx.underflow==this.underflow 
    ) return 1;
    else return 0;
  endfunction
  
  constraint wdata_c{
    !(wr_en) -> (wdata==0);
    solve wr_en before wdata;
  }
endclass
