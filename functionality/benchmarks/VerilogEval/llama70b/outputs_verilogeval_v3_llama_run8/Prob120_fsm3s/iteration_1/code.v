// Step 1: Define the module and its ports
module TopModule(
    input clk,  // clock signal
    input reset,  // reset signal
    input in,  // input signal
    output reg out  // output signal, changed from wire to reg to fix error
);

// Step 2: Define the states and their encoding
parameter A = 2'b00;  // state A
parameter B = 2'b01;  // state B
parameter C = 2'b10;  // state C
parameter D = 2'b11;  // state D

// Step 3: Implement the state transition logic
reg [1:0] state;  // current state
reg [1:0] next_state;  // next state

// Step 4: Implement the output logic
always @(*) begin
    // Determine the output signal (out) based on the current state
    // Added a default value to the case statement to ensure out is assigned in all possible paths
    case (state)
        A: out = 1'b0;
        B: out = 1'b0;
        C: out = 1'b0;
        D: out = 1'b1;
        default: out = 1'bx;  // default value, changed to ensure out is assigned in all possible paths
    endcase
end

// Step 5: Implement the reset logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the FSM to state A when the reset signal is high
        state <= A;
    end else begin
        // Step 3: Implement the state transition logic
        case (state)
            A: begin
                if (!in) begin
                    next_state <= A;
                end else begin
                    next_state <= B;
                end
            end
            B: begin
                if (!in) begin
                    next_state <= C;
                end else begin
                    next_state <= B;
                end
            end
            C: begin
                if (!in) begin
                    next_state <= A;
                end else begin
                    next_state <= D;
                end
            end
            D: begin
                if (!in) begin
                    next_state <= C;
                end else begin
                    next_state <= B;
                end
            end
        endcase
        state <= next_state;
    end
end

// Step 6: Implement the sequential logic
// Already implemented in the above always block

// Step 7: Instantiate the module
// Already implemented at the top level
endmodule