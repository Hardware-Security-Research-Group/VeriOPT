module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

// Step 2: State Definition
parameter STATE_A = 2'b00;  // Define state A
parameter STATE_B = 2'b01;  // Define state B
parameter STATE_C = 2'b10;  // Define state C
parameter STATE_D = 2'b11;  // Define state D

// Step 3: State Register
reg [1:0] current_state;  // Register to hold the current state
reg [1:0] next_state;     // Register to determine the next state

// Step 4: Asynchronous Reset and State Update Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        current_state <= STATE_A;  // Reset to state A
    end else begin
        current_state <= next_state;  // Update state on clock edge
    end
end

// Step 5: State Transition Logic (Combinational Logic)
always @(*) begin
    case (current_state)
        STATE_A: begin
            if (in == 1'b0) begin
                next_state = STATE_A;  // Transition: A -> A
            end else begin
                next_state = STATE_B;  // Transition: A -> B
            end
        end
        STATE_B: begin
            if (in == 1'b0) begin
                next_state = STATE_C;  // Transition: B -> C
            end else begin
                next_state = STATE_B;  // Transition: B -> B
            end
        end
        STATE_C: begin
            if (in == 1'b0) begin
                next_state = STATE_A;  // Transition: C -> A
            end else begin
                next_state = STATE_D;  // Transition: C -> D
            end
        end
        STATE_D: begin
            if (in == 1'b0) begin
                next_state = STATE_C;  // Transition: D -> C
            end else begin
                next_state = STATE_B;  // Transition: D -> B
            end
        end
        default: begin
            next_state = STATE_A;  // Default case to handle unexpected states
        end
    endcase
end

// Step 7: Output Logic
always @(*) begin
    case (current_state)
        STATE_D: out = 1'b1;  // Output is 1 only in state D
        default: out = 1'b0;  // Output is 0 in all other states
    endcase
end

endmodule