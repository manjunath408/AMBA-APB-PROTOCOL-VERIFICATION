class scoreboard;
  mailbox #(transaction) mon2scb;
  bit [31:0] ref_mem [0:15];

  function new(mailbox #(transaction) mon2scb);
    this.mon2scb = mon2scb;
    for (int i = 0; i < 16; i++)
      ref_mem[i] = 0;
  endfunction

  task run();
    transaction tr;
    repeat(10) begin
      mon2scb.get(tr);
      if (tr.write == 1'b1)
      begin
        ref_mem[tr.addr[5:2]] = tr.data;
        $display("SCOREBOARD: WRITE STORED");
      end
      else
      begin
        if (tr.rdata === ref_mem[tr.addr[5:2]])
          $display("SCOREBOARD: READ PASS");
        else
          $display("SCOREBOARD: READ FAIL");
        $display("EXPECTED = %0h ACTUAL = %0h", ref_mem[tr.addr[5:2]], tr.rdata);
      end
    end
  endtask
endclass
