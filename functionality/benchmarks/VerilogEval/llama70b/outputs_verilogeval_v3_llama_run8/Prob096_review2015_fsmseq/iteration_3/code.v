module TopModule(
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

// Step 1: Define the Module Interface
// Module name is TopModule, input ports are clk, reset, data, and output port is start_shifting

// Step 2: Determine the Finite-State Machine (FSM) States
// Define the possible states of the FSM
parameter S0 = 4'd0; // Initial state, no sequence found
parameter S1 = 4'd1; // Sequence "1" found
parameter S2 = 4'd2; // Sequence "11" found
parameter S3 = 4'd3; // Sequence "110" found
parameter S4 = 4'd4; // Sequence "1101" found

// Step 3: Implement the FSM Logic
// Use a case statement to implement the state transitions
reg [3:0] current_state = S0; // Initialize current_state to S0
// Fix: Renamed the register to start_shifting_reg to avoid naming conflict with the output port
reg start_shifting_reg = 0; // Initialize start_shifting_reg to 0
always @(posedge clk) begin
    // Step 4: Implement the Reset Logic
    // Fix: Changed the reset logic to be synchronous by triggering it on the positive edge of the clock
    if (reset) begin
        // If reset is high, reset the FSM to the initial state (S0) and set start_shifting_reg to 0
        current_state <= S0;
        start_shifting_reg <= 0;
    end else begin
        // Step 3: Implement the FSM Logic
        case (current_state)
            S0: begin
                // If input data is 1, transition to S1
                if (data) begin
                    current_state <= S1;
                end else begin
                    current_state <= S0;
                end
            end
            S1: begin
                // If input data is 1, transition to S2
                if (data) begin
                    current_state <= S2;
                end else begin
                    current_state <= S0;
                end
            end
            S2: begin
                // If input data is 0, transition to S3
                if (!data) begin
                    current_state <= S3;
                end else begin
                    current_state <= S1;
                end
            end
            S3: begin
                // If input data is 1, transition to S4
                if (data) begin
                    current_state <= S4;
                end else begin
                    current_state <= S0;
                end
            end
            S4: begin
                // If sequence "1101" is found, set start_shifting_reg to 1
                start_shifting_reg <= 1;
                // Fix: Added a condition to reset start_shifting_reg to 0 when sequence is no longer found
                if (!data) begin
                    // If sequence is no longer found, reset current_state to S0 and start_shifting_reg to 0
                    current_state <= S0;
                    start_shifting_reg <= 0;
                end else begin
                    current_state <= S4;
                end
            end
            default: begin
                // Fix: Added a default case to handle any unexpected values of current_state
                current_state <= S0;
            end
        endcase
    end
end

// Fix: Added an assignment statement to assign the value of start_shifting_reg to the output port start_shifting
assign start_shifting = start_shifting_reg;

endmodule