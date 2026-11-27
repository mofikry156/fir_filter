module tb();


 logic [7:0] data_in;
 logic clk,rst;
 logic write_en;
 logic [7:0] data_out;
 
 
 line_mem u_line_mem (.*);
 
 
 always
 begin
 clk=1'b0;
 #5;
 clk=1'b1;
 #5;
 end
 
 initial 
 begin
 rst=1'b1;
 write_en =1'b0;
 #10;
 rst = 1'b0;
 for (int i=0;i<4000;i++)
 begin
 @(negedge clk);
 begin
 write_en = 1'b1;
 data_in = i;
 #5;
 end
 end
 $finish;
 
 end
 
 endmodule
 