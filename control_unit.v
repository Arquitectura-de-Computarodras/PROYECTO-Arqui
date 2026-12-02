//--- UNIDAD DE CONTROL :b

`timescale 1ns/1ps

module control_unit (
    input  wire [5:0] opcode,
    output reg        reg_dst,
    output reg        jump,
    output reg        branch,
    output reg        mem_read,
    output reg        mem_to_reg,
    output reg  [2:0] alu_op,
    output reg        mem_write,
    output reg        alu_src,
    output reg        reg_write,
    output reg        ext_mode    // 0: extender con signo, 1: extender con ceros
);
    always @* begin
        // Valores por defecto en 0 para evitar latches
        reg_dst    = 1'b0;
        jump       = 1'b0;
        branch     = 1'b0;
        mem_read   = 1'b0;
        mem_to_reg = 1'b0;
        alu_op     = 3'b000;
        mem_write  = 1'b0;
        alu_src    = 1'b0;
        reg_write  = 1'b0;
        ext_mode   = 1'b0;

        case (opcode)
            6'b000000: begin // Tipo R (add, sub, slt, and, or)
                reg_dst   = 1'b1;
                reg_write = 1'b1;
                alu_op    = 3'b010;
            end
            6'b100011: begin // lw
                alu_src    = 1'b1;
                mem_to_reg = 1'b1;
                reg_write  = 1'b1;
                mem_read   = 1'b1;
                ext_mode   = 1'b0; // signo
                alu_op     = 3'b000; // suma
            end
            6'b101011: begin // sw
                alu_src   = 1'b1;
                mem_write = 1'b1;
                ext_mode  = 1'b0; // signo
                alu_op    = 3'b000; // suma
            end
            6'b000100: begin // beq
                branch   = 1'b1;
                ext_mode = 1'b0; // signo
                alu_op   = 3'b001; // resta
            end
            6'b001000: begin // addi
                alu_src   = 1'b1;
                reg_write = 1'b1;
                ext_mode  = 1'b0; // signo
                alu_op    = 3'b000; // suma
            end
            6'b001010: begin // slti
                alu_src   = 1'b1;
                reg_write = 1'b1;
                ext_mode  = 1'b0; // signo
                alu_op    = 3'b101; // slt
            end
            6'b001100: begin // andi
                alu_src   = 1'b1;
                reg_write = 1'b1;
                ext_mode  = 1'b1; // ceros
                alu_op    = 3'b011; // and
            end
            6'b001101: begin // ori
                alu_src   = 1'b1;
                reg_write = 1'b1;
                ext_mode  = 1'b1; // ceros
                alu_op    = 3'b100; // or
            end
            6'b000010: begin // j
                jump = 1'b1;
            end
        endcase
    end
endmodule
