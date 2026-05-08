module TopModule(
    input clk,
    input areset,
    input load,
    input ena,
    input [3:0] data,
    output [3:0] q
);

// Step 1: Declare the module and its ports
// (Implicitly done by the module declaration)

// Step 2: Determine the internal signals and registers
reg [3:0] q_int; // Internal signal to store the current state of the shift register

// Step 3: Implement the asynchronous reset logic
// Step 4: Implement the load logic
// Step 5: Implement the enable logic
// Step 6: Implement the priority logic for load and enable
// Step 7: Implement the output logic
// Step 8: Combine the logic into a single always block
always @(posedge clk or posedge areset) begin
    // Step 3: Implement the asynchronous reset logic
    if (areset) begin
        // Reset the shift register to zero
        q_int <= 4'd0;
    end else begin
        // Step 4: Implement the load logic
        // Step 6: Implement the priority logic for load and enable
        if (load) begin
            // Load the shift register with data[3:0]
            q_int <= data;
        end else if (ena) begin
            // Step 5: Implement the enable logic
            // Shift the shift register right
            q_int <= {1'b0, q_int[3:1]};
        end
    end
end

// Step 7: Implement the output logic
assign q = q_int;

endmodule