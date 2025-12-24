
typedef class sfifo_tx;
typedef class sfifo_gen;
typedef class sfifo_bfm;
typedef class sfifo_mon;
typedef class sfifo_cov;
typedef class sfifo_agent;
typedef class sfifo_sbd;
typedef class sfifo_env;
typedef class sfifo_com;


`include "sfifo_com.sv"
`include "sfifo_tx.sv"
`include "sfifo_gen.sv"
`include "sfifo_bfm.sv"
`include "sfifo_mon.sv"
`include "sfifo_cov.sv"
`include "sfifo_agent.sv"
`include "sfifo_sbd.sv"
`include "sfifo_env.sv"
`include "sync_fifo_assert.sv"
`include "sync_fifo.v"
`include "top.sv"
