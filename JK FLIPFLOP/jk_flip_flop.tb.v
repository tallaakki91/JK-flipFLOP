`timescale 1ns/1ps

module jk_flip_flop_tb;

    reg clk;
    reg reset;
    reg j;
    reg k;

    wire q;
    wire q_bar;

    jk_flip_flop uut (
        .clk(clk),
        .reset(reset),
        .j(j),
        .k(k),
        .q(q),
        .q_bar(q_bar)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin
        $dumpfile("simulation/waveform.vcd");
        $dumpvars(0, jk_flip_flop_tb);

        clk = 0;
        reset = 1;
        j = 0;
        k = 0;

        // Reset
        #10;
        reset = 0;

        // J=0, K=0 -> No Change
        j = 0;
        k = 0;
        #10;

        // J=0, K=1 -> Reset
        j = 0;
        k = 1;
        #10;

        // J=1, K=0 -> Set
        j = 1;
        k = 0;
        #10;

        // J=1, K=1 -> Toggle
        j = 1;
        k = 1;
        #20;

        $finish;
    end

    initial begin
        $monitor("Time=%0t | Reset=%b | J=%b | K=%b | Q=%b | Q_bar=%b",
                 $time, reset, j, k, q, q_bar);
    end

endmodule