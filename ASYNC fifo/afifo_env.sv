
class afifo_env;
	afifo_agent agent;
	afifo_sbd sbd;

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
