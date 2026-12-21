class environment;
  agent ag;
  scoreboard scb;
  virtual apb_if vif;

  function new(virtual apb_if vif);
    this.vif = vif;
    ag  = new(vif);
    scb = new(ag.mon2scb);
  endfunction

  task run();
    fork
      ag.run();
      scb.run();
    join_any
  endtask
endclass

