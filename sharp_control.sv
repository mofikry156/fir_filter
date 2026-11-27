module sharp_control #(parameter int DELAY = 6) (
    input  logic clk,
    input  logic reset,   // unused, kept to match the VHDL interface
    input  logic vs_in, hs_in, de_in,
    output logic vs_out, hs_out, de_out
);

    logic [DELAY-1:0] vs_delay, hs_delay, de_delay;

    always_ff @(posedge clk) begin
        // shift in the new bit; the cast drops the oldest one
        vs_delay <= DELAY'({vs_delay, vs_in});
        hs_delay <= DELAY'({hs_delay, hs_in});
        de_delay <= DELAY'({de_delay, de_in});
    end

    assign vs_out = vs_delay[DELAY-1];
    assign hs_out = hs_delay[DELAY-1];
    assign de_out = de_delay[DELAY-1];

endmodule