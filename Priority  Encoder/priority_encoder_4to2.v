`timescale 1ns/1ps

module priority_encoder_4to2 (
    input  [3:0] I,
    output reg [1:0] Y,
    output reg       Valid
);

    always @(*) begin

        // Default values
        Y     = 2'b00;
        Valid = 1'b0;

        // Priority: I[3] > I[2] > I[1] > I[0]

        if (I[3]) begin
            Y     = 2'b11;
            Valid = 1'b1;
        end
        else if (I[2]) begin
            Y     = 2'b10;
            Valid = 1'b1;
        end
        else if (I[1]) begin
            Y     = 2'b01;
            Valid = 1'b1;
        end
        else if (I[0]) begin
            Y     = 2'b00;
            Valid = 1'b1;
        end

    end

endmodule
