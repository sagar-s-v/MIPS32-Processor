`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:31:56 05/08/2026 
// Design Name: 
// Module Name:    lcd_main 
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

module lcd_main(

    input clk,
    input reset,

    // Line 1 characters
    input [7:0] C1L1,  input [7:0] C2L1,
    input [7:0] C3L1,  input [7:0] C4L1,
    input [7:0] C5L1,  input [7:0] C6L1,
    input [7:0] C7L1,  input [7:0] C8L1,
    input [7:0] C9L1,  input [7:0] C10L1,
    input [7:0] C11L1, input [7:0] C12L1,
    input [7:0] C13L1, input [7:0] C14L1,
    input [7:0] C15L1, input [7:0] C16L1,

    // Line 2 characters
    input [7:0] C1L2,  input [7:0] C2L2,
    input [7:0] C3L2,  input [7:0] C4L2,
    input [7:0] C5L2,  input [7:0] C6L2,
    input [7:0] C7L2,  input [7:0] C8L2,
    input [7:0] C9L2,  input [7:0] C10L2,
    input [7:0] C11L2, input [7:0] C12L2,
    input [7:0] C13L2, input [7:0] C14L2,
    input [7:0] C15L2, input [7:0] C16L2,

    output reg lcd_rs,
    output reg lcd_en,

    output reg [7:0] lcd_data
);


//====================================================
// Delay generator
//====================================================

reg [19:0] delay_count;

wire tick;

assign tick = (delay_count == 20'd120000);

always @(posedge clk)
begin
    if(!reset)
        delay_count <= 20'd0;
    else if(tick)
        delay_count <= 20'd0;
    else
        delay_count <= delay_count + 20'd1;
end

//====================================================
// State Machine
//====================================================

reg [7:0] state;

always @(posedge clk)
begin

    if(!reset)
    begin
        state <= 0;

        lcd_en <= 0;
        lcd_rs <= 0;

        lcd_data <= 8'h00;
    end

    else if(tick)
    begin

        case(state)

        //====================================
        // LCD Init
        //====================================

        0: begin
            lcd_rs <= 0;
            lcd_data <= 8'h38;
            lcd_en <= 1;
            state <= 1;
        end

        1: begin
            lcd_en <= 0;
            state <= 2;
        end

        2: begin
            lcd_rs <= 0;
            lcd_data <= 8'h0C;
            lcd_en <= 1;
            state <= 3;
        end

        3: begin
            lcd_en <= 0;
            state <= 4;
        end

        4: begin
            lcd_rs <= 0;
            lcd_data <= 8'h01;
            lcd_en <= 1;
            state <= 5;
        end

        5: begin
            lcd_en <= 0;
            state <= 6;
        end

        6: begin
            lcd_rs <= 0;
            lcd_data <= 8'h06;
            lcd_en <= 1;
            state <= 7;
        end

        7: begin
            lcd_en <= 0;
            state <= 8;
        end

        //====================================
        // Line 1
        //====================================

        8:  begin lcd_rs<=1; lcd_data<=C1L1;  lcd_en<=1; state<=9;  end
        9:  begin lcd_en<=0; state<=10; end

        10: begin lcd_rs<=1; lcd_data<=C2L1; lcd_en<=1; state<=11; end
        11: begin lcd_en<=0; state<=12; end

        12: begin lcd_rs<=1; lcd_data<=C3L1; lcd_en<=1; state<=13; end
        13: begin lcd_en<=0; state<=14; end

        14: begin lcd_rs<=1; lcd_data<=C4L1; lcd_en<=1; state<=15; end
        15: begin lcd_en<=0; state<=16; end

        16: begin lcd_rs<=1; lcd_data<=C5L1; lcd_en<=1; state<=17; end
        17: begin lcd_en<=0; state<=18; end

        18: begin lcd_rs<=1; lcd_data<=C6L1; lcd_en<=1; state<=19; end
        19: begin lcd_en<=0; state<=20; end

        20: begin lcd_rs<=1; lcd_data<=C7L1; lcd_en<=1; state<=21; end
        21: begin lcd_en<=0; state<=22; end

        22: begin lcd_rs<=1; lcd_data<=C8L1; lcd_en<=1; state<=23; end
        23: begin lcd_en<=0; state<=24; end

        24: begin lcd_rs<=1; lcd_data<=C9L1; lcd_en<=1; state<=25; end
        25: begin lcd_en<=0; state<=26; end

        26: begin lcd_rs<=1; lcd_data<=C10L1; lcd_en<=1; state<=27; end
        27: begin lcd_en<=0; state<=28; end

        28: begin lcd_rs<=1; lcd_data<=C11L1; lcd_en<=1; state<=29; end
        29: begin lcd_en<=0; state<=30; end

        30: begin lcd_rs<=1; lcd_data<=C12L1; lcd_en<=1; state<=31; end
        31: begin lcd_en<=0; state<=32; end

        32: begin lcd_rs<=1; lcd_data<=C13L1; lcd_en<=1; state<=33; end
        33: begin lcd_en<=0; state<=34; end

        34: begin lcd_rs<=1; lcd_data<=C14L1; lcd_en<=1; state<=35; end
        35: begin lcd_en<=0; state<=36; end

        36: begin lcd_rs<=1; lcd_data<=C15L1; lcd_en<=1; state<=37; end
        37: begin lcd_en<=0; state<=38; end

        38: begin lcd_rs<=1; lcd_data<=C16L1; lcd_en<=1; state<=39; end
        39: begin lcd_en<=0; state<=40; end

        //====================================
        // Move to line 2
        //====================================

        40: begin
            lcd_rs <= 0;
            lcd_data <= 8'hC0;
            lcd_en <= 1;
            state <= 41;
        end

        41: begin
            lcd_en <= 0;
            state <= 42;
        end

        //====================================
        // Line 2
        //====================================

        42: begin lcd_rs<=1; lcd_data<=C1L2; lcd_en<=1; state<=43; end
        43: begin lcd_en<=0; state<=44; end

        44: begin lcd_rs<=1; lcd_data<=C2L2; lcd_en<=1; state<=45; end
        45: begin lcd_en<=0; state<=46; end

        46: begin lcd_rs<=1; lcd_data<=C3L2; lcd_en<=1; state<=47; end
        47: begin lcd_en<=0; state<=48; end

        48: begin lcd_rs<=1; lcd_data<=C4L2; lcd_en<=1; state<=49; end
        49: begin lcd_en<=0; state<=50; end

        50: begin lcd_rs<=1; lcd_data<=C5L2; lcd_en<=1; state<=51; end
        51: begin lcd_en<=0; state<=52; end

        52: begin lcd_rs<=1; lcd_data<=C6L2;  lcd_en<=1; state<=53; end
        53: begin lcd_en<=0; state<=54; end

        54: begin lcd_rs<=1; lcd_data<=C7L2;  lcd_en<=1; state<=55; end
        55: begin lcd_en<=0; state<=56; end

        56: begin lcd_rs<=1; lcd_data<=C8L2;  lcd_en<=1; state<=57; end
        57: begin lcd_en<=0; state<=58; end

        58: begin lcd_rs<=1; lcd_data<=C9L2;  lcd_en<=1; state<=59; end
        59: begin lcd_en<=0; state<=60; end

        60: begin lcd_rs<=1; lcd_data<=C10L2; lcd_en<=1; state<=61; end
        61: begin lcd_en<=0; state<=62; end

        62: begin lcd_rs<=1; lcd_data<=C11L2; lcd_en<=1; state<=63; end
        63: begin lcd_en<=0; state<=64; end

        64: begin lcd_rs<=1; lcd_data<=C12L2; lcd_en<=1; state<=65; end
        65: begin lcd_en<=0; state<=66; end

        66: begin lcd_rs<=1; lcd_data<=C13L2; lcd_en<=1; state<=67; end
        67: begin lcd_en<=0; state<=68; end

        68: begin lcd_rs<=1; lcd_data<=C14L2; lcd_en<=1; state<=69; end
        69: begin lcd_en<=0; state<=70; end

        70: begin lcd_rs<=1; lcd_data<=C15L2; lcd_en<=1; state<=71; end
        71: begin lcd_en<=0; state<=72; end

        72: begin lcd_rs<=1; lcd_data<=C16L2; lcd_en<=1; state<=73; end
        73: begin lcd_en<=0; state<=8; end
		  
        default: state <= 0;

        endcase
    end
end

endmodule