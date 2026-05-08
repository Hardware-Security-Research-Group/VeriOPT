module TopModule (
    input a,
    input b,
    input c,
    input d,
    output out_sop,
    output out_pos
);

// Implementation Plan:
// 1. Expression Analysis
// 2. Truth Table Construction
// 3. Karnaugh Map Simplification for SOP
// 4. Karnaugh Map Simplification for POS
// 5. Verilog Module Declaration
// 6. Output Logic Implementation
// 7. Verification

// Step 1 & 2: Expression Analysis and Truth Table Construction
// We are interested in the output being 1 for inputs 2, 7, 15.
// Binary representations:
// 2  -> 0010
// 7  -> 0111
// 15 -> 1111

// Step 3: Karnaugh Map Simplification for SOP
// SOP Expression: a'b'cd + abcd + abcd
// Simplified as: b'cd + acd

// Step 4: Karnaugh Map Simplification for POS
// POS Expression: (a + b + c' + d') (a' + b + c' + d) (a' + b' + c + d')

// Step 5: Verilog Module Declaration (already done)

// Step 6: Output Logic Implementation

// Implement SOP form: b'cd + acd
assign out_sop = (~b & c & d) | (a & c & d);

// Implement POS form: (a + b + c' + d') (a' + b + c' + d) (a' + b' + c + d')
assign out_pos = (a | b | ~c | ~d) & (~a | b | ~c | d) & (~a | ~b | c | d);

// Step 7: Verification is assumed to be done outside this module

endmodule