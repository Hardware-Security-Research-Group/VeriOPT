module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

    // State Encoding
    parameter IDLE = 3'd0;
    parameter ONE = 3'd1;
    parameter TWO = 3'd2;
    parameter THREE = 3'd3;
    parameter FOUR = 3'd4;
    parameter FIVE = 3'd5;
    parameter SIX = 3'd6;
    parameter ERROR = 3'd7;

    // Register Declarations
    reg [2:0] current_state, next_state;

    // Registers for delayed output assertions
    reg disc_next, flag_next, err_next;

    // State Transition Logic
    always @(posedge clk) begin
        if (reset) begin
            // Reset to IDLE state
            current_state <= IDLE;
            // Reset outputs
            disc <= 0;
            flag <= 0;
            err <= 0;
        end else begin
            // Update state to next state
            current_state <= next_state;
            // Update outputs with delayed logic
            disc <= disc_next;
            flag <= flag_next;
            err <= err_next;
        end
    end

    // Next State Logic and Output Logic
    always @(*) begin
        // Default next state is current state
        next_state = current_state;
        // Default output logic
        disc_next = 0;
        flag_next = 0;
        err_next = 0;
        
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
                    disc_next = 1; // Output Logic for disc
                end
            end
            SIX: begin
                if (in == 1'b1) begin
                    next_state = ERROR; // Transition to ERROR on 7th consecutive 1
                    err_next = 1; // Output Logic for err
                end else begin
                    next_state = ONE;
                    flag_next = 1; // Output Logic for flag
                end
            end
            ERROR: begin
                if (in == 1'b1) begin
                    next_state = ERROR; // Stay in ERROR if 1 continues
                    err_next = 1; // Output Logic for err
                end else begin
                    next_state = ONE; // Ensure correct recovery from error
                end
            end
        endcase
    end

endmodule