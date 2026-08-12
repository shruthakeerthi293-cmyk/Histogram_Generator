
---

# 2. `histogram_generator.v`

```verilog
module histogram_generator (
    input        clk,
    input        reset,
    input  [3:0] data,

    output reg [7:0] histogram [0:15]
);

    integer i;

    always @(posedge clk) begin

        if (reset) begin

            // Clear all histogram bins
            for (i = 0; i < 16; i = i + 1) begin
                histogram[i] <= 8'd0;
            end

        end
        else begin

            // Increment the bin corresponding to input data
            histogram[data] <= histogram[data] + 1'b1;
        end

    end

endmodule