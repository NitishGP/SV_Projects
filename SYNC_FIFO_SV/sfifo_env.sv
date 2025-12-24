
class sfifo_env;
	sfifo_agent agent;
	sfifo_sbd sbd;

	function new();
		agent=new;
		sbd=new;
	endfunction

	task run();
		fork
			agent.run();
			sbd.run();
		join
	endtask
endclass
