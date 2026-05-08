// Step 1: Declare the Module
module TopModule(
    input clk,
    input areset,
    input load,
    input ena,
    input [3:0] data,
    output reg [3:0] q
);

// Step 2: Initialize the Registers
reg [3:0] q_reg = 4'd0;

// Step 3: Implement the Asynchronous Reset
// Fix: Use a separate always block for the asynchronous reset
always @(negedge areset) begin
    // Reset q_reg to zero when areset is low
    q_reg <= 4'd0;
end

// Step 4 & 5: Implement the Load and Enable Functionality
// Fix: Move the rest of the logic to a separate always block, triggered by the positive edge of the clock
always @(posedge clk) begin
    // Check if areset is high before proceeding with the rest of the logic
    if (areset) begin
        // Step 4: Implement the Load Functionality
        // Fix: Load data into q_reg when load is high
        if (load) begin 
            // Load data into q_reg when load is high
            q_reg <= data;
        end else if (ena) begin 
            // Step 5: Implement the Enable (Shift) Functionality
            // Fix: Shift the contents of q_reg one bit to the right
            // Shift the contents of q_reg one bit to the right
            q_reg <= {1'b0, q_reg[3:1]};
        end
    end
end

// Step 7: Assign the Output
// Fix: No changes needed in this step
always @(*) begin
    // Assign the value of q_reg to the output q
    q = q_reg;
end

endmodule