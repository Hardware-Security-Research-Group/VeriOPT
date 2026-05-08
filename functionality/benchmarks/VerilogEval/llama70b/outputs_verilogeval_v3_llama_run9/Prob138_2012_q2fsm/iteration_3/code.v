// Step 1: Define the module interface
module TopModule(
    input clk, 
    input reset, 
    input w, 
    output reg z
);

// Step 2: Define the state machine
parameter A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11, E = 2'b100, F = 2'b101;

// Step 6: Define the state codes
reg [2:0] current_state; // current state
reg [2:0] next_state; // next state

// Step 3: Implement the state table
always @(*) begin
    // Step 3: Implement the state transitions
    case (current_state)
        A: begin
            if (w == 1) next_state = B;
            else next_state = A;
        end
        B: begin
            if (w == 1) next_state = C;
            else next_state = D;
        end
        C: begin
            if (w == 1) next_state = E;
            else next_state = D;
        end
        D: begin
            if (w == 1) next_state = F;
            else next_state = A;
        end
        E: begin
            if (w == 1) next_state = E;
            else next_state = D;
        end
        F: begin
            if (w == 1) next_state = C;
            else next_state = D;
        end
        default: next_state = A;
    endcase
end

// Step 4: Implement the state flip-flops
always @(posedge clk or posedge reset) begin
    // Step 4: Update the current state
    if (reset == 1) begin
        // Reset the current state and next state to A when reset is asserted
        current_state <= A;
        next_state <= A;
    end else begin
        current_state <= next_state;
    end
end

// Step 5: Implement the output logic
always @(posedge clk or posedge reset) begin
    // Step 5: Assign the output z based on the current state
    if (reset == 1) begin
        // Fix: Reset z to 0 when reset is asserted
        z <= 0; 
    end else begin
        case (current_state)
            A: z <= 0;
            B: z <= 0;
            C: z <= 0;
            D: z <= 0;
            E: z <= 1;
            F: z <= 0;
            default: z <= 0;
        endcase
    end
end

// Fix: Add a reset condition to the output logic to reset z to 0 when reset is asserted
always @(negedge reset) begin
    z <= 0;
end

endmodule