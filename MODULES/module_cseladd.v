module add16 ( input[15:0] a, input[15:0] b, input cin, output[15:0] sum, output cout );

endmodule


module top_module (
    input [31:0] a,
    input [31:0] b,
    output [31:0] sum
);
    wire [15:0] w1, w2, w3;
    wire cout1, cout2, cout3;

    add16 inst1 (a[15:0],  b[15:0],  1'b0,  w1, cout1);
    add16 inst2 (a[31:16], b[31:16], 1'b0,  w2, cout2);
    add16 inst3 (a[31:16], b[31:16], 1'b1,  w3, cout3);

    always @(*) begin
        case (cout1)
            1'b0: sum = {w2, w1};
            1'b1: sum = {w3, w1};
        endcase
    end
endmodule