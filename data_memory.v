`timescale 1ns/1ps

module data_memory #(
    parameter MEM_WORDS = 256,
    parameter INIT_FILE = ""
)(
    input  wire        clk,
    input  wire        mem_read,
    input  wire        mem_write,
    input  wire [31:0] addr,
    input  wire [31:0] write_data,
    output wire [31:0] read_data
);
    reg [31:0] ram [0:MEM_WORDS-1];

    integer i;
    initial begin
        for (i = 0; i < MEM_WORDS; i = i + 1) begin
            ram[i] = 32'h0000_0000;
        end
        if (INIT_FILE != "") begin
            $readmemh(INIT_FILE, ram);
        end
    end

    // Escritura sincrona en flanco de subida (monociclo, sin buffers)
    always @(posedge clk) begin
        if (mem_write) begin
            ram[addr[9:2]] <= write_data; // addr[9:2] = addr / 4 alineado a palabra
        end
    end

    // Lectura combinacional
    assign read_data = (mem_read) ? ram[addr[9:2]] : 32'h0000_0000;
endmodule
