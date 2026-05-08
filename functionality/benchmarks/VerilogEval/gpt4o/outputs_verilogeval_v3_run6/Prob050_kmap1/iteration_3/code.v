module TopModule (
    input a,   // Input port 'a'
    input b,   // Input port 'b'
    input c,   // Input port 'c'
    output out // Output port 'out'
);

// Implement the corrected and simplified logic for 'out' using the derived Boolean expression
// Fix: The corrected expression from the Karnaugh map is: out = a | (~a & b)
assign out = a | (~a & b);

endmodule