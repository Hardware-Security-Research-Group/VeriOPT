module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

    // Step 2: State Encoding
    parameter IDLE = 3'd0;
    parameter ONE = 3'd1;
    parameter TWO = 3'd2;
    parameter THREE = 3'd3;
    parameter FOUR = 3'd4;
    parameter FIVE = 3'd5;
    parameter SIX = 3'd6;
    parameter ERROR = 3'd7;

    // Step 3: Register Declarations
    reg [2:0] current_state, next_state;

    // Step 4: State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset to IDLE state
            current_state <= IDLE;
        end else begin
            // Update state to next state
            current_state <= next_state;
        end
    end

    // Step 5: Next State Logic
    always @(*) begin
        // Default next state is current state
        next_state = current_state;
        // Default outputs
        disc = 0;
        flag = 0;
        err = 0;
        case (current_state)
            IDLE: begin
                if (in == 1'b0) next_state = ONE;
            end
            ONE: begin
                if (in == 1'b1) next_state = TWO;
                else next_state = ONE;
            end
            TWO: begin
                if (in == 1'b1) next_state = THREE;
                else next_state = ONE;
            end
            THREE: begin
                if (in == 1'b1) next_state = FOUR;
                else next_state = ONE;
            end
            FOUR: begin
                if (in == 1'b1) next_state = FIVE;
                else next_state = ONE;
            end
            FIVE: begin
                if (in == 1'b1) next_state = SIX;
                else begin
                    next_state = ONE;
                    disc = 1; // Step 6: Output Logic for disc
                end
            end
            SIX: begin
                if (in == 1'b1) next_state = ERROR;
                else begin
                    next_state = ONE;
                    flag = 1; // Step 6: Output Logic for flag
                end
            end
            ERROR: begin
                if (in == 1'b1) begin
                    next_state = ERROR;
                    err = 1; // Step 6: Output Logic for err
                end else begin
                    next_state = ONE;
                end
            end
        endcase
    end

endmodule