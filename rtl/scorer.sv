// Baseline: three parallel multipliers, one registered output. See domain/spec.md.
module scorer (
    input  logic              clk,
    input  logic              rst_n,
    input  logic              in_valid,
    input  logic        [7:0] s0, s1, s2,
    input  logic signed [7:0] w0, w1, w2,
    output logic              out_valid,
    output logic        [7:0] score
);
    logic signed [16:0] p0, p1, p2;
    logic signed [17:0] acc, shifted;
    logic        [7:0]  sat;

    assign p0 = $signed({1'b0, s0}) * w0;
    assign p1 = $signed({1'b0, s1}) * w1;
    assign p2 = $signed({1'b0, s2}) * w2;
    assign acc     = p0 + p1 + p2 + 18'sd64;
    assign shifted = acc >>> 7;
    assign sat = (shifted < 0)       ? 8'd0   :
                 (shifted > 18'sd255) ? 8'd255 : shifted[7:0];

    always_ff @(posedge clk) begin
        if (!rst_n) begin
            out_valid <= 1'b0;
            score     <= 8'd0;
        end else begin
            out_valid <= in_valid;
            if (in_valid) score <= sat;
        end
    end
endmodule
