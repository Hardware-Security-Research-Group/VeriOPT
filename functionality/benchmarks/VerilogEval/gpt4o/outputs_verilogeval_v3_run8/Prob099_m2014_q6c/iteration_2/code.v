module TopModule (
    input [5:0] y,    // 6-bit state input representing the current state in one-hot encoding
    input w,          // 1-bit input signal
    output reg Y1,    // Output signal indicating if the current state is E or F
    output reg Y3,    // Output signal indicating if the current state is C or D
    output reg Y2,    // Output signal corresponding to the next state logic for y[1]
    output reg Y4     // Output signal corresponding to the next state logic for y[3]
);

    // Step 2: Define state variables
    reg [5:0] state; // Register to hold the current state
    reg [5:0] next_state; // Register to hold the next state

    // Step 5 & 6: Implement state transition and reset logic
    always @(*) begin
        // Default next state is the current state
        next_state = state;
        
        // Determine next state based on current state and input w
        case (state)
            6'b000001: next_state = w ? 6'b000001 : 6'b000010; // A to A or B
            6'b000010: next_state = w ? 6'b001000 : 6'b000100; // B to D or C
            6'b000100: next_state = w ? 6'b001000 : 6'b010000; // C to D or E
            6'b001000: next_state = w ? 6'b000001 : 6'b100000; // D to A or F
            6'b010000: next_state = w ? 6'b001000 : 6'b010000; // E to D or E
            6'b100000: next_state = w ? 6'b001000 : 6'b000100; // F to D or C
            default: next_state = 6'b000001; // Default to state A
        endcase
    end

    // Step 6: Reset logic
    // Fix: Use a proper clock signal for state transitions
    always @(posedge w or negedge w) begin
        if (!w) 
            state <= 6'b000001; // Reset to state A
        else 
            state <= next_state; // Update state
    end

    // Step 3: Implement the next-state logic for Y2 and Y4
    always @(*) begin
        // Fix: Implementing logic for Y2 based on the next state
        Y2 = (state[0] & ~w) | (state[3] & w); // Y2 corresponds to y[1], next state logic
        // Fix: Implementing logic for Y4 based on the next state
        Y4 = (state[1] & w) | (state[2] & w) | (state[5] & w); // Y4 corresponds to y[3], next state logic
    end

    // Step 4: Implement output logic
    always @(*) begin
        // Y1 is high if the current state is E (010000) or F (100000)
        Y1 = state[4] | state[5];
        // Y3 is high if the current state is C (000100) or D (001000)
        Y3 = state[2] | state[3];
    end

endmodule