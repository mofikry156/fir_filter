module sharp_arith (
    input  wire       clk,rst,
    input  wire [7:0] tap_m3, tap_m1, tap_00, tap_p1, tap_p3,
    output reg  [7:0] data_out
);

    wire signed [15:0] m3  = {8'b0, tap_m3};
    wire signed [15:0] m1  = {8'b0, tap_m1};
    wire signed [15:0] c0  = {8'b0, tap_00};
    wire signed [15:0] p1  = {8'b0, tap_p1};
    wire signed [15:0] p3  = {8'b0, tap_p3};

    wire signed [15:0] mult48   = (c0 <<< 3'd5) + (c0 <<< 3'd4);   // 48 * c0
    wire signed [15:0] mult9_m1 = (m1 <<< 2'd3) + m1;           // 9 * m1
    wire signed [15:0] mult9_p1 = (p1 <<< 2'd3) + p1;           // 9 * p1

    wire signed [15:0] sum = (m3 - mult9_m1 + mult48 - mult9_p1 + p3 + 16'sd16) >>> 3'd5;  // /32

    always @(posedge clk, posedge rst) begin
		if(rst)
		data_out<=0;
		else
		begin
        if (sum > 255)     data_out <= 8'd255;
        else if (sum < 0)  data_out <= 8'd0;
        else               data_out <= sum[7:0];
    end
	 end

endmodule