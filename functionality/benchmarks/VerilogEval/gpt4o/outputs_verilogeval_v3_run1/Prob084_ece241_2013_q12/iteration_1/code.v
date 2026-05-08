module TopModule (
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    output reg Z
);

    // Step 1: Shift Register Implementation with Fixes
    // Declare an 8-bit register Q for the shift register
    reg [7:0] Q;

    // Use an always block triggered on the positive edge of the clock
    always @(posedge clk) begin
        // Fix: Initialize the shift register to zero on reset or when enable is low
        if (!enable) begin
            Q <= 8'b0; // Initialize Q to zero when enable is not active
        end else begin
            // Check if enable is high, perform the shifting operation
            Q <= {S, Q[7:1]}; // Shift right, assign input S to Q[0]
        end
    end

    // Step 2: Multiplexer Logic for Output Z
    // Use a combinational always block to implement the multiplexer logic
    always @(*) begin
        // Use a case statement based on A, B, C inputs to select the appropriate bit of Q
        case ({A, B, C})
            3'b000: Z = Q[0];
            3'b001: Z = Q[1];
            3'b010: Z = Q[2];
            3'b011: Z = Q[3];
            3'b100: Z = Q[4];
            3'b101: Z = Q[5];
            3'b110: Z = Q[6];
            3'b111: Z = Q[7];
            default: Z = 1'b0; // Default case, though not necessary as all cases are covered
        endcase
    end

    // Step 3: Finalize Module
    // Ensure all inputs and outputs are correctly declared
    // All logic is synchronous with the clock, and the enable signal controls the shifting operation

endmodule