// 2-to-1 Multiplexer
module mux_2to1 (
    input  in0,     // 1-bit input
    input  in1,     // 1-bit input
    input  sel,     // 1-bit select signal
    output out      // 1-bit output (selected value)
);

    // Step 2: Declare intermediate wires for the gate-level connections
    wire not_sel;       // Wire for inverted select signal
    wire and0_out;      // Wire for output of first AND gate
    wire and1_out;      // Wire for output of second AND gate

    // Step 3: Instantiate the NOT gate
    // Invert the sel signal to get ~sel
    not u_not (
        not_sel,        // Output: ~sel
        sel             // Input: sel
    );

    // Step 3: Instantiate the first AND gate
    // Compute in0 & ~sel
    and u_and0 (
        and0_out,       // Output: in0 & ~sel
        in0,            // Input: in0
        not_sel         // Input: ~sel
    );

    // Step 3: Instantiate the second AND gate
    // Compute in1 & sel
    and u_and1 (
        and1_out,       // Output: in1 & sel
        in1,            // Input: in1
        sel             // Input: sel
    );

    // Step 3: Instantiate the OR gate
    // Compute final output as (in0 & ~sel) | (in1 & sel)
    or u_or (
        out,            // Output: final selected output
        and0_out,       // Input: in0 & ~sel
        and1_out        // Input: in1 & sel
    );

endmodule