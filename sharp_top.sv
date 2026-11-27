module sharp (
    input  logic        clk,        // input clock 74.25 MHz, video 720p
    input  logic        reset_n,    // reset (invoked during configuration)
    input  logic [2:0]  enable_in,  // three slide switches

    // video in
    input  logic        vs_in,      // vertical sync
    input  logic        hs_in,      // horizontal sync
    input  logic        de_in,      // data enable is 1 for valid pixel
    input  logic [7:0]  r_in,       // red component of pixel
    input  logic [7:0]  g_in,       // green component of pixel
    input  logic [7:0]  b_in,       // blue component of pixel

    // video out
    output logic        vs_out,     // corresponding to video-in
    output logic        hs_out,
    output logic        de_out,
    output logic [7:0]  r_out,
    output logic [7:0]  g_out,
    output logic [7:0]  b_out,

    output logic        clk_o,      // output clock (do not modify)
    output logic [2:0]  led         
);

logic        reset;
logic [2:0]  enable;
logic        vs_0, hs_0, de_0,vs_1,hs_1,de_1;
logic [7:0]  r_0, g_0, b_0,r_1,g_1,b_1;

always_ff @(posedge clk) begin
    reset  <= ~reset_n;
    enable <= enable_in;
    vs_0   <= vs_in;
    hs_0   <= hs_in;
    de_0   <= de_in;
    r_0    <= r_in;    
    g_0    <= g_in;
    b_0    <= b_in;
end


sharp_slice r_slice (
    .clk      (clk),
    .rst      (reset),
    .write_en (de_0),
    .data_in  (r_0),
    .data_out (r_1)
);

sharp_slice g_slice (
    .clk      (clk),
    .rst      (reset),
    .write_en (de_0),
    .data_in  (g_0),
    .data_out (g_1)
);

sharp_slice b_slice (
    .clk      (clk),
    .rst      (reset),
    .write_en (de_0),
    .data_in  (b_0),
    .data_out (b_1)
);

sharp_control control (
    .clk    (clk),
    .vs_in  (vs_0),
    .hs_in  (hs_0),
    .de_in  (de_0),
    .vs_out (vs_1),
    .hs_out (hs_1),
    .de_out (de_1)
);

always_ff @(posedge clk) begin
    vs_out <= vs_1;
    hs_out <= hs_1;
    de_out <= de_1;
    r_out  <= r_1;
    g_out  <= g_1;
    b_out  <= b_1;
end

assign clk_o = clk;
assign led   = 3'b000;

endmodule