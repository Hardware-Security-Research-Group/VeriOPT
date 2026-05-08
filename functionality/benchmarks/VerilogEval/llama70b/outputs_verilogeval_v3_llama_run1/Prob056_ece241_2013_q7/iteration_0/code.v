// Step 1: Module Declaration
module TopModule(
    input clk, // Input clock signal
    input j,   // Input j signal
    input k,   // Input k signal
    output reg Q // Output Q signal
);

    // Step 2: Internal Signal Declaration
    reg Qold; // Internal signal to hold the previous state of the flip-flop

    // Step 3: JK Flip-Flop Logic Implementation
    // Step 4: Clock Edge Detection
    always @(posedge clk) begin // Detect the positive edge of the clock signal
        // Step 5: State Update
        // Store the current state of Q in Qold before updating Q
        Qold = Q;
        case ({j, k}) // Implement the logic for the JK flip-flop using the truth table
            2'b00: Q <= Qold; // No change
            2'b01: Q <= 1'b0; // Reset
            2'b10: Q <= 1'b1; // Set
            2'b11: Q <= ~Qold; // Toggle
        endcase
    end

    // Step 6: Output Assignment
    // In this implementation, the Q signal is updated directly in the always block,
    // so no additional assignment is needed.

    // Step 7: Initialization
    initial begin
        Q = 1'b0; // Initialize Q to 0
        Qold = 1'b0; // Initialize Qold to 0
    end

endmodule