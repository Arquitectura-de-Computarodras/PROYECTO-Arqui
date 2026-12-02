
module ALU(
    input [31:0] A,
    input [31:0] B,
    input [3:0] ALUControl,

    output reg [31:0] Result,
    output Zero
);

    always @(*) begin

        case (ALUControl)

            // suma
            4'b0010:
                Result = A + B;

            // resta
            4'b0110:
                Result = A - B;

            // comparacion menor que
            4'b0111: begin
                if ($signed(A) < $signed(B))
                    Result = 32'd1;
                else
                    Result = 32'd0;
            end

            // operacion OR
            4'b0001:
                Result = A | B;

            // operacion AND
            4'b0000:
                Result = A & B;

            // valor predeterminado
            default:
                Result = 32'd0;

        endcase

    end

    assign Zero = (Result == 32'd0);

endmodule

