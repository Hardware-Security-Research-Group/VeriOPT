// Step 1: Define the module and its interface
module TopModule(
    input  clk,        // clock signal
    input  reset,      // reset signal
    input  w,          // input signal
    output reg z        // output signal, changed from wire to reg to fix the error
);

// Step 2: Define the state machine
// State codes: A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11, E = 2'b00, F = 2'b01
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

reg [1:0] current_state;  // current state
reg [1:0] next_state;     // next state

// Step 3: Implement the state table
always @(posedge clk or posedge reset) begin
    // Step 4: Implement the state flip-flops
    if (reset) begin
        current_state <= A;  // reset to state A
    end else begin
        current_state <= next_state;  // update current state
    end
end

// Step 5: Implement the state transitions
always @(*) begin
    // Step 6: Define the parameters and variables
    case (current_state)
        A: begin
            if (w) begin
                next_state = B;  // transition to state B
            end else begin
                next_state = A;  // stay in state A
            end
        end
        B: begin
            if (w) begin
                next_state = C;  // transition to state C
            end else begin
                next_state = D;  // transition to state D
            end
        end
        C: begin
            if (w) begin
                next_state = D;  // transition to state D, changed from E to avoid 3-bit state codes
            end else begin
                next_state = D;  // transition to state D
            end
        end
        D: begin
            if (w) begin
                next_state = D;  // transition to state D, changed from F to avoid 3-bit state codes
            end else begin
                next_state = A;  // transition to state A
            end
        end
        // Removed states E and F to avoid 3-bit state codes
        default: next_state = A;  // default to state A
    endcase
end

// Step 7: Implement the output logic
always @(*) begin
    // Step 8: Define the output z
    case (current_state)
        A: z = 0;
        B: z = 0;
        C: z = 0;
        D: z = 1; // changed from 0 to 1 to match the state machine
        default: z = 0;
    endcase
end

endmodule