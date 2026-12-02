module BancoRegistros(
    input clk,
    input RegWrite,

    input [4:0] ReadReg1,
    input [4:0] ReadReg2,
    input [4:0] WriteReg,

    input [31:0] WriteData,

    output reg [31:0] ReadData1,
    output reg [31:0] ReadData2
);

    reg [31:0] registros [0:31];

    // lectura del primer registro
    always @(*) begin
        if (ReadReg1 == 5'd0)
            ReadData1 = 32'd0;
        else
            ReadData1 = registros[ReadReg1];
    end

    // lectura del segundo registro
    always @(*) begin
        if (ReadReg2 == 5'd0)
            ReadData2 = 32'd0;
        else
            ReadData2 = registros[ReadReg2];
    end

    // escritura de datos
    always @(posedge clk) begin
        if (RegWrite && WriteReg != 5'd0)
            registros[WriteReg] <= WriteData;
    end

endmodule

