`timescale 1ns/1ps

module tb_Mux3;

    reg [31:0] ReadData2;
    reg [31:0] Immediate;
    reg ALUSrc;

    wire [31:0] MuxResult;

    // conexion del Mux3
    Mux3 mux(
        .ReadData2(ReadData2),
        .Immediate(Immediate),
        .ALUSrc(ALUSrc),
        .MuxResult(MuxResult)
    );

    initial begin

        // valores iniciales
        ReadData2 = 0;
        Immediate = 0;
        ALUSrc = 0;

        // prueba 1: seleccionar registro
        #10;
        ReadData2 = 32'd25;
        Immediate = 32'd50;
        ALUSrc = 0;

        #5;
        $display("Prueba registro: %d", MuxResult);

        if (MuxResult == 32'd25)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        // prueba 2: seleccionar inmediato
        #10;
        ALUSrc = 1;

        #5;
        $display("Prueba inmediato: %d", MuxResult);

        if (MuxResult == 32'd50)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        // prueba 3: cambiar valores de entrada
        #10;
        ReadData2 = 32'd100;
        Immediate = 32'd200;
        ALUSrc = 0;

        #5;
        $display("Prueba segundo registro: %d", MuxResult);

        if (MuxResult == 32'd100)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        // prueba 4: seleccionar inmediato negativo
        #10;
        Immediate = -32'sd10;
        ALUSrc = 1;

        #5;
        $display("Prueba inmediato negativo: %d", $signed(MuxResult));

        if (MuxResult == -32'sd10)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        $display("Fin de las pruebas");

        $finish;

    end

endmodule

