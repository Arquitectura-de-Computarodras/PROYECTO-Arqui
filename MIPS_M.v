`timescale 1ns/1ps

module MIPS_M #(
    parameter INIT_FILE = "programa_rij.hex"
)(
    input  wire        clk,
    input  wire        rst,
    output wire [31:0] pc_debug,
    output wire [31:0] instr_debug,  //AJUSTAR NOMBRES
    output wire [31:0] alu_result_debug
);
    //AJUSTAR NOMBRES
    wire [31:0] pc_current;
    wire [31:0] pc_next;
    wire [31:0] pc_plus_4;
    wire [31:0] instruction;

    // Campos de instruccion MIPS
    //AJUSTAR NOMBRES
    wire [5:0]  opcode     = instruction[31:26];
    wire [4:0]  rs         = instruction[25:21];
    wire [4:0]  rt         = instruction[20:16];
    wire [4:0]  rd         = instruction[15:11];
    wire [15:0] imm16      = instruction[15:0];
    wire [5:0]  funct      = instruction[5:0];
    wire [25:0] jump_index = instruction[25:0];

    // Señales de control ajustar nombres 
    wire        reg_dst;
    wire        jump;
    wire        branch;
    wire        mem_read;
    wire        mem_to_reg;
    wire [2:0]  alu_op;
    wire        mem_write;
    wire        alu_src;
    wire        reg_write;
    wire        ext_mode;   // 0: extender con signo, 1: extender con ceros (si aplica)

    wire [3:0]  alu_control;
    wire [4:0]  write_reg_addr;
    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [31:0] ext_imm32;
    wire [31:0] alu_b_input;
    wire [31:0] alu_result;
    wire        alu_zero;
    wire [31:0] mem_read_data;
    wire [31:0] write_back_data;

    // 1. PC y PC + 4
    pc u_pc (
        .clk     (clk),
        .rst     (rst),
        .pc_next (pc_next),
        .pc_out  (pc_current)
    );

    pc_add4 u_pc_add4 (
        .pc_in       (pc_current),
        .pc_plus_4 (pc_plus_4)
    );

    // 2. Memoria de Instrucciones
    instruction_memory #(
        .MEM_WORDS (256),
        .INIT_FILE (INIT_FILE)
    ) u_imem (
        .addr        (pc_current),
        .instruction (instruction)
    );

    // 3. Logica de saltos (Branch / Jump)
    jump_branch_logic u_jump_branch (
        .pc_plus_4    (pc_plus_4),
        .sign_ext_imm (ext_imm32),
        .instr_index  (jump_index),
        .branch       (branch),
        .zero         (alu_zero),
        .jump         (jump),
        .branch_target(),
        .jump_target  (),
        .pc_next      (pc_next),
        .branch_taken ()
    );

    // Instancias de modulos NAOMI --------------<
    // control_unit u_control (...)
    control_unit u_control (
        .opcode     (opcode),
        .reg_dst    (reg_dst),
        .jump       (jump),
        .branch     (branch),
        .mem_read   (mem_read),
        .mem_to_reg (mem_to_reg),
        .alu_op     (alu_op),
        .mem_write  (mem_write),
        .alu_src    (alu_src),
        .reg_write  (reg_write),
        .ext_mode   (ext_mode)
    );
    
    // sign_extender u_sign_ext (...)
    sign_extender u_sign_ext (
        .imm_in   (imm16),
        .ext_mode (ext_mode),
        .imm_out  (ext_imm32)
    );

    mux2 #(.WIDTH(5)) u_mux_reg_dst (
        .d0  (rt),
        .d1  (rd),
        .sel (reg_dst),
        .y   (write_reg_addr)
    );
    
    // data_memory u_dmem (...)
    data_memory #(
        .MEM_WORDS (256),
        .INIT_FILE ("")
    ) u_dmem (
        .clk        (clk),
        .mem_read   (mem_read),
        .mem_write  (mem_write),
        .addr       (alu_result),
        .write_data (read_data2),
        .read_data  (mem_read_data)
    );

    mux2 #(.WIDTH(32)) u_mux_mem_to_reg (
        .d0  (alu_result),
        .d1  (mem_read_data),
        .sel (mem_to_reg),
        .y   (write_back_data)
    );
    
    // Instancias de modulos CRISTIAN --------------<
    // register_file u_regfile (...)
    // mux2 #(.WIDTH(32)) u_mux_alu_src (...)
    // alu_control u_alu_ctrl (...)
    // alu_32 u_alu (...)


    assign pc_debug         = pc_current;
    assign instr_debug      = instruction;
    assign alu_result_debug = alu_result;
endmodule
