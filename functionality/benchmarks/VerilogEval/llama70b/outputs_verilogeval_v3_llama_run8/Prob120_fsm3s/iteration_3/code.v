// Step 1: Define the module and its ports
module TopModule(
    input clk,  // clock signal
    input reset,  // reset signal
    input in,  // input signal
    output reg out  // output signal
);

// Step 2: Define the states and their encoding
parameter A = 2'b00;  // state A
parameter B = 2'b01;  // state B
parameter C = 2'b10;  // state C
parameter D = 2'b11;  // state D

// Step 3: Implement the state transition logic
reg [1:0] state;  // current state

// Step 4: Implement the output logic
always @(*) begin
    // Determine the output signal (out) based on the current state
    case (state)
        A: out = 1'b0;
        B: out = 1'b0;
        C: out = 1'b0;
        D: out = 1'b1;
        default: out = 1'bx;  // default value
    endcase
end

// Step 5: Implement the reset logic and state transition logic
// Fix: Update the state transition logic to only update the state when the input signal 'in' is valid
always @(posedge clk) begin
    if (reset) begin
        // Reset the FSM to state A when the reset signal is high
        state <= A;
    end else begin
        // Step 3: Implement the state transition logic
        case (state)
            A: begin
                if (in) begin
                    // Fix: Update the state to B when 'in' is 1
                    state <= B;
                end else begin
                    // Fix: Stay in state A when 'in' is 0
                    state <= A;
                end
            end
            B: begin
                if (!in) begin
                    // Fix: Update the state to C when 'in' is 0
                    state <= C;
                end else begin
                    // Fix: Stay in state B when 'in' is 1
                    state <= B;
                end
            end
            C: begin
                if (!in) begin
                    // Fix: Update the state to A when 'in' is 0
                    state <= A;
                end else begin
                    // Fix: Update the state to D when 'in' is 1
                    state <= D;
                end
            end
            D: begin
                if (!in) begin
                    // Fix: Update the state to C when 'in' is 0
                    state <= C;
                end else begin
                    // Fix: Update the state to B when 'in' is 1
                    state <= B;
                end
            end
        endcase
    end
end

// Step 6: Implement the sequential logic
// Already implemented in the above always block

// Step 7: Instantiate the module
// Already implemented at the top level
endmodule