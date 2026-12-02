
module ALUControl(
    input [1:0] ALUOp,
    input [5:0] funct,

    output reg [3:0] ALUControl
);

    always @(*) begin

        case (ALUOp)

            // operaciones de suma
            2'b00:
                ALUControl = 4'b0010;

            // operaciones de resta
            2'b01:
                ALUControl = 4'b0110;

            // instrucciones tipo R
            2'b10: begin

                case (funct)

                    // add
                    6'b100000:
                        ALUControl = 4'b0010;

                    // sub
                    6'b100010:
                        ALUControl = 4'b0110;

                    // slt
                    6'b101010:
                        ALUControl = 4'b0111;

                    // or
                    6'b100101:
                        ALUControl = 4'b0001;

                    // and
                    6'b100100:
                        ALUControl = 4'b0000;

                    default:
                        ALUControl = 4'b0000;

                endcase

            end

            default:
                ALUControl = 4'b0010;

        endcase

    end

endmodule

