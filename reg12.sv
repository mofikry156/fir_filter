module reg12 (
input logic clk,rst,
input logic [7:0] data_in,
output logic [7:0] data_out
);


always_ff @(posedge clk, posedge rst)
begin
if(rst)
data_out<='b0;
else
data_out<= data_in;
end
endmodule

