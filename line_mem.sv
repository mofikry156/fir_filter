module line_mem (
    input  logic [7:0] data_in,
    input  logic       clk, rst,
    input  logic       write_en,
    output logic [7:0] data_out
);

    logic [7:0]  mem_line [0:1279];
    logic [10:0] read_ptr, write_ptr;

    initial begin
        for (int i = 0; i < 1280; i++)
            mem_line[i] = '0;
    end

    always_ff @(posedge clk, posedge rst) begin
        if (rst) begin
            read_ptr  <= 11'd1;
            write_ptr <= 11'd0;
        end
        else if (write_en) begin
            write_ptr <= read_ptr;
            if (read_ptr == 11'd1279)
                read_ptr <= 11'd0;
            else
                read_ptr <= read_ptr + 1'b1;
        end
    end

    always @(posedge clk) begin
        if (write_en) begin
            mem_line[write_ptr] <= data_in;
            data_out <= mem_line[read_ptr];
        end
    end

endmodule : line_mem