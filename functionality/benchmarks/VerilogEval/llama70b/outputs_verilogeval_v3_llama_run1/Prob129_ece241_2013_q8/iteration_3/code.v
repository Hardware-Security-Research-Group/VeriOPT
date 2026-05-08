// Module TopModule: implements a Mealy-type finite state machine that recognizes the sequence "101" on an input signal named x
module TopModule(
    input  clk,
    input  aresetn,
    input  x,
    output reg z
);

// Define 4 states: S0 (initial state), S1 (after seeing '1'), S2 (after seeing '10'), and S3 (after seeing '101')
reg [1:0] current_state; // current state
reg [1:0] next_state; // next state

// Always block to implement the state machine and output logic
always @(posedge clk or negedge aresetn) begin
    // Asynchronous reset: reset the state machine to the initial state (S0) when the reset signal (aresetn) is low
    if (!aresetn) begin
        // Fix: reset current_state to S0 when reset signal is deasserted
        current_state <= 2'd0; // reset to S0
        z <= 1'd0; // reset output z
    end else begin
        // Case statement to handle the different states and input combinations
        case (current_state)
            2'd0: begin // S0
                // Transition to S1 if x = 1, otherwise stay in S0
                if (x == 1'd1) begin
                    next_state <= 2'd1; // transition to S1
                end else begin
                    next_state <= 2'd0; // stay in S0
                end
            end
            2'd1: begin // S1
                // Transition to S2 if x = 0, otherwise stay in S1
                if (x == 1'd0) begin
                    next_state <= 2'd2; // transition to S2
                end else begin
                    next_state <= 2'd1; // stay in S1
                end
            end
            2'd2: begin // S2
                // Transition to S3 if x = 1, otherwise transition to S0
                if (x == 1'd1) begin
                    next_state <= 2'd3; // transition to S3
                end else begin
                    next_state <= 2'd0; // transition to S0
                end
            end
            2'd3: begin // S3
                // Assert output z and transition to S0
                next_state <= 2'd0; // transition to S0
            end
        endcase
        // Update current state
        if (!aresetn) begin
            // Fix: update current_state only when reset signal is deasserted
            current_state <= 2'd0; // reset to S0
        end else begin
            current_state <= next_state; // update current state
        end
        // Fix: update output z based on current state
        // Assert output z if current state is S3, otherwise deassert output z
        if (current_state == 2'd3) begin
            // Fix: assert output z when current state is S3
            z <= 1'd1; // assert output z
        end else begin
            // Fix: deassert output z when current state is not S3
            z <= 1'd0; // deassert output z
        end
    end
end

endmodule