`timescale 1ns/1ps

module tb_naomi_tipo_i;
    reg         clk;
    reg  [5:0]  opcode;
    reg  [15:0] imm16;
    reg  [31:0] addr_mem;
    reg  [31:0] write_data_mem;

    wire        reg_dst, jump, branch, mem_read, mem_to_reg;
    wire [2:0]  alu_op;
    wire        mem_write, alu_src, reg_write, ext_mode;
    wire [31:0] ext_imm32;
    wire [31:0] mem_read_data;
    wire [4:0]  write_reg_addr;
    wire [31:0] write_back_data;

    // Instancias de tus 4 modulos
    control_unit u_ctrl (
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

    sign_extender u_ext (
        .imm_in   (imm16),
        .ext_mode (ext_mode),
        .imm_out  (ext_imm32)
    );

    data_memory u_ram (
        .clk        (clk),
        .mem_read   (mem_read),
        .mem_write  (mem_write),
        .addr       (addr_mem),
        .write_data (write_data_mem),
        .read_data  (mem_read_data)
    );

    mux2 #(.WIDTH(5)) u_mux_dst (
        .d0  (5'd8),
        .d1  (5'd10),
        .sel (reg_dst),
        .y   (write_reg_addr)
    );

    mux2 #(.WIDTH(32)) u_mux_wb (
        .d0  (32'h0000_0011),
        .d1  (mem_read_data),
        .sel (mem_to_reg),
        .y   (write_back_data)
    );

    // Reloj de 10 ns
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Pruebas de tus 6 casos Tipo I
    initial begin
        addr_mem = 32'd0;
        write_data_mem = 32'd0;

        // 1. addi con inmediato negativo (-5 = 16'hFFFB) -> extiende signo a fffffffb
        opcode = 6'b001000; imm16 = 16'hFFFB; #10;
        $display("ADDI (-5)   | ext_mode=%b | ext_imm32=%h (Esperado: fffffffb)", ext_mode, ext_imm32);

        // 2. slti con inmediato negativo (-2 = 16'hFFFE) -> extiende signo a fffffffe
        opcode = 6'b001010; imm16 = 16'hFFFE; #10;
        $display("SLTI (-2)   | ext_mode=%b | ext_imm32=%h (Esperado: fffffffe)", ext_mode, ext_imm32);

        // 3. andi con bit 15 en 1 (16'h8005) -> extiende con ceros a 00008005
        opcode = 6'b001100; imm16 = 16'h8005; #10;
        $display("ANDI (8005) | ext_mode=%b | ext_imm32=%h (Esperado: 00008005)", ext_mode, ext_imm32);

        // 4. ori con bit 15 en 1 (16'hF0F0) -> extiende con ceros a 0000f0f0
        opcode = 6'b001101; imm16 = 16'hF0F0; #10;
        $display("ORI (F0F0)  | ext_mode=%b | ext_imm32=%h (Esperado: 0000f0f0)", ext_mode, ext_imm32);

        // 5. sw: guarda 32'h0000_002A (42) en direccion 8
        opcode = 6'b101011; imm16 = 16'd8; addr_mem = 32'd8; write_data_mem = 32'h0000_002A; #10;

        // 6. lw: lee direccion 8 -> devuelve 0000002a y lo pasa por Mux1
        opcode = 6'b100011; imm16 = 16'd8; addr_mem = 32'd8; #10;
        $display("LW dir 8    | mem_read=%b | write_back_data=%h (Esperado: 0000002a)", mem_read, write_back_data);

        $stop;
    end
endmodule