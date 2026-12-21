class generator;
  transaction tr;
  mailbox #(transaction) gen2drv;

  function new(mailbox #(transaction) gen2drv);
    this.gen2drv = gen2drv;
  endfunction

  task run();
    repeat(10) begin
      tr = new();
      tr.write = $urandom;
      tr.addr  = $urandom;
      tr.data  = $urandom;
      gen2drv.put(tr);
      $display("GENERATOR: WRITE=%0b ADDR=%0h DATA=%0h",tr.write,tr.addr,tr.data);
    end
  endtask
endclass
