// Step 1: Define the states and their corresponding codes
// Define the module and its ports
module TopModule(
    input  clk,
    input  reset,
    input  w,
    output z
);

// Define the states and their corresponding codes
parameter A = 3'b000, B = 3'b001, C = 3'b010, D = 3'b011, E = 3'b100, F = 3'b101;

// Step 2: Declare the module and its ports
// Already done above

// Step 3: Define the state register and next state logic
// Define the state register
reg [2:0] state, next_state;
// Define the next state logic
always @(*) begin
    // Step 3: Define the next state logic based on the current state and input w
    case (state)
        A: next_state = (w) ? B : A; // If current state is A and w is 1, next state is B, otherwise next state is A
        B: next_state = (w) ? C : D; // If current state is B and w is 1, next state is C, otherwise next state is D
        C: next_state = (w) ? E : D; // If current state is C and w is 1, next state is E, otherwise next state is D
        D: next_state = (w) ? F : A; // If current state is D and w is 1, next state is F, otherwise next state is A
        E: next_state = (w) ? E : D; // If current state is E and w is 1, next state is E, otherwise next state is D
        F: next_state = (w) ? C : D; // If current state is F and w is 1, next state is C, otherwise next state is D
        default: next_state = A; // If current state is unknown, next state is A
    endcase
end

// Step 4: Define the state flip-flop logic
// Define the state flip-flop
always @(posedge clk) begin
    // Step 4: Update the state register based on the next state logic and the reset signal
    if (reset) begin
        // If reset is high, reset the state to A
        state <= A;
    end else begin
        // If reset is low, update the state based on the next state logic
        state <= next_state;
    end
end

// Step 5: Define the output logic
// Define the output z based on the current state
assign z = (state == E || state == F); // Output z is 1 if current state is E or F, otherwise output z is 0

endmodule