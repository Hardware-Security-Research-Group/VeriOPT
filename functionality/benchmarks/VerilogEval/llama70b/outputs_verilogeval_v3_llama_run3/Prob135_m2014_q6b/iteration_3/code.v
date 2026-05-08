// Step 1: Define the module and its interface
// Fix: Removed y from the input ports, added clk and rst_n
module TopModule(
    input clk, // input clock signal
    input rst_n, // input reset signal (active low)
    input w, // input w (1 bit)
    output reg Y1 // output Y1 (1 bit)
);

// Step 2: Determine the state encoding
// State codes y = 000, 001, ..., 101 for states A, B, ..., F, respectively
// No additional code is needed for this step

// Step 3: Implement the next-state logic for y[1]
// Based on the state machine, determine the next state based on the input w
reg [2:0] current_state; // Declare a variable to store the current state
reg [2:0] next_state; // Declare a variable to store the next state
always @(*) begin
    // Step 3: Implement the next-state logic for y[1]
    case (current_state)
        3'b000: // State A
            if (~w) next_state = 3'b001; // A (0) --0--> B
            else next_state = 3'b000; // A (0) --1--> A
        3'b001: // State B
            if (~w) next_state = 3'b010; // B (0) --0--> C
            else next_state = 3'b011; // B (0) --1--> D
        3'b010: // State C
            if (~w) next_state = 3'b100; // C (0) --0--> E
            else next_state = 3'b011; // C (0) --1--> D
        3'b011: // State D
            if (~w) next_state = 3'b101; // D (0) --0--> F
            else next_state = 3'b000; // D (0) --1--> A
        3'b100: // State E
            if (w) next_state = 3'b100; // E (1) --0--> E
            else next_state = 3'b011; // E (1) --1--> D
        3'b101: // State F
            if (w) next_state = 3'b010; // F (1) --0--> C
            else next_state = 3'b011; // F (1) --1--> D
        default: next_state = 3'b000; // Default case
    endcase
end

// Step 4: Implement the output logic for Y1
// Since Y1 is equal to y[1], we can simply assign Y1 to the second bit of the current state
always @(*) begin
    // Step 4: Implement the output logic for Y1
    Y1 = current_state[1]; // Assign the second bit of the current state to Y1
end

// Step 5: Implement the flip-flops for the state register
// Use three flip-flops to store the current state (y)
always @(posedge clk or negedge rst_n) begin
    // Step 5: Implement the flip-flops for the state register
    if (~rst_n) begin
        // Reset the state to 000 when the reset signal is asserted
        current_state <= 3'b000;
    end else begin
        // Update the current state based on the next-state logic
        current_state <= next_state;
    end
end

// Fix: Added a comment to note that the testbench should be modified to connect the correct ports to the TopModule instance
// The correct instantiation of the TopModule instance should be:
// TopModule top_module1 (
//     .clk(clk),
//     .rst_n(rst_n),
//     .w(w),
//     .Y1(Y1_dut) );

endmodule