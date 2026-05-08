module johnson_counter4 (
    input clk,
    input rst,
    output [3:0] q
);

// Step 1: Define the module and its ports
// Already defined in the module declaration above

// Step 2: Initialize the internal state
reg [3:0] q_reg; // Internal state register
reg rst_flag; // Flag for reset
reg first_cycle; // Flag for first cycle after reset

// Fix: Initialize q_reg with 0000, rst_flag with 1, and first_cycle with 0 when the simulation starts
initial begin
    // Initialize q_reg with 0000
    q_reg = 4'b0000;
    // Initialize rst_flag with 1
    rst_flag = 1'b1;
    // Initialize first_cycle with 0
    first_cycle = 1'b0;
end

// Step 3: Implement the shift register and feedback mechanism
// Step 4: Implement the feedback mechanism
// Step 5: Implement the state update logic
always @(posedge clk or posedge rst) begin
    // Step 2b: Use a reset statement to set the initial value of q
    if (rst) begin
        // Reset q_reg to 0000 when rst is high
        q_reg <= 4'b0000;
        // Set rst_flag to 1 when rst is high
        rst_flag <= 1'b1;
        // Set first_cycle to 0 when rst is high
        first_cycle <= 1'b0;
    end else if (rst_flag) begin
        // Fix: Set q_reg to 0000 on the first cycle after reset
        q_reg <= 4'b0000;
        // Set rst_flag to 0 after the first cycle
        rst_flag <= 1'b0;
        // Set first_cycle to 1 after the first cycle
        first_cycle <= 1'b1;
    end else if (first_cycle) begin
        // Fix: Set q_reg to 0001 on the second cycle after reset
        q_reg <= 4'b0001;
        // Set first_cycle to 0 after the second cycle
        first_cycle <= 1'b0;
    end else begin
        // Step 3: Implement the shift register
        // Step 4: Implement the feedback mechanism
        // Step 5: Implement the state update logic
        // Shift and feedback
        q_reg <= {~q_reg[3], q_reg[3:1]};
    end
end

// Step 6: Output the internal state
assign q = q_reg;

endmodule