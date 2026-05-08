module TopModule(
    input  clk,
    input  reset,
    input  x,
    output reg z
);

// Step 1: Define the state register and its size
reg [2:0] y; // 3-bit register to represent the current state of the FSM

// Step 2: Implement the reset logic to reset the state of the FSM immediately when reset is high
// Fix: Break the single always block into two separate blocks, one for reset logic and one for next state logic
always @(reset) begin
    // Reset the state of the FSM to 000 when reset is high
    if (~reset) begin
        y <= 3'd0; // Reset the state of the FSM to 000
    end
end

// Step 3: Implement the next state logic
always @(posedge clk) begin
    // Only update the state of the FSM when reset is low
    if (reset) begin
        // Do nothing
    end else begin
        // Step 3: Determine the next state logic for each present state and input x
        case (y)
            3'd0: begin
                if (~x) begin // x = 0
                    y <= 3'd0; // Next state is 000
                end else begin // x = 1
                    y <= 3'd1; // Next state is 001
                end
            end
            3'd1: begin
                if (~x) begin // x = 0
                    y <= 3'd1; // Next state is 001
                end else begin // x = 1
                    y <= 3'd4; // Next state is 100
                end
            end
            3'd2: begin
                if (~x) begin // x = 0
                    y <= 3'd2; // Next state is 010
                end else begin // x = 1
                    y <= 3'd1; // Next state is 001
                end
            end
            3'd3: begin
                if (~x) begin // x = 0
                    y <= 3'd1; // Next state is 001
                end else begin // x = 1
                    y <= 3'd2; // Next state is 010
                end
            end
            3'd4: begin
                if (~x) begin // x = 0
                    y <= 3'd3; // Next state is 011
                end else begin // x = 1
                    y <= 3'd4; // Next state is 100
                end
            end
            default: y <= 3'd0; // Default next state is 000
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Step 4: Determine the output z for each present state and input x
    case (y)
        3'd0: z <= 1'd0; // Output z is 0 for state 000
        3'd1: z <= 1'd0; // Output z is 0 for state 001
        3'd2: z <= 1'd0; // Output z is 0 for state 010
        3'd3: z <= 1'd1; // Output z is 1 for state 011
        3'd4: z <= 1'd1; // Output z is 1 for state 100
        default: z <= 1'd0; // Default output z is 0
    endcase
end

endmodule