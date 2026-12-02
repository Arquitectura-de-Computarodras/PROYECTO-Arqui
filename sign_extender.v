`timescale 1ns/1ps

module sign_extender (
    input  wire [15:0] imm_in,
    input  wire        ext_mode,   // 0: signo, 1: ceros
    output wire [31:0] imm_out
);
    assign imm_out = (ext_mode) ? {16'h0000, imm_in} : {{16{imm_in[15]}}, imm_in};
endmodule
