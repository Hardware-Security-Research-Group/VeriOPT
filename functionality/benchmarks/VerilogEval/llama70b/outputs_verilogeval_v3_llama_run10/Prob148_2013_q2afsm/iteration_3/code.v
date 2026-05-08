// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input resetn,
    input [2:0] r,
    output reg [2:0] g
);

// Step 2: Define the State Codes
// Using binary encoding for simplicity
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Implement the State Flip-Flops
reg [1:0] state;
reg [1:0] next_state;

// Step 4: Implement the State Table
// Fix: Added a condition to handle device 2's request when devices 0 and 1 do not request
always @(*) begin
    // Step 4: Determine the next state based on the current state and input values
    case (state)
        A: begin
            // Priority system: device 0 has highest priority
            if (r[0] == 1) begin
                // Fix: Set next state to B when device 0 requests
                next_state = B;
            end else if (r[1] == 1) begin
                // Fix: Set next state to C when device 1 requests
                next_state = C;
            end else if (r[2] == 1 && r[0] == 0 && r[1] == 0) begin
                // Fix: Set next state to D when device 2 requests and devices 0 and 1 do not request
                next_state = D;
            end else begin
                // Fix: Set next state to A when no devices request
                next_state = A;
            end
        end
        B: begin
            if (r[0] == 1) begin
                // Fix: Stay in state B when device 0 requests
                next_state = B;
            end else begin
                // Fix: Set next state to A when device 0 does not request
                next_state = A;
            end
        end
        C: begin
            if (r[1] == 1) begin
                // Fix: Stay in state C when device 1 requests
                next_state = C;
            end else begin
                // Fix: Set next state to A when device 1 does not request
                next_state = A;
            end
        end
        D: begin
            if (r[2] == 1 && r[0] == 0 && r[1] == 0) begin
                // Fix: Stay in state D when device 2 requests and devices 0 and 1 do not request
                next_state = D;
            end else begin
                // Fix: Set next state to A when device 2 does not request or devices 0 and 1 request
                next_state = A;
            end
        end
        default: begin
            // Fix: Set next state to A for unexpected states
            next_state = A;
        end
    endcase
end

// Step 5: Implement the Output Logic
// Fix: Added comments to explain the output logic
always @(*) begin
    // Step 5: Determine the output values based on the current state
    case (state)
        A: begin
            // Fix: Set output to 0 when in state A
            g = 3'b000;
        end
        B: begin
            // Fix: Set output to 100 when in state B
            g = 3'b100;
        end
        C: begin
            // Fix: Set output to 010 when in state C
            g = 3'b010;
        end
        D: begin
            // Fix: Set output to 001 when in state D
            g = 3'b001;
        end
        default: begin
            // Fix: Set output to 0 for unexpected states
            g = 3'b000;
        end
    endcase
end

// Step 6: Implement the Reset Sequence
// Fix: Added a reset sequence to ensure the FSM is correctly reset to state A
always @(posedge clk or negedge resetn) begin
    // Step 6: Reset the state flip-flops to the initial state A
    if (~resetn) begin
        // Fix: Set state to A when reset is asserted
        state <= A;
    end else begin
        // Fix: Update state based on next state
        state <= next_state;
    end
end

endmodule