

class sfifo_gen;
  sfifo_tx tx,tx_c;

  task run();
    $display("INSIDE GEN");

    case(sfifo_com::testcase)

      "full_empty_test":begin
        sfifo_com::rep=DEPTH;
        sfifo_com::gencount=2*sfifo_com::rep;
        repeat(DEPTH)begin
          tx=new;
          tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
          tx_c=tx.copy;
          sfifo_com::gen2bfm.put(tx_c);
        end
        repeat(DEPTH)begin
          tx=new;
          tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
          tx_c=tx.copy;
          sfifo_com::gen2bfm.put(tx_c);
        end
      end

      "overflow_underflow_test":begin
        sfifo_com::rep=(DEPTH+1);
        sfifo_com::gencount=2*sfifo_com::rep;
        repeat(DEPTH+1)begin
          tx=new;
          tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
          tx_c=tx.copy;
          sfifo_com::gen2bfm.put(tx_c);
        end
        repeat(DEPTH+3)begin
          tx=new;
          tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
          tx_c=tx.copy;
          sfifo_com::gen2bfm.put(tx_c);
        end
      end

      "test_n_wr_rd":begin
        sfifo_com::gencount=2*sfifo_com::rep;
        repeat(sfifo_com::rep)begin
          tx=new;
          tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
          tx_c=tx.copy;
          sfifo_com::gen2bfm.put(tx_c);
//           tx.print("GEN");
        end
        repeat(sfifo_com::rep)begin
          tx=new;
          tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
//           tx.print("GEN");
          tx_c=tx.copy;
          sfifo_com::gen2bfm.put(tx_c);
        end
      end

      "concurrent_n_wr_rd":begin
        sfifo_com::gencount=2*sfifo_com::rep;
        fork
          begin
            repeat(sfifo_com::rep)begin
              tx=new;
              tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
              tx_c=tx.copy;
              sfifo_com::gen2bfm.put(tx_c);
            end
          end

          begin
            repeat(sfifo_com::rep)begin
              tx=new;
              tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
              tx_c=tx.copy;
              sfifo_com::gen2bfm.put(tx_c);
            end
          end
        join
      end


      "test_wr_rd":begin
        sfifo_com::rep=1;
        sfifo_com::gencount=2*sfifo_com::rep;

        tx=new;
        tx.randomize with {tx.wr_en==1;};
        tx_c=tx.copy;
        sfifo_com::gen2bfm.put(tx_c);

        tx=new;
        tx.randomize with {tx.rd_en==1;tx.wr_en==0;};
        tx_c=tx.copy;
        sfifo_com::gen2bfm.put(tx_c);
      end

      "test_full_cov":begin
        automatic int i;
        i=0;
        sfifo_com::rep=((2**WIDTH));
//         sfifo_com::rep=((2**WIDTH)+64);
        sfifo_com::gencount=2*sfifo_com::rep;
        while(i<2**WIDTH)begin
          repeat (DEPTH) begin
            tx=new;
            tx.randomize with {tx.wr_en==1;tx.wdata==i;tx.rd_en==0;};
            tx_c=tx.copy;
            sfifo_com::gen2bfm.put(tx_c);
            i++;
          end

//           repeat (2) begin
//             tx=new;
//             tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
//             tx_c=tx.copy;
//             sfifo_com::gen2bfm.put(tx_c);

//           end
          repeat (DEPTH) begin
            tx=new;
            tx.randomize with {tx.rd_en==1;tx.wr_en==0;};
            tx_c=tx.copy;
            sfifo_com::gen2bfm.put(tx_c);
          end

//           repeat (2) begin
//             tx=new;
//             tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
//             tx_c=tx.copy;
//             sfifo_com::gen2bfm.put(tx_c);

//           end
        end
      end
    endcase
  endtask
endclass

