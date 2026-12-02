`timescale 1ns/1ps

module pc_add4 (
    input  wire [31:0] pc_in,
    output wire [31:0] pc_plus_4
);
    assign pc_plus_4 = pc_in + 32'd4;
endmodule
