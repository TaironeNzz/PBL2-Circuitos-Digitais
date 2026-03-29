module clock_divisor(
	input  wire clk_in,
   input  wire reset,
   output reg  clk_out
);

	always @(negedge clk_in) begin
		 if (reset)
			  clk_out <= 0;
		 else
			  clk_out <= ~clk_out;
	end

endmodule
