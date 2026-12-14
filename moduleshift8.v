module my_dff8 (
    input clk,
    input [7:0] d,
    output [7:0] q
);
endmodule

module top_module ( 
    input clk, 
    input [7:0] d, 
    input [1:0] sel, 
    output [7:0] q 
);
    wire [7:0] w1, w2, w3;
    reg [7:0] mux_out;

    my_dff8 inst1 (clk, d,  w1);
    my_dff8 inst2 (clk, w1, w2);
    my_dff8 inst3 (clk, w2, w3);

    always @(*) begin
        case (sel)
            2'd0: mux_out = d;
            2'd1: mux_out = w1;
            2'd2: mux_out = w2;
            2'd3: mux_out = w3;
        endcase
    end

    assign q = mux_out;
endmodule