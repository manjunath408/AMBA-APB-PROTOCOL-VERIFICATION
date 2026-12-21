module apb_slave(apb_if bus);
  logic [31:0] mem [0:15];
  integer i;

  assign bus.PREADY  = 1'b1;
  assign bus.PSLVERR = 1'b0;
  assign bus.PRDATA  = mem[bus.PADDR[5:2]];

  always_ff @(posedge bus.PCLK or negedge bus.PRESETn)
  begin
    if (!bus.PRESETn)
    begin
      for (i = 0; i < 16; i++)
        mem[i] <= 0;
    end
    else if (bus.PSEL && bus.PENABLE && bus.PREADY)
    begin
      if (bus.PWRITE)
        mem[bus.PADDR[5:2]] <= bus.PWDATA;
    end
  end
endmodule
