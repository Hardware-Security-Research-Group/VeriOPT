// Step 1: Define the module and parameters
module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg out
);

// Define the states of the Moore state machine
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Define the current state and next state
reg [1:0] current_state;
reg [1:0] next_state;

// Step 2: Determine the state transition logic
// Step 3: Implement the state machine
always @(posedge clk) begin
    // Step 5: Implement the reset logic
    // Fix: Use a synchronous reset, which is triggered on the positive edge of the clock
    if (reset) begin
        // Reset the state machine to state A
        current_state <= A;
    end else begin
        // Update the current state based on the next state
        current_state <= next_state;
    end
end

// Step 3: Implement the state machine
always @(*) begin
    // Determine the next state based on the current state and input
    case (current_state)
        A: begin
            // Next state when in=0: A, Next state when in=1: B
            if (in == 0) begin
                next_state <= A;
            end else begin
                next_state <= B;
            end
        end
        B: begin
            // Next state when in=0: C, Next state when in=1: B
            if (in == 0) begin
                next_state <= C;
            end else begin
                next_state <= B;
            end
        end
        C: begin
            // Next state when in=0: A, Next state when in=1: D
            if (in == 0) begin
                next_state <= A;
            end else begin
                next_state <= D;
            end
        end
        D: begin
            // Next state when in=0: C, Next state when in=1: B
            if (in == 0) begin
                next_state <= C;
            end else begin
                next_state <= B;
            end
        end
    endcase
end

// Step 4: Implement the output logic
always @(*) begin
    // Define the output out based on the current state
    case (current_state)
        A: out <= 0;
        B: out <= 0;
        C: out <= 0;
        D: out <= 1;
    endcase
end

// Fix: Initialize the current_state to A at the beginning
initial begin
    current_state <= A;
end

endmodule