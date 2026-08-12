
`timescale 1ns/1ps

module histogram_generator_tb;

    reg clk;
    reg reset;
    reg [3:0] data;

    wire [7:0] histogram [0:15];

    integer i;

    // Instantiate Histogram Generator
    histogram_generator uut (
        .clk(clk),
        .reset(reset),
        .data(data),
        .histogram(histogram)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk = 1'b0;
        reset = 1'b1;
        data = 4'd0;

        // Reset the histogram
        #10;

        reset = 1'b0;

        // Input sequence
        data = 4'd3;
        #10;

        data = 4'd5;
        #10;

        data = 4'd3;
        #10;

        data = 4'd2;
        #10;

        data = 4'd3;
        #10;

        data = 4'd5;
        #10;

        data = 4'd7;
        #10;

        data = 4'd2;
        #10;

        data = 4'd3;
        #10;

        data = 4'd5;
        #10;

        // Display histogram
        $display("---------------------------------------");
        $display("        4-BIT HISTOGRAM GENERATOR");
        $display("---------------------------------------");
        $display(" Value | Occurrences");
        $display("---------------------------------------");

        for (i = 0; i < 16; i = i + 1) begin
            $display("   %2d  |     %2d", i, histogram[i]);
        end

        $display("---------------------------------------");

        $finish;

    end

endmodule