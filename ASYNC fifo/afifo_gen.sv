

class afifo_gen;
  afifo_tx tx,tx_c;

  task run();
    $display("INSIDE GEN");

    case(afifo_com::testcase)

      "full_empty_test":begin
        repeat(DEPTH)begin
          tx=new;
          tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
          tx_c=tx.copy;
          afifo_com::gen2bfm.put(tx_c);
        end
        repeat(DEPTH)begin
          tx=new;
          tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
          tx_c=tx.copy;
          afifo_com::gen2bfm.put(tx_c);
        end
      end

      "overflow_underflow_test":begin
        repeat(DEPTH+1)begin
          tx=new;
          tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
          tx_c=tx.copy;
          afifo_com::gen2bfm.put(tx_c);
        end
        repeat(DEPTH+1)begin
          tx=new;
          tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
          tx_c=tx.copy;
          afifo_com::gen2bfm.put(tx_c);
        end
      end

      "test_n_wr_rd":begin
        repeat(afifo_com::rep)begin
          tx=new;
          tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
          tx_c=tx.copy;
          afifo_com::gen2bfm.put(tx_c);
        end
        repeat(afifo_com::rep)begin
          tx=new;
          tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
          tx_c=tx.copy;
          afifo_com::gen2bfm.put(tx_c);
        end
      end

      "concurrent_n_wr_rd":begin
        fork
          begin
            repeat(afifo_com::rep)begin
              tx=new;
              tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
              tx_c=tx.copy;
              afifo_com::gen2bfm.put(tx_c);
            end
          end

          begin
            repeat(afifo_com::rep)begin
              tx=new;
              tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
              tx_c=tx.copy;
              afifo_com::gen2bfm.put(tx_c);
            end
          end
        join
      end


      "test_wr_rd":begin
        tx=new;
        tx.randomize with {tx.wr_en==1;};
        tx_c=tx.copy;
        afifo_com::gen2bfm.put(tx_c);

        tx=new;
        tx.randomize with {tx.rd_en==1;tx.wr_en==0;};
        tx_c=tx.copy;
        afifo_com::gen2bfm.put(tx_c);
      end

      "test_full_cov":begin
        int i;
        i=0;
        while(i<2**WIDTH)begin
          repeat (DEPTH) begin
            tx=new;
            tx.randomize with {tx.wr_en==1;tx.wdata==i;tx.rd_en==0;};
            tx_c=tx.copy;
            afifo_com::gen2bfm.put(tx_c);
            i++;
          end
          repeat (2) begin
            tx=new;
            tx.randomize with {tx.wr_en==1;tx.rd_en==0;};
            tx_c=tx.copy;
            afifo_com::gen2bfm.put(tx_c);
           
          end
          repeat (DEPTH) begin
            tx=new;
            tx.randomize with {tx.rd_en==1;tx.wr_en==0;};
            tx_c=tx.copy;
            afifo_com::gen2bfm.put(tx_c);
          end
           repeat (2) begin
            tx=new;
             tx.randomize with {tx.wr_en==0;tx.rd_en==1;};
            tx_c=tx.copy;
            afifo_com::gen2bfm.put(tx_c);
           
          end
        end
      end
    endcase
  endtask
endclass

