`timescale 1ns / 1ps // Base unit / Smallest unit available
// 1 unit = 1ns and smallest unit is 1 ps, anything less 
//than that will converted to 1ps

module dectobin_tf;

  reg clk;
  integer k;
  wire [15:0]output_reg;
  wire [31:0]counter;

	dectobin test(
					.clk(clk),
					.output_reg(output_reg)
					);
	assign counter = test.counter;
	
  initial begin
    clk = 0;
    forever #5 clk = ~clk; // For every 5 ns update the clock.
  end
  
always @(posedge clk)
begin
  $display(
    "C=%0d IF=%h ID=%h EX=%h MEM=%h",
    test.counter,
    test.IF_ID_IR,
    test.ID_EX_IR,
    test.EX_MEM_IR,
    test.MEM_WB_IR
  );
end
  
  initial begin 
	$dumpfile("dectobin.vcd");
	$dumpvars(0,dectobin_tf);
end

endmodule
