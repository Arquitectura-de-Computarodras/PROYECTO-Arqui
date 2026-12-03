`timescale 1ns/1ps

module jump_branch_logic (
    input  wire [31:0] pc_plus_4,
    input  wire [31:0] sign_ext_imm,
    input  wire [25:0] instr_index,
    input  wire        branch,
    input  wire        zero,
    input  wire        jump,
    output wire [31:0] branch_target,
    output wire [31:0] jump_target,
    output wire [31:0] pc_next,
    output wire        branch_taken
);
    wire [31:0] pc_after_branch;

    // Destino beq
    assign branch_target = pc_plus_4 + (sign_ext_imm << 2);
    assign branch_taken  = branch & zero;

    // Destino j
    assign jump_target = {pc_plus_4[31:28], instr_index, 2'b00};

    // Mux4 (Branch) y Mux5 (Jump)
    assign pc_after_branch = (branch_taken) ? branch_target : pc_plus_4;
    assign pc_next         = (jump) ? jump_target : pc_after_branch;
endmodule
