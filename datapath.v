
// datapath.v
module datapath (
    input         clk, reset,
    input [1:0]   ResultSrc,
    input         PCSrc, ALUSrc,
    input         Jalr,
    input         RegWrite,
    input [1:0]   ImmSrc,
    input [3:0]   ALUControl,
    output        Zero, unsignSign, signSign,
    output [31:0] PC,
    input  [31:0] Instr,
    output [31:0] Mem_WrAddr, Mem_WrData,
    input  [31:0] ReadData,
    output [31:0] Result
);

wire [31:0] PCNext, PCJalr, PCPlus4, PCTarget;
wire [31:0] ImmExt, SrcA, SrcB, WriteData, ALUResult, Reg_out;
wire [31:0] PCPlusAuiPC, LuiAuiOut;
wire [31:0] loadSigned, loadUnsigned, FinalLoad;

// next PC logic
reset_ff #(32) pcreg(clk, reset, PCJalr, PC);
adder          pcadd4(PC, 32'd4, PCPlus4);
adder          pcaddbranch(PC, ImmExt, PCTarget);
mux2 #(32)     pcmux(PCPlus4, PCTarget, PCSrc, PCNext);
mux2 #(32)     jalrmux(PCNext, ALUResult, Jalr , PCJalr);

// register file logic
reg_file       rf (clk, RegWrite, Instr[19:15], Instr[24:20], Instr[11:7], Result, SrcA, Reg_out);
imm_extend     ext (Instr[31:7], ImmSrc, ImmExt);

// ALU logic
mux2 #(32)     srcbmux(Reg_out, ImmExt, ALUSrc, SrcB);
alu            alu (SrcA, SrcB, ALUControl, ALUResult, Zero, unsignSign, signSign);

// auipc adder
adder #(32)    auipcadder({Instr[31:12],12'b0}, PC , PCPlusAuiPC);

// lui or auipc selector mux
mux2 #(32)     luiauipcmux(PCPlusAuiPC, {Instr[31:12],12'b0}, Instr[5], LuiAuiOut);

//Result Logic
mux4 #(32)     resultmux(ALUResult, FinalLoad, PCPlus4, LuiAuiOut, ResultSrc, Result);

//Store word logic
mux3 #(32)     writeDataMux({{24{Reg_out[7]}},Reg_out[7:0]}, {{16{Reg_out[15]}},Reg_out[15:0]}, Reg_out, Instr[13:12], WriteData);

//Load word Logic
mux3 #(32)     loadSignedmux({{24{ReadData[7]}},ReadData[7:0]}, {{16{ReadData[15]}},ReadData[15:0]}, ReadData, Instr[13:12], loadSigned);
mux2 #(32)     loadUnsignedmux({24'b0,ReadData[7:0]}, {16'b0,ReadData[15:0]}, Instr[12], loadUnsigned);
mux2 #(32)     loadFinalmux(loadSigned, loadUnsigned, Instr[14], FinalLoad);

assign Mem_WrData = WriteData;
assign Mem_WrAddr = ALUResult;

endmodule

