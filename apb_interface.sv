interface apb_if(input PCLK);
  logic PRESETn;
  logic PSEL;
  logic PENABLE;
  logic PWRITE;
  logic [7:0]  PADDR;
  logic [31:0] PWDATA;
  logic PREADY;
  logic PSLVERR;
  logic [31:0] PRDATA;
endinterface
