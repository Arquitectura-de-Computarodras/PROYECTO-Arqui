`timescale 1ns/1ps

//Ajustar lo nombres CRISTIAN Y NAOMI
module tb_flujo_rij;
    reg         clk;
    reg         rst;
    wire [31:0] pc_debug;
    wire [31:0] instr_debug;
    wire [31:0] alu_result_debug;

  //Ajustar lo nombres CRISTIAN Y NAOMI
    MIPS_M #(
        .INIT_FILE ("programa_rij.hex")
    ) dut (
        .clk              (clk),
        .rst              (rst),
        .pc_debug         (pc_debug),
        .instr_debug      (instr_debug),
        .alu_result_debug (alu_result_debug)
    );

    // Reloj de 10 ns 
    initial begin
        clk = 1'b0;
        forever #5 clk = ~clk;
    end

    // Secuencia de reset y monitoreo de ciclos
    initial begin
        rst = 1'b1;
        #12;
        rst = 1'b0;

        // Ejecutar suficientes ciclos para observar R, I, beq tomado/no tomado y j
        #200;
        $display("Simulacion completada en t=%0t ns | PC final=%h", $time, pc_debug);
        $finish;
    end

    always @(posedge clk) begin
        if (!rst) begin
            $display("t=%0t ns | PC=%h | Instr=%h | ALU_Result=%h",
                     $time, pc_debug, instr_debug, alu_result_debug); //Ajustar lo nombres CRISTIAN Y NAOMI 
        end
    end
endmodule
