`timescale 1ns/1ps

module instruction_memory #(
    parameter MEM_WORDS = 256,
    parameter INIT_FILE = ""
)(
    input  wire [31:0] addr,        
    output wire [31:0] instruction
);
    reg [31:0] rom [0:MEM_WORDS-1];

    integer i;
    initial begin
        for (i = 0; i < MEM_WORDS; i = i + 1) begin
            rom[i] = 32'h0000_0000;
        end
        if (INIT_FILE != "") begin
            $readmemh(INIT_FILE, rom);
        end
    end

    // Direccion de palabra: addr[31:2] equivale a addr / 4
    assign instruction = rom[addr[31:2]];
endmodule
