// Step 1: Define the Finite-State Machine (FSM) States
// Define the state register and its size (e.g., 2 bits or 3 bits, depending on the number of states)
module TopModule(
    input  clk, 
    input  reset, 
    input  data, 
    output reg start_shifting
);

// Step 2: Define the states
parameter IDLE = 2'd0;
parameter STATE_1 = 2'd1;
parameter STATE_2 = 2'd2;
parameter STATE_3 = 2'd3;
parameter STATE_4 = 2'd4;

// Initialize the state register to a default value
reg [1:0] state = IDLE; // state register

// Step 3: Implement the FSM Using Verilog Code
// Use an always block to describe the sequential behavior of the FSM
always @(posedge clk) begin
    // Step 4: Add Reset Logic
    // Reset the state register and start_shifting output when reset is active high
    if (reset) begin
        // Fix: Reset state to IDLE and start_shifting to 0 when reset is high
        state <= IDLE;
        start_shifting <= 0;
    end else begin
        // Step 5: Define the State Transitions
        // Determine the state transitions based on the input data
        case (state)
            IDLE: begin
                // Transition from IDLE state to STATE_1: when data is '1'
                if (data) begin
                    state <= STATE_1;
                end else begin
                    state <= IDLE;
                end
            end
            STATE_1: begin
                // Transition from STATE_1 to STATE_2: when data is '1'
                if (data) begin
                    state <= STATE_2;
                end else begin
                    state <= IDLE;
                end
            end
            STATE_2: begin
                // Transition from STATE_2 to STATE_3: when data is '0'
                if (!data) begin
                    state <= STATE_3;
                end else begin
                    state <= IDLE;
                end
            end
            STATE_3: begin
                // Transition from STATE_3 to STATE_4: when data is '1'
                if (data) begin
                    state <= STATE_4;
                end else begin
                    state <= IDLE;
                end
            end
            STATE_4: begin
                // Fix: Handle reset input correctly
                if (reset) begin
                    // Fix: Reset state to IDLE and start_shifting to 0 when reset is high
                    state <= IDLE;
                    start_shifting <= 0;
                end else if (!data) begin
                    // Fix: Reset start_shifting to 0 when leaving STATE_4
                    state <= IDLE;
                    start_shifting <= 0;
                end else begin
                    state <= STATE_4;
                    start_shifting <= 1;
                end
            end
            // Step 6: Add default branch to the case statement
            default: begin
                // Fix: Handle reset input correctly in default branch
                if (reset) begin
                    // Fix: Reset state to IDLE and start_shifting to 0 when reset is high
                    state <= IDLE;
                    start_shifting <= 0;
                end else begin
                    // Fix: Default to IDLE state and reset start_shifting to 0
                    state <= IDLE;
                    start_shifting <= 0;
                end
            end
        endcase
    end
end

endmodule