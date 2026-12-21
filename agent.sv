class agent;
  virtual apb_if vif;
  generator gen;
  driver drv;
  monitor mon;
  mailbox #(transaction) gen2drv;
  mailbox #(transaction) mon2scb;

  function new(virtual apb_if vif);
    this.vif = vif;
    gen2drv = new();
    mon2scb = new();
    gen = new(gen2drv);
    drv = new(vif, gen2drv);
    mon = new(vif, mon2scb);
  endfunction

  task run();
    fork
      gen.run();
      drv.run();
      mon.run();
    join
  endtask
endclass
