// Step 1: Define the module and parameters
// This module implements a 4-bit Johnson counter
module johnson_counter4 (
    input clk,
    input rst,
    output reg [3:0] q
);

// Step 2: Implement the D flip-flops
// No need for a separate reg declaration for q, it's already declared above
reg [2:0] count; // Declare a counter to keep track of the current state

// Step 3: Implement the shift and feedback logic
// Step 4: Implement the synchronous reset
// Step 6: Write the Verilog code
always @(posedge clk or posedge rst) begin
    // Step 4: Implement the synchronous reset
    if (rst) begin
        // Initialize the output vector q to 4'b0000
        q <= 4'b0000; // Reset q to 0000 when rst is high
        count <= 3'b000; // Reset the counter to 000 when rst is high
    end else begin
        // Step 3: Implement the shift and feedback logic
        // On each rising clock edge, shift the contents of the shift register left by one bit
        // Feed back the inverted MSB (most significant bit) to the LSB (least significant bit)
        // This logic produces the state sequence: 0000 → 0001 → 0011 → 0111 → 1111 → 1110 → 1100 → 1000 → 0000
        case (count) // Use a case statement to assign the correct value to q based on the current state
            3'b000: q <= 4'b0000;
            3'b001: q <= 4'b0001;
            3'b010: q <= 4'b0011;
            3'b011: q <= 4'b0111;
            3'b100: q <= 4'b1111;
            3'b101: q <= 4'b1110;
            3'b110: q <= 4'b1100;
            3'b111: q <= 4'b1000;
        endcase
        if (count == 3'b111) begin
            count <= 3'b000; // Reset the counter to 000 when it reaches 111
        end else begin
            count <= count + 1'b1; // Increment the counter on each rising clock edge
        end
    end
end

endmodule