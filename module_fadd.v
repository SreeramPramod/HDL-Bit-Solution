module add1 ( input a, input b, input cin,   output sum, output cout );

assign sum=a^b^cin;
assign cout=(a&b)|(b&cin)|(cin&a);

endmodule

module add16 ( input[15:0] a, input[15:0] b, input cin, output[15:0] sum, output cout );
wire [16:0] c;
assign c[0]=cin;
assign cout=c[16];
genvar i;
generate
    for (i=0;i<16;i=i+1) begin : gen_fadd
      add1 inst(a[i],b[i],c[i],sum[i],c[i+1]);
    end
endgenerate

endmodule
module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire [15:0] w1,w2;
    wire cout1,cout2;
    add16 inst1(a[15:0],b[15:0],1'b0,w1,cout1);
    add16 inst2(a[31:16],b[31:16],cout1,w2,cout2);
    assign sum={w2,w1};
endmodule

