`timescale 1ns/1ps

module priority_encoder_4to2_tb;

    reg  [3:0] I;
    wire [1:0] Y;
    wire       Valid;

    // Instantiate the priority encoder
    priority_encoder_4to2 uut (
        .I(I),
        .Y(Y),
        .Valid(Valid)
    );

    // Generate waveform
    initial begin
        $dumpfile("priority_encoder_4to2.vcd");
        $dumpvars(0, priority_encoder_4to2_tb);
    end

    initial begin

        $display("==============================================");
        $display("        4-TO-2 PRIORITY ENCODER TEST");
        $display("==============================================");

        // Test 1: No input active
        I = 4'b0000;
        #10;

        $display("I=%b -> Y=%b Valid=%b",
                 I, Y, Valid);

        // Test 2: I[0] active
        I = 4'b0001;
        #10;

        $display("I=%b -> Y=%b Valid=%b",
                 I, Y, Valid);

        // Test 3: I[1] active
        I = 4'b0010;
        #10;

        $display("I=%b -> Y=%b Valid=%b",
                 I, Y, Valid);

        // Test 4: I[2] active
        I = 4'b0100;
        #10;

        $display("I=%b -> Y=%b Valid=%b",
                 I, Y, Valid);

        // Test 5: I[3] active
        I = 4'b1000;
        #10;

        $display("I=%b -> Y=%b Valid=%b",
                 I, Y, Valid);

        // Test 6: I[3] and I[1] active
        // I[3] has higher priority
        I = 4'b1010;
        #10;

        $display("I=%b -> Y=%b Valid=%b",
                 I, Y, Valid);

        // Test 7: I[2] and I[0] active
        // I[2] has higher priority
        I = 4'b0101;
        #10;

        $display("I=%b -> Y=%b Valid=%b",
                 I, Y, Valid);

        // Test 8: All inputs active
        // I[3] has highest priority
        I = 4'b1111;
        #10;

        $display("I=%b -> Y=%b Valid=%b",
                 I, Y, Valid);

        // Test 9: I[2] and I[1] active
        I = 4'b0110;
        #10;

        $display("I=%b -> Y=%b Valid=%b",
                 I, Y, Valid);

        $display("==============================================");
        $display("              TEST COMPLETE");
        $display("==============================================");

        $finish;
    end

endmodule
