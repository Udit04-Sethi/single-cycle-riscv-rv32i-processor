// branch controller for branching
module branch_decoder(
    input [2:0] funct3,
    input Zero, unsignSign, signSign,
    output reg branch
);

always @(*)begin

    case(funct3)
    3'b000: branch <= Zero; // beq
    3'b001: branch <= ~Zero; // bne
    3'b100: branch <= signSign; // blt
    3'b101: branch <= ~signSign; // bge
    3'b110: branch <= unsignSign; // blteu
    3'b111: branch <= ~unsignSign; // bgeu
    default: branch <= 0;

    endcase
end


endmodule