module sharp_slice (

input logic [7:0] data_in,
input logic clk,rst,
input logic write_en,
output logic [7:0] data_out
);




wire [7:0] v_tap [6:0];
wire [7:0] h_tap [6:0];
wire [7:0] h_v_tap;
assign v_tap[0] = data_in;


genvar i;
generate
	for(i=0;i<6;i=i+1)
	begin:v_tap1
		line_mem m (
			.clk(clk),
			.rst(rst),
			.write_en(write_en),
			.data_in(v_tap[i]),
			.data_out(v_tap[i+1])
			);
	end
	
endgenerate


sharp_arith m1 (
	.clk(clk),
	.rst(rst),
    .tap_m3(v_tap[0]), 
    .tap_m1(v_tap[2]),
    .tap_00(v_tap[3]), 
    .tap_p1(v_tap[4]), 
    .tap_p3(v_tap[6]),
    .data_out(h_v_tap)
	);

genvar j;

reg12 m4(
			.clk(clk),
			.rst(rst),
			.data_in(h_v_tap),
			.data_out(h_tap[0])
			);
			
generate
	for (j= 0; j < 6; j++) 
	begin:j1
		reg12 m3(
			.clk(clk),
			.rst(rst),
			.data_in(h_tap[j]),
			.data_out(h_tap[j+1])
			);
	end

endgenerate



sharp_arith m2 (
	.clk(clk),
	.rst(rst),
    .tap_m3(h_tap[0]), 
    .tap_m1(h_tap[2]),
    .tap_00(h_tap[3]), 
    .tap_p1(h_tap[4]), 
    .tap_p3(h_tap[6]),
    .data_out(data_out)
	);
	
	
endmodule