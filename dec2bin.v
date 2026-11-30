`timescale 1ns/1ps

module dec2bin(clk,output_reg);
  input clk;
  wire clk2;
  output reg[15:0] output_reg;

  assign clk2 = ~clk;

  reg [31:0] PC, IF_ID_IR, IF_ID_NPC;
  reg [31:0] ID_EX_IR, ID_EX_NPC, ID_EX_A, ID_EX_B, ID_EX_Imm;
  reg [2:0]  ID_EX_type, EX_MEM_type, MEM_WB_type;
  reg [31:0] EX_MEM_IR, EX_MEM_ALUOut, EX_MEM_B;
  reg        EX_MEM_cond;
  reg [31:0] MEM_WB_IR, MEM_WB_ALUOut, MEM_WB_LMD;

  reg [31:0] Reg [0:31];   // Register bank (32 x 32)
  reg [31:0] Mem [0:1023]; // 1024 x 32 memory

  
  parameter ADD=6'b000000, SUB=6'b000001, AND=6'b000010, OR=6'b000011,
            SLT=6'b000100, MUL=6'b000101, HLT=6'b111111, LW=6'b001000,
            SW=6'b001001, ADDI=6'b001010, SUBI=6'b001011, SLTI=6'b001100,
            BNEQZ=6'b001101, BEQZ=6'b001110, MOV=6'b001111, MOVI=6'b010000,
            LSL=6'b010001;

  parameter RR_ALU=3'b000, RM_ALU=3'b001, LOAD=3'b010, STORE=3'b011,
            BRANCH=3'b100, HALT=3'b101;

  reg HALTED;
  reg TAKEN_BRANCH;

  integer i;

  initial begin
    PC           = 0;
    HALTED       = 0;
    TAKEN_BRANCH = 0;
    for (i = 0; i < 32; i = i + 1) Reg[i] = 0;

Mem[0] = 32'h3C000800;
Mem[1] = 32'h4002001D;
Mem[2] = 32'h40030001;
Mem[3] = 32'h3C002800;
Mem[4] = 32'h3C003000;
Mem[5] = 32'h3C003800;
//div_loop:
Mem[6] = 32'h2C420002;
Mem[7] = 32'h28210001;
Mem[8] = 32'h3C000000;
Mem[9] = 32'h3C000000;
Mem[10] = 32'h10622000;
Mem[11] = 32'h3C000000;
Mem[12] = 32'h3C000000;
Mem[13] = 32'h3C000000;
Mem[14] = 32'h3480FFF7;
Mem[15] = 32'h3C402800;
Mem[16] = 32'h3C201000;
Mem[17] = 32'h40010000;
Mem[18] = 32'h3C000000;
Mem[19] = 32'h3C000000;
Mem[20] = 32'h10622000;
Mem[21] = 32'h44A62800;
Mem[22] = 32'h28C60001;
Mem[23] = 32'h3C000000;
Mem[24] = 32'h3C000000;
Mem[25] = 32'h0CA73800;
Mem[26] = 32'h3480FFEB;
Mem[27] = 32'h44462800;
Mem[28] = 32'h3C000000;
Mem[29] = 32'h3C000000;
Mem[30] = 32'h3C000000;
Mem[31] = 32'h0CA73800;
Mem[32] = 32'hFC000000;
	
	IF_ID_IR   = Mem[0]; 
  end

  always @(posedge clk)  begin

    // IF Stage    
    if (HALTED == 0)
    begin
      if (((EX_MEM_IR[31:26] == BEQZ)  && (EX_MEM_cond == 1)) ||
          ((EX_MEM_IR[31:26] == BNEQZ) && (EX_MEM_cond == 0)))
      begin
        IF_ID_IR     <= Mem[EX_MEM_ALUOut];
        TAKEN_BRANCH <= 1'b1;
        IF_ID_NPC    <= EX_MEM_ALUOut + 1;
        PC           <= EX_MEM_ALUOut + 1;
      end
      else
      begin
        IF_ID_IR     <= Mem[PC];
        IF_ID_NPC    <= PC + 1;
        PC           <= PC + 1;
        TAKEN_BRANCH <= 1'b0;
      end
    end
end

always @ (posedge clk2) begin  
    // ID Stage    
    if (HALTED == 0) begin
      if (IF_ID_IR[31:26] == MOV) begin
        ID_EX_A <= 0;
        ID_EX_B <= Reg[IF_ID_IR[25:21]];
      end
      else if (IF_ID_IR[31:26] == MOVI) begin 
			ID_EX_A <= 0;
			ID_EX_Imm <= {{16'd0}, IF_ID_IR[15:0]};
			end
      else begin
        if (IF_ID_IR[25:21] == 5'b00000) ID_EX_A <= 0; // R0 register 
	     else ID_EX_A <= Reg[IF_ID_IR[25:21]]; // "rs" 
	     if (IF_ID_IR[20:16] == 5'b00000) ID_EX_B <= 0; // R0 register 
	     else ID_EX_B <= Reg[IF_ID_IR[20:16]]; // "rt"
		  ID_EX_Imm <= {{16{IF_ID_IR[15]}}, IF_ID_IR[15:0]};
      end

      ID_EX_NPC <= IF_ID_NPC;
      ID_EX_IR  <= IF_ID_IR;

      case (IF_ID_IR[31:26]) // Check Opcode
        ADD, SUB, AND, OR, SLT, MUL, MOV, LSL: ID_EX_type <= RR_ALU;
        ADDI, SUBI, SLTI, MOVI:                ID_EX_type <= RM_ALU;
        LW:                                    ID_EX_type <= LOAD;
        SW:                                    ID_EX_type <= STORE;
        BNEQZ, BEQZ:                           ID_EX_type <= BRANCH;
        HLT:                                   ID_EX_type <= HALT;
        default:                               ID_EX_type <= HALT;
      endcase
    end
end

always @(posedge clk) begin
    // EX Stage    
    if (HALTED == 0) begin
      EX_MEM_type <= ID_EX_type;
      EX_MEM_IR   <= ID_EX_IR;

      case (ID_EX_type)
        RR_ALU:
          case (ID_EX_IR[31:26])
            ADD, MOV: EX_MEM_ALUOut <= ID_EX_A + ID_EX_B;
            SUB:      EX_MEM_ALUOut <= ID_EX_A - ID_EX_B;
            AND:      EX_MEM_ALUOut <= ID_EX_A & ID_EX_B;
            OR:       EX_MEM_ALUOut <= ID_EX_A | ID_EX_B;
            SLT:      EX_MEM_ALUOut <= ID_EX_A < ID_EX_B;
            MUL:      EX_MEM_ALUOut <= ID_EX_A * ID_EX_B;
            LSL:      EX_MEM_ALUOut <= ID_EX_A << ID_EX_B;
            default:  EX_MEM_ALUOut <= 32'hxxxxxxxx;
          endcase

        RM_ALU:
          case (ID_EX_IR[31:26])
            ADDI, MOVI: EX_MEM_ALUOut <= ID_EX_A + ID_EX_Imm;
            SUBI:       EX_MEM_ALUOut <= ID_EX_A - ID_EX_Imm;
            SLTI:       EX_MEM_ALUOut <= ID_EX_A < ID_EX_Imm;
            default:    EX_MEM_ALUOut <= 32'hxxxxxxxx;
          endcase

        LOAD, STORE:
        begin
          EX_MEM_ALUOut <= ID_EX_A + ID_EX_Imm;
          EX_MEM_B      <= ID_EX_B;
        end

        BRANCH:
        begin
          EX_MEM_ALUOut <= ID_EX_NPC + ID_EX_Imm;
          EX_MEM_cond   <= (ID_EX_A == 0);
        end
      endcase
    end
end

always @(posedge clk2) begin  
    // MEM Stage    
    if (HALTED == 0) begin
      MEM_WB_type <= EX_MEM_type;
      MEM_WB_IR   <= EX_MEM_IR;

      case (EX_MEM_type)
        RR_ALU, RM_ALU:
          MEM_WB_ALUOut <= EX_MEM_ALUOut;
        LOAD:
          MEM_WB_LMD <= Mem[EX_MEM_ALUOut];
        STORE:
          if (TAKEN_BRANCH == 0)
            Mem[EX_MEM_ALUOut] <= EX_MEM_B;
      endcase
    end
end

always @ (posedge clk) begin
    // WB Stage  
    if (TAKEN_BRANCH == 0)
      case (MEM_WB_type)
        RR_ALU:
          Reg[MEM_WB_IR[15:11]] <= MEM_WB_ALUOut;
        RM_ALU:
          Reg[MEM_WB_IR[20:16]] <= MEM_WB_ALUOut;
        LOAD:
          Reg[MEM_WB_IR[20:16]] <= MEM_WB_LMD;
        HALT:
          HALTED <= 1'b1; // Set HALTED here if the ID_EX_Type is HLT
      endcase
     if(MEM_WB_type == HALT) output_reg <= Reg[7][15:0];
  end

endmodule

  // R2 -> input
  // R7 -> output