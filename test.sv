class test;
  environment env;
  virtual apb_if vif;

  function new(virtual apb_if vif);
    this.vif = vif;
    env = new(vif);
  endfunction

  task run();
    $display("\n=========== APB TEST START ==========");
    env.run();
    $display("\n=========== APB TEST COMPLETED ==========");
  endtask
endclass
