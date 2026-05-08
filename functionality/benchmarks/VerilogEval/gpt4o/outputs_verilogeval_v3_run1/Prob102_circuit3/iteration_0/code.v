module TopModule (
    input a,
    input b,
    input c,
    input d,
    output q
);

    // Implementation Step 2: Implement the combinational logic
    // Using derived logical expression from waveform analysis
    // q is set to 1 when (b OR d) AND (a OR c) is true
    assign q = (b || d) && (a || c);

endmodule