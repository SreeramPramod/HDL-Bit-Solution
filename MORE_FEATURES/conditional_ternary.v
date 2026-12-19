module top_module (
    input [7:0] a, b, c, d,
    output [7:0] min
);
    wire [7:0] min_ab;
    wire [7:0] min_abc;

    assign min_ab  = (a < b) ? a : b;
    assign min_abc = (min_ab < c) ? min_ab : c;
    assign min     = (min_abc < d) ? min_abc : d;
endmodule