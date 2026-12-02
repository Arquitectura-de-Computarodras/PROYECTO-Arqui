
`timescale 1ns/1ps

module tb_ALU;

    reg [31:0] A;
    reg [31:0] B;
    reg [3:0] ALUControl;

    wire [31:0] Result;
    wire Zero;

    // conexion de la ALU
    ALU alu(
        .A(A),
        .B(B),
        .ALUControl(ALUControl),
        .Result(Result),
        .Zero(Zero)
    );

    initial begin

        // valores iniciales
        A = 0;
        B = 0;
        ALUControl = 0;

        // prueba 1: suma
        #10;
        A = 32'd10;
        B = 32'd5;
        ALUControl = 4'b0010;

        #5;
        $display("Prueba ADD: %d + %d = %d", A, B, Result);

        // prueba 2: resta
        #10;
        A = 32'd10;
        B = 32'd5;
        ALUControl = 4'b0110;

        #5;
        $display("Prueba SUB: %d - %d = %d", A, B, Result);

        // prueba 3: SLT verdadero
        #10;
        A = 32'd5;
        B = 32'd10;
        ALUControl = 4'b0111;

        #5;
        $display("Prueba SLT verdadera: %d", Result);

        // prueba 4: SLT falso
        #10;
        A = 32'd10;
        B = 32'd5;
        ALUControl = 4'b0111;

        #5;
        $display("Prueba SLT falsa: %d", Result);

        // prueba 5: OR
        #10;
        A = 32'd10;
        B = 32'd5;
        ALUControl = 4'b0001;

        #5;
        $display("Prueba OR: %d", Result);

        // prueba 6: AND
        #10;
        A = 32'd10;
        B = 32'd5;
        ALUControl = 4'b0000;

        #5;
        $display("Prueba AND: %d", Result);

        // prueba adicional: bandera Zero
        #10;
        A = 32'd10;
        B = 32'd10;
        ALUControl = 4'b0110;

        #5;
        $display("Prueba Zero: Resultado = %d, Zero = %b",
                 Result, Zero);

        $finish;

    end

endmodule

