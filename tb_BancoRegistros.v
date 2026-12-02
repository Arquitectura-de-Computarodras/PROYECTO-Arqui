
`timescale 1ns/1ps

module tb_BancoRegistros;

    reg clk;
    reg RegWrite;

    reg [4:0] ReadReg1;
    reg [4:0] ReadReg2;
    reg [4:0] WriteReg;

    reg [31:0] WriteData;

    wire [31:0] ReadData1;
    wire [31:0] ReadData2;

    // conexion del banco de registros
    BancoRegistros banco(
        .clk(clk),
        .RegWrite(RegWrite),
        .ReadReg1(ReadReg1),
        .ReadReg2(ReadReg2),
        .WriteReg(WriteReg),
        .WriteData(WriteData),
        .ReadData1(ReadData1),
        .ReadData2(ReadData2)
    );

    // generacion del reloj
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        RegWrite = 0;

        ReadReg1 = 0;
        ReadReg2 = 0;
        WriteReg = 0;
        WriteData = 0;

        // prueba 1: escribir 10 en registro 1
        #2;
        RegWrite = 1;
        WriteReg = 1;
        WriteData = 32'd10;

        #10;

        // prueba 2: escribir 20 en registro 2
        WriteReg = 2;
        WriteData = 32'd20;

        #10;

        // prueba 3: leer ambos registros
        RegWrite = 0;
        ReadReg1 = 1;
        ReadReg2 = 2;

        #2;

        $display("Prueba de lectura:");
        $display("Registro 1 = %d", ReadData1);
        $display("Registro 2 = %d", ReadData2);

        if (ReadData1 == 10 && ReadData2 == 20)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        // prueba 4: intentar escribir en zero
        RegWrite = 1;
        WriteReg = 0;
        WriteData = 32'd99;

        #10;

        RegWrite = 0;
        ReadReg1 = 0;

        #2;

        $display("Prueba de registro zero:");
        $display("Registro 0 = %d", ReadData1);

        if (ReadData1 == 0)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        $display("Fin de las pruebas");

        $finish;

    end

endmodule

