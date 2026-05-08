// Step 1: Define the Module Interface
module TopModule (
    input  clk,  // Input clock signal
    input  x,    // Input signal x
    input  [2:0] y,  // Input signal y (3 bits)
    output reg Y0,  // Output Y0 (Y[0] of the next state signal)
    output reg z    // Output z
);

// Step 2: Determine the Next State Logic
reg [2:0] present_state;  // Present state Y[2:0]
reg [2:0] next_state;     // Next state Y[2:0]

// Initialize next_state and Y0
initial begin
    next_state <= 3'b000;  // Initialize next_state to 000
    Y0 <= 1'b0;  // Initialize Y0 to 0
end

// Initialize present_state
initial begin
    present_state <= 3'b000;  // Initialize present_state to 000
end

// Step 3: Implement the Next State Logic
always @(posedge clk) begin
    // Update the next state based on the present state and input x and y
    case (present_state)
        3'b000: begin
            if (!x) next_state <= 3'b000;
            else next_state <= 3'b001;
        end
        3'b001: begin
            if (!x) next_state <= 3'b001;
            else next_state <= 3'b100;
        end
        3'b010: begin
            if (!x) next_state <= 3'b010;
            else next_state <= 3'b001;
        end
        3'b011: begin
            if (!x) next_state <= 3'b001;
            else next_state <= 3'b010;
        end
        3'b100: begin
            if (!x) next_state <= 3'b011;
            else next_state <= 3'b100;
        end
        default: next_state <= 3'b000;  // Default to state 000
    endcase
    
    // Update the present state
    present_state <= next_state;
end

// Step 4: Determine the Output Logic
always @(*) begin
    // Determine the output z based on the present state and input y
    case (present_state)
        3'b000: z <= 0;
        3'b001: z <= 0;
        3'b010: z <= 0;
        3'b011: z <= 1;
        3'b100: z <= 1;
        default: z <= 0;  // Default output z to 0
    endcase
end

// Step 5: Implement the Output Y0
always @(posedge clk) begin
    // Y0 is Y[0] of the next state signal
    Y0 <= next_state[0];  // Update Y0 on the positive edge of the clock
end

// Step 6: Implement the Module
// The module is implemented above

// Step 7: Handle the Reset Condition
// No explicit reset condition is mentioned, so we assume the initial state is 000
// We have already initialized the present_state, next_state, and Y0 in the initial blocks above

endmodule