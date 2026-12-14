module add16 ( input[15:0] a, input[15:0] b, input cin, output[15:0] sum, output cout );

endmodule


module top_module(
    input [31:0] a,
    input [31:0] b,
    input sub,
    output [31:0] sum
);
    wire [15:0] w1,w2;
    wire [31:0] in;
    wire cout1,cout2;
    assign in=b^{32{sub}};
    add16 inst1(a[15:0],in[15:0],sub,w1,cout1);
    add16 inst2(a[31:16],in[31:16],cout1,w2,cout2);
    assign sum={w2,w1};
endmodule