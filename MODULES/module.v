module mod_a ( input in1, input in2, output out_a );

endmodule

module top_module ( input a, input b, output out );
    mod_a inst1 (
        .in1(a),
        .in2(b),
        .out_a(out)
    );
endmodule