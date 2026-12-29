// 1-digit BCD full adder (base-10)
module bcd_fadd (
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output       cout,
    output [3:0] sum
);
    wire [4:0] temp_sum;
    assign temp_sum = a + b + cin;

    // If the binary sum exceeds 9, add 6 (4'd6) to adjust to BCD and generate carry
    assign {cout, sum} = (temp_sum > 5'd9) ? (temp_sum + 5'd6) : temp_sum;
endmodule

// 4-digit BCD ripple-carry adder
module top_module (
    input  [15:0] a, b,
    input         cin,
    output        cout,
    output [15:0] sum
);
    wire w1, w2, w3;

    bcd_fadd inst1 (.a(a[3:0]),   .b(b[3:0]),   .cin(cin), .cout(w1),   .sum(sum[3:0]));
    bcd_fadd inst2 (.a(a[7:4]),   .b(b[7:4]),   .cin(w1),  .cout(w2),   .sum(sum[7:4]));
    bcd_fadd inst3 (.a(a[11:8]),  .b(b[11:8]),  .cin(w2),  .cout(w3),   .sum(sum[11:8]));
    bcd_fadd inst4 (.a(a[15:12]), .b(b[15:12]), .cin(w3),  .cout(cout), .sum(sum[15:12]));
endmodule