module TopModule (
    input clk,         // Clock signal
    input reset,       // Active high synchronous reset
    input in,          // Input data stream
    output reg disc,   // Output: Signal to discard a bit
    output reg flag,   // Output: Signal indicating a frame boundary
    output reg err     // Output: Signal indicating an error condition
);

    // Define state parameters
    parameter IDLE = 3'b000;
    parameter S1   = 3'b001;
    parameter S2   = 3'b010;
    parameter S3   = 3'b011;
    parameter S4   = 3'b100;
    parameter S5   = 3'b101;
    parameter S6   = 3'b110;
    parameter FLAG = 3'b111;
    parameter DISC = 3'b001; // Reuse state code for DISC
    parameter ERR  = 3'b110; // Reuse state code for ERR

    // Declare the state register
    reg [2:0] state, next_state;
    
    // Initial state setup on reset
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE; // Step 4: Initialize state to IDLE
        end else begin
            state <= next_state; // Transition to the next state
        end
    end

    // State transition logic
    always @(*) begin
        // Default outputs
        next_state = state; // Default to hold state
        disc = 1'b0;
        flag = 1'b0;
        err = 1'b0;

        case (state)
            IDLE: begin // Step 5: State transition logic
                if (in == 1'b0) next_state = S1;
            end
            S1: begin
                if (in == 1'b1) next_state = S2;
            end
            S2: begin
                if (in == 1'b1) next_state = S3;
            end
            S3: begin
                if (in == 1'b1) next_state = S4;
            end
            S4: begin
                if (in == 1'b1) next_state = S5;
            end
            S5: begin
                if (in == 1'b1) next_state = S6;
            end
            S6: begin
                if (in == 1'b0) next_state = DISC;  // Detected '0111110'
                else next_state = ERR;            // More than 6 consecutive 1s
            end
            DISC: begin
                disc = 1'b1; // Step 6: Output logic
                next_state = IDLE;
            end
            FLAG: begin
                flag = 1'b1; // Step 6: Output logic
                next_state = IDLE;
            end
            ERR: begin
                err = 1'b1; // Step 6: Output logic
                next_state = IDLE;
            end
        endcase
    end

    // Additional state logic for FLAG
    always @(posedge clk) begin
        if (state == S6 && in == 1'b0) begin
            next_state <= FLAG; // Detected '01111110'
        end
    end

endmodule