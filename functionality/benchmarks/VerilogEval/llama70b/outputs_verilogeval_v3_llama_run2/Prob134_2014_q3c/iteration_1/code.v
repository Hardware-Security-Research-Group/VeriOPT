module TopModule(
    input clk,
    input x,
    input [2:0] y,
    input reset,
    output Y0,
    output z
);

// Step 1: Define the module interface
// (already done in the module declaration)

// Step 2: Determine the state representation
reg [2:0] present_state; // 3-bit register to store the present state
reg [2:0] next_state; // 3-bit register to store the next state

// Initialize the present state register to a default value
// Fix: Added initial value to present_state to avoid unknown value during the first clock cycle
initial present_state = 3'b000;

// Step 3: Implement the next state logic
always @(*) begin
    // Use a case statement to implement the next state logic
    // Fix: Modified the next state logic to correctly implement the given table
    case (present_state)
        3'b000: begin
            if (!x) next_state = 3'b000; // x = 0
            else next_state = 3'b001; // x = 1
        end
        3'b001: begin
            if (!x) next_state = 3'b001; // x = 0
            else next_state = 3'b100; // x = 1
        end
        3'b010: begin
            if (!x) next_state = 3'b010; // x = 0
            else next_state = 3'b001; // x = 1
        end
        3'b011: begin
            if (!x) next_state = 3'b001; // x = 0
            else next_state = 3'b010; // x = 1
        end
        3'b100: begin
            if (!x) next_state = 3'b011; // x = 0
            else next_state = 3'b100; // x = 1
        end
        default: next_state = 3'b000; // default next state
    endcase
end

// Step 4: Implement the output logic for z
// Fix: Modified the output logic for z to correctly implement the given table
assign z = (present_state == 3'b011 || present_state == 3'b100); // z = 1 when present state is 011 or 100

// Step 5: Implement the output logic for Y0
// Fix: Modified the output logic for Y0 to correctly implement the given table
assign Y0 = next_state[0]; // Y0 is the LSB of the next state signal

// Step 6: Use a register to store the present state
// Fix: Added reset signal to the always block to correctly reset the present state register
always @(posedge clk or posedge reset) begin
    // Fix: Added reset logic to reset the present state register to 000 when reset is high
    if (reset) present_state <= 3'b000; // reset the present state register to 000
    else present_state <= next_state; // update the present state register
end

endmodule