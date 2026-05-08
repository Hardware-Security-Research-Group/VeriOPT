module TopModule(
    input  clk,
    input  rst_n, // reset signal
    input  w,
    input  R,
    input  E,
    input  L,
    output reg Q
);

// Step 1: Declare the module and its ports (already done)
// This step declares the module name, input ports, and output ports

// Step 2: Determine the internal signals and registers
// This step determines the internal signals and registers needed for the module
reg q_reg; // register to hold the current value of the shift register stage

// Step 3: Implement the load logic
// This step implements the load logic based on the input signals L and R
always @(posedge clk or negedge rst_n) begin
    // Step 6: Handle the reset condition
    // This step handles the reset condition by setting q_reg to a default value (0) when the reset signal rst_n is low
    if (~rst_n) begin
        // Reset condition: set q_reg to a default value (e.g., 0)
        q_reg <= 1'b0;
    end else begin
        // Step 3a: If L is asserted, load the value R into the register q_reg
        // This step loads the value R into the register q_reg when L is asserted
        if (L) begin
            // Load the value R into the register q_reg
            q_reg <= R;
        end 
        // Step 3b: If not loading, check if we should shift
        // This step checks if we should shift the value from the previous stage (w) into the register q_reg
        else if (E) begin
            // Step 4: Implement the shift logic
            // This step shifts the value from the previous stage (w) into the register q_reg when E is asserted
            q_reg <= w;
        end
    end
end

// Step 5: Implement the output logic
// This step assigns the value of the register q_reg to the output port Q
// Assign the value of the register q_reg to the output port Q
assign Q = q_reg;

endmodule