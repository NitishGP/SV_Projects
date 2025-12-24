
class afifo_agent;
	afifo_gen gen;
	afifo_bfm bfm;
	afifo_mon mon;
	afifo_cov cov;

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
