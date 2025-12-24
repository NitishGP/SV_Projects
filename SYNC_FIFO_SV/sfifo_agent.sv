
class sfifo_agent;
	sfifo_gen gen;
	sfifo_bfm bfm;
	sfifo_mon mon;
	sfifo_cov cov;

	function new();
		gen=new;
		bfm=new;
		mon=new;
		cov=new;
	endfunction

	task run();
	  fork
		gen.run();
		bfm.run();
		mon.run();
		cov.run();
	  join
	endtask

endclass
