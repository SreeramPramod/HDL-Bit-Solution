module top_module( 
    input a, 
    input b, 
    output out1,
    output out2 );
and(out,a,b);
not(out2,a);
endmodule