module full_adder (
    input  wire a,
    input  wire b,
    input  wire cin,
    output wire sum,
    output wire cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (b & cin) | (a & cin);
endmodule

module top_module (
    input  [99:0] a, b,
    input         cin,
    output [99:0] cout,
    output [99:0] sum
);
    full_adder fa0 (
        .a    (a[0]),
        .b    (b[0]),
        .cin  (cin),
        .sum  (sum[0]),
        .cout (cout[0])
    );

    genvar i;
    generate
        for (i = 1; i < 100; i = i + 1) begin : gen_fa
            full_adder fa_i (
                .a    (a[i]),
                .b    (b[i]),
                .cin  (cout[i - 1]),
                .sum  (sum[i]),
                .cout (cout[i])
            );
        end
    endgenerate
endmodule