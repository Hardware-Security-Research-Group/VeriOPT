module TopModule(
    input clk,
    input x,
    input [2:0] y,
    output Y0,
    output z
);

// Step 1: Define the module interface
// (already done in the module declaration)

// Step 2: Determine the state representation
reg [2:0] present_state; // 3-bit register to store the present state
reg [2:0] next_state; // 3-bit register to store the next state

// Step 3: Implement the next state logic
always @(*) begin
    // Use a case statement to implement the next state logic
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
assign z = (present_state == 3'b011 || present_state == 3'b100); // z = 1 when present state is 011 or 100

// Step 5: Implement the output logic for Y0
assign Y0 = next_state[0]; // Y0 is the LSB of the next state signal

// Step 6: Use a register to store the present state
always @(posedge clk) begin
    present_state <= next_state; // update the present state register on the positive edge of the clock
end

// Step 7: Implement the reset logic (not necessary in this case, but we can add a reset signal if needed)
// Not implemented, as the problem statement does not require a reset signal

endmodule