`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:36:57 05/08/2026 
// Design Name: 
// Module Name:    main 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module main(
				input clk_12Mhz,
				input rst,
				output lcd_rs,
            output lcd_en,
				output [7:0] DATA_BUS
				);
			
wire lcd_rw;
wire [15:0]outreg;

dec2bin cpu (
		.clk(clk_12Mhz),
		.output_reg(outreg)
);

lcd_main display(

    .clk(clk_12Mhz),
    .reset(rst),
	 .lcd_rs(lcd_rs),
	 .lcd_en(lcd_en),
    .lcd_rw(lcd_rw),
	 
	 	.C1L2(" "),
		.C2L2(" "),
		.C3L2(" "),
		.C4L2(" "),
		.C5L2(" "),
		.C6L2(" "),
		.C7L2(" "),
		.C8L2(" "),
		.C9L2(" "),
		.C10L2(" "),
		.C11L2(" "),
		.C12L2(" "),
		.C13L2(" "),
		.C14L2(" "),
		.C15L2(" "),
		.C16L2(" "),
		.C1L1(outreg[15] ? "1" : "0"),
		.C2L1(outreg[14] ? "1" : "0"),
		.C3L1(outreg[13] ? "1" : "0"),
		.C4L1(outreg[12] ? "1" : "0"),
		.C5L1(outreg[11] ? "1" : "0"),
		.C6L1(outreg[10] ? "1" : "0"),
		.C7L1(outreg[9] ? "1" : "0"),
		.C8L1(outreg[8] ? "1" : "0"),
		.C9L1(outreg[7] ? "1" : "0"),
		.C10L1(outreg[6] ? "1" : "0"),
		.C11L1(outreg[5] ? "1" : "0"),
		.C12L1(outreg[4] ? "1" : "0"),
		.C13L1(outreg[3] ? "1" : "0"),
		.C14L1(outreg[2] ? "1" : "0"),
		.C15L1(outreg[1] ? "1" : "0"),
		.C16L1(outreg[0] ? "1" : "0"),
		.lcd_data(DATA_BUS)

);

endmodule

