class driver;
  virtual apb_if vif;
  mailbox #(transaction) gen2drv;

  function new(virtual apb_if vif, mailbox #(transaction) gen2drv);
    this.vif = vif;
    this.gen2drv = gen2drv;
  endfunction

  task run();
    transaction tr;
    forever begin
      gen2drv.get(tr);
      @(negedge vif.PCLK);
      vif.PSEL    = 1'b1;
      vif.PENABLE = 1'b0;
      vif.PWRITE  = tr.write;
      vif.PADDR   = tr.addr;
      vif.PWDATA  = tr.data;
      $display("DRIVER: SETUP PHASE");
      @(negedge vif.PCLK);
      vif.PENABLE = 1'b1;
      $display("DRIVER: ACCESS PHASE");
      do begin
        @(posedge vif.PCLK);
      end
      while (vif.PREADY !== 1'b1);
      @(negedge vif.PCLK);
      vif.PSEL    = 1'b0;
      vif.PENABLE = 1'b0;
      $display("DRIVER: TRANSFER COMPLETE");
    end
  endtask
endclass

//==================== MONITOR ====================
class monitor;
  virtual apb_if vif;
  mailbox #(transaction) mon2scb;

  function new(virtual apb_if vif, mailbox #(transaction) mon2scb);
    this.vif = vif;
    this.mon2scb = mon2scb;
  endfunction

  task run();
    transaction tr;
    forever begin
      @(posedge vif.PCLK);
      if (vif.PSEL && vif.PENABLE && vif.PREADY)
      begin
        tr = new();
        tr.write = vif.PWRITE;
        tr.addr  = vif.PADDR;
        if (vif.PWRITE)
          tr.data = vif.PWDATA;
        else
          tr.rdata = vif.PRDATA;
        mon2scb.put(tr);
        $display("MONITOR: WRITE=%0b ADDR=%0h DATA=%0h RDATA=%0h",
                 tr.write, tr.addr, tr.data, tr.rdata);
      end
    end
  endtask
endclass
