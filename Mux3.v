module Mux3(
    input [31:0] ReadData2,
    input [31:0] Immediate,
    input ALUSrc,

    output reg [31:0] MuxResult
);

    always @(*) begin

        if (ALUSrc == 1'b0)
            MuxResult = ReadData2;

        else
            MuxResult = Immediate;

    end

endmodule

