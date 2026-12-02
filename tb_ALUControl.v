
`timescale 1ns/1ps

module tb_ALUControl;

    reg [1:0] ALUOp;
    reg [5:0] funct;

    wire [3:0] ALUControl;

    // conexion de ALU Control
    ALUControl control(
        .ALUOp(ALUOp),
        .funct(funct),
        .ALUControl(ALUControl)
    );

    initial begin

        ALUOp = 2'b10;
        funct = 0;

        // prueba 1: add
        #10;
        funct = 6'b100000;
        #5;
        $display("Prueba ADD: ALUControl = %b", ALUControl);

        if (ALUControl == 4'b0010)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        // prueba 2: sub
        #10;
        funct = 6'b100010;
        #5;
        $display("Prueba SUB: ALUControl = %b", ALUControl);

        if (ALUControl == 4'b0110)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        // prueba 3: slt
        #10;
        funct = 6'b101010;
        #5;
        $display("Prueba SLT: ALUControl = %b", ALUControl);

        if (ALUControl == 4'b0111)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        // prueba 4: or
        #10;
        funct = 6'b100101;
        #5;
        $display("Prueba OR: ALUControl = %b", ALUControl);

        if (ALUControl == 4'b0001)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        // prueba 5: and
        #10;
        funct = 6'b100100;
        #5;
        $display("Prueba AND: ALUControl = %b", ALUControl);

        if (ALUControl == 4'b0000)
            $display("RESULTADO: CORRECTO");
        else
            $display("RESULTADO: ERROR");

        $display("Fin de las pruebas");

        $finish;

    end

endmodule

