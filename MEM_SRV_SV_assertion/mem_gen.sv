
class mem_gen;
  mem_tx tx,tx_t;
  mem_tx tx_q[$];



  function new();
  endfunction

  task run();
    $display("INSIDE GENERATOR");
    case(mem_common::testcase)


      "test_wr":begin
        tx=new();
        assert(tx.randomize() with {tx.wr_rd==1;}); 
        mem_common::gen2bfm.put(tx);
        mem_common::count=1;
          mem_common::gencount=2*mem_common::count;
        tx.print("GEN");
      end


      "test_wr_rd":begin
        //WRITE
        tx=new();
        assert(tx.randomize() with {tx.wr_rd==1;}); 
        mem_common::gen2bfm.put(tx);
        mem_common::count=1;
          mem_common::gencount=2*mem_common::count;
        //         tx.print("GEN");

        //READ
        tx=new();
        assert(tx.randomize() with {tx.wr_rd==0;tx.wdata==0;}); 
        mem_common::gen2bfm.put(tx);
        //         tx.print("GEN");
      end


      "test_wr_rd_same_addr":begin
        //WRITE
        tx=new();
        assert(tx.randomize() with {tx.wr_rd==1;}); 
        mem_common::gen2bfm.put(tx);
        //         tx.print("GEN");
        tx_t=new ();

        //READ

        tx_t.addr=tx.addr;
        tx=new();
        assert(tx.randomize() with {tx.wr_rd==0;tx.addr==tx_t.addr;tx.wdata==0;}); 
        mem_common::gen2bfm.put(tx);
        tx.print("GEN");
        mem_common::count=1;
          mem_common::gencount=2*mem_common::count;
      end



      "test_5_wr_rd_same_addr":begin
        mem_common::count=5;
          mem_common::gencount=2*mem_common::count;

        repeat(5)begin
          tx=new();
          assert(tx.randomize() with {tx.wr_rd==1;}); 
          mem_common::gen2bfm.put(tx);
          tx_t=new tx;
          tx_q.push_back(tx_t);
          tx.print("GEN");
        end

        repeat(5)begin
          tx=new();
          tx_t=tx_q.pop_front();
          assert(tx.randomize() with {tx.wr_rd==0;tx.addr==tx_t.addr;tx.wdata==0;}); 
          mem_common::gen2bfm.put(tx);
          tx.print("GEN");
        end
      end


      "test_n_wr_rd_same_addr":begin
          mem_common::gencount=2*mem_common::count;

        repeat(mem_common::count)begin
          tx=new();
          assert(tx.randomize() with {tx.wr_rd==1;}); 
          mem_common::gen2bfm.put(tx);
          tx_t=new tx;
          tx_q.push_back(tx_t);
          //           tx.print("GEN");
        end

        repeat(mem_common::count)begin
          tx=new();
          tx_t=tx_q.pop_front();
          assert(tx.randomize() with {tx.wr_rd==0;tx.addr==tx_t.addr;tx.wdata==0;}); 
          mem_common::gen2bfm.put(tx);
          //           tx.print("GEN");
        end
      end

      "test_full_wr_rd":begin
		automatic int i;
        mem_common::count=DEPTH;
          mem_common::gencount=2*mem_common::count;
        repeat(DEPTH)begin
          tx=new();
          
          assert(tx.randomize() with {tx.wr_rd==1;tx.addr==i;}); 
          mem_common::gen2bfm.put(tx);
          tx_t=new tx;
          tx_q.push_back(tx_t);
          //           tx.print("GEN");
          i++;
        end

        repeat(DEPTH)begin
          tx=new();
          tx_t=tx_q.pop_front();
          assert(tx.randomize() with {tx.wr_rd==0;tx.addr==tx_t.addr;tx.wdata==0;}); 
          mem_common::gen2bfm.put(tx);
          //           tx.print("GEN");
        end
      //  $display("%p",mem_common::gen2bfm);
      end
      
      "test_full_coverage_wr_rd":begin
		automatic int i;
        mem_common::count=(2**WIDTH);
          mem_common::gencount=2*mem_common::count;
        repeat((2**WIDTH))begin
          tx=new();
          
          assert(tx.randomize() with {tx.wr_rd==1;tx.wdata==i;}); 
          mem_common::gen2bfm.put(tx);
          tx_t=new tx;
          tx_q.push_back(tx_t);
          //           tx.print("GEN");
          i++;
       // end
          
      //  repeat((2**WIDTH))begin
          tx=new();
          tx_t=tx_q.pop_front();
          assert(tx.randomize() with {tx.wr_rd==0;tx.addr==tx_t.addr;tx.wdata==0;}); 
          mem_common::gen2bfm.put(tx);
          //           tx.print("GEN");
        end
    //    $display("%p",mem_common::gen2bfm);
      end


      "test_cons_wr_rd":begin
        mem_common::count=DEPTH;
          mem_common::gencount=2*mem_common::count;

        repeat(DEPTH)begin
          tx=new();
          assert(tx.randomize() with {tx.wr_rd==1;}); 
          mem_common::gen2bfm.put(tx);
          tx_t=new();
          //           tx.print("GEN");
          // 

          tx_t.addr=tx.addr;
          tx=new();
          assert(tx.randomize() with {tx.wr_rd==0;tx.addr==tx_t.addr;tx.wdata==0;}); 
          mem_common::gen2bfm.put(tx);
          //           tx.print("GEN");

        end
      end

      "test_conc_wr_rd":begin
          mem_common::gencount=2*mem_common::count;
        fork
          begin
            repeat(mem_common::count)begin
              tx=new();
              assert(tx.randomize() with {tx.wr_rd==1;}); 
              mem_common::gen2bfm.put(tx);
              tx_t=new tx;
              tx_q.push_back(tx_t);
              tx.print("GEN");
            end
          end

          begin
            repeat(mem_common::count)begin
              tx=new();
              tx_t=new();
              tx_t=tx_q.pop_front();
              assert(tx.randomize() with {tx.wr_rd==0;tx.addr==tx_t.addr;tx.wdata==0;}); 
              mem_common::gen2bfm.put(tx);
              //             tx.print("GEN");
            end
          end
        join
      end
    endcase
    $display("%p",mem_common::gen2bfm);
  endtask
endclass
