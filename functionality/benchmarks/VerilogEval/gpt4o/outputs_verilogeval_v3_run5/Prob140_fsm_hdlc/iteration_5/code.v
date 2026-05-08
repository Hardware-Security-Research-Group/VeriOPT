module TopModule (
    input clk,         // Clock signal
    input reset,       // Active high synchronous reset
    input in,          // Input data stream
    output reg disc,   // Output: Signal to discard a bit
    output reg flag,   // Output: Signal indicating a frame boundary
    output reg err     // Output: Signal indicating an error condition
);

    // Define state parameters
    parameter IDLE = 4'b0000;
    parameter S1   = 4'b0001;
    parameter S2   = 4'b0010;
    parameter S3   = 4'b0011;
    parameter S4   = 4'b0100;
    parameter S5   = 4'b0101;
    parameter S6   = 4'b0110;
    parameter DISC = 4'b0111; // State for DISC
    parameter FLAG = 4'b1000; // State for FLAG
    parameter ERR  = 4'b1001; // State for ERR

    // Declare the state register
    reg [3:0] state, next_state;
    
    // Initial state setup on reset
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE; // Reset state to IDLE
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
            IDLE: begin
                if (in == 1'b0) next_state = S1; // Transition on 0
            end
            S1: begin
                if (in == 1'b1) next_state = S2; // Transition on 1
                else next_state = IDLE;          // Return to IDLE on 0
            end
            S2: begin
                if (in == 1'b1) next_state = S3; // Transition on 1
                else next_state = IDLE;          // Return to IDLE on 0
            end
            S3: begin
                if (in == 1'b1) next_state = S4; // Transition on 1
                else next_state = IDLE;          // Return to IDLE on 0
            end
            S4: begin
                if (in == 1'b1) next_state = S5; // Transition on 1
                else next_state = IDLE;          // Return to IDLE on 0
            end
            S5: begin
                if (in == 1'b1) next_state = S6; // Transition on 1
                else next_state = IDLE;          // Return to IDLE on 0
            end
            S6: begin
                if (in == 1'b0) next_state = DISC;  // Transition to DISC on '0'
                else next_state = ERR;             // Transition to ERR on more than 6 ones
            end
            DISC: begin
                disc = 1'b1; // Assert disc in DISC state
                next_state = IDLE; // Return to IDLE
            end
            FLAG: begin
                flag = 1'b1; // Assert flag in FLAG state
                next_state = IDLE; // Return to IDLE
            end
            ERR: begin
                err = 1'b1; // Assert err in ERR state
                next_state = IDLE; // Return to IDLE
            end
        endcase
    end

    // Corrected state logic to handle FLAG detection within main logic
    always @(posedge clk) begin
        if (state == S6 && in == 1'b0) begin
            next_state <= FLAG; // Correct transition for FLAG detection
        end
    end

endmodule