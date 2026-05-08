module TopModule (
    input clk,          // Clock input
    input reset,        // Synchronous reset input (active high)
    input data,         // Input data stream
    output reg start_shifting // Output signal indicating sequence found
);

// Define the states using parameters
parameter IDLE = 3'b000;
parameter S1 = 3'b001;
parameter S2 = 3'b010;
parameter S3 = 3'b011;
parameter FOUND = 3'b100;

// Register to hold the current state
reg [2:0] current_state;
// Register to hold the next state
reg [2:0] next_state;

// State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure reset properly initializes state and output
        current_state <= IDLE;
        start_shifting <= 1'b0;
    end else begin
        // Update the current state to the next state
        current_state <= next_state;
    end
end

// Determine the next state based on current state and input data
always @(*) begin
    case (current_state)
        IDLE: begin
            // Transition from IDLE to S1 on input '1'
            if (data) 
                next_state = S1;
            else 
                next_state = IDLE;
        end
        S1: begin
            // Transition from S1 to S2 on input '1'
            if (data) 
                next_state = S2;
            else 
                next_state = IDLE;
        end
        S2: begin
            // Transition from S2 to S3 on input '0'
            if (~data) 
                next_state = S3;
            else 
                next_state = S1;
        end
        S3: begin
            // Fix: Transition from S3 to FOUND on input '1'
            if (data) 
                next_state = FOUND;
            else 
                next_state = IDLE; // Reset to IDLE if sequence breaks
        end
        FOUND: begin
            // Stay in FOUND state once the sequence is detected
            next_state = FOUND;
        end
        default: next_state = IDLE;
    endcase
end

// Output Logic
always @(*) begin
    // Fix: Ensure start_shifting is set correctly when sequence is found
    if (current_state == FOUND)
        start_shifting = 1'b1;
    else
        start_shifting = 1'b0;
end

endmodule