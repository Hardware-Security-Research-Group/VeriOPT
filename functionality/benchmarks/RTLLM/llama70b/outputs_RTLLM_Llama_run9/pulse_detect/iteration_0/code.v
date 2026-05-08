module pulse_detect (
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Declare a register state to keep track of the current state of the pulse detection process
reg [1:0] state;

// Step 3: Implement the logic for pulse detection and output generation
always @(posedge clk or negedge rst_n) begin
    // Step 3: In the reset condition (~rst_n), set the state register to the initial state (State 0) and set the data_out output to 0
    if (~rst_n) begin
        state <= 2'd0;
        data_out <= 1'd0;
    end else begin
        // Step 4: Implement the state transition logic
        case (state)
            2'd0: begin
                // Step 4: In State 0, if data_in is 0, stay in State 0. If data_in is 1, transition to State 1
                if (data_in == 1'd0) begin
                    state <= 2'd0;
                end else begin
                    state <= 2'd1;
                end
            end
            2'd1: begin
                // Step 4: In State 1, if data_in is 1, stay in State 1. If data_in is 0, transition to State 2
                if (data_in == 1'd1) begin
                    state <= 2'd1;
                end else begin
                    state <= 2'd2;
                end
            end
            2'd2: begin
                // Step 4: In State 2, if data_in is 0, transition to State 3. If data_in is 1, stay in State 1
                if (data_in == 1'd0) begin
                    state <= 2'd3;
                end else begin
                    state <= 2'd1;
                end
            end
            2'd3: begin
                // Step 4: In State 3, set data_out to 1 and transition to State 0
                data_out <= 1'd1;
                state <= 2'd0;
            end
        endcase
    end
end

// Step 3: If the current state does not satisfy the last state of a "pulse" (State 3), set data_out to 0
always @(posedge clk) begin
    if (state != 2'd3) begin
        data_out <= 1'd0;
    end
end

endmodule