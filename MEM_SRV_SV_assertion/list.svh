typedef class mem_common;
typedef class mem_agent;
typedef class mem_gen;
typedef class mem_bfm;
typedef class mem_cov;
typedef class mem_mon;
typedef class mem_sbd;
typedef class mem_env;
typedef class mem_tx;
  
  
`include "mem_common.sv"
`include "mem_interface.sv"
`include "memory.v"
`include "memory_assert.sv"
`include "mem_mon.sv"
`include "mem_gen.sv"
`include "mem_env.sv"
`include "mem_bfm.sv"
`include "mem_cov.sv"
`include "mem_agent.sv"
`include "mem_tx.sv"
`include "mem_sbd.sv"
`include "top.sv"


