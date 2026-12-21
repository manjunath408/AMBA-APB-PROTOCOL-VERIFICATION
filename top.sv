module tb_top;
  logic PCLK = 0;
  always #5 PCLK = ~PCLK;

  apb_if    vif(PCLK);
  apb_slave DUT(vif);
  test      t;

  initial
  begin
    vif.PRESETn = 0;
    vif.PSEL    = 0;
    vif.PENABLE = 0;
    vif.PWRITE  = 0;
    vif.PADDR   = 0;
    vif.PWDATA  = 0;

    t = new(vif);

    repeat(3) @(negedge PCLK);
    vif.PRESETn = 1;
    $display("RESET COMPLETED");

    t.run();
    $display("\n=========== SIMULATION FINISHED ==========");
    $finish;
  end
endmodule
