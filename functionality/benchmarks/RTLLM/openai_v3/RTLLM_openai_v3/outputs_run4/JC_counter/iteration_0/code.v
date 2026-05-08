`timescale 1ns/1ns

// Step 1: Declare the module JC_counter with specified ports
module JC_counter (
    input wire clk,       // Clock signal
    input wire rst_n,     // Active-low reset signal
    output reg [63:0] Q   // 64-bit register representing the current count value
);

// Step 2: Register Declaration
// The register Q is declared to hold the state of the Johnson counter

// Step 3: Always block for synchronous operation
always @(posedge clk or negedge rst_n) begin
    // Step 4: Reset Logic
    if (!rst_n) begin
        Q <= 64'b0; // Reset the counter when rst_n is low
    end else begin
        // Step 5: Johnson counter logic
        if (Q[0] == 0) begin
            Q <= {1'b1, Q[63:1]}; // If Q[0] is 0, shift right and append 1
        end else begin
            Q <= {1'b0, Q[63:1]}; // If Q[0] is 1, shift right and append 0
        end
    end
end

endmodule