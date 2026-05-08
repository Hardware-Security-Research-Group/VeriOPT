module pulse_detect (
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Declare a register state to keep track of the current state of the pulse detection process
reg [1:0] state;

// Declare a register to keep track of the previous value of data_in
reg prev_data_in;

// Declare a counter to keep track of the number of clock cycles since the pulse started
reg [2:0] counter;

always @(posedge clk or negedge rst_n) begin
    // In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0
    if (~rst_n) begin
        state <= 2'd0;
        prev_data_in <= 1'd0;
        counter <= 2'd0;
        data_out <= 1'd0;
    end else begin
        // Implement the state transition logic
        case (state)
            2'd0: begin
                // If data_in is 1 and the previous value of data_in is 0, transition to State 1
                if (data_in == 1'd1 && prev_data_in == 1'd0) begin
                    state <= 2'd1;
                    counter <= 2'd1; // Initialize the counter to 1
                end
            end
            2'd1: begin
                // If data_in is 1, increment the counter and remain in State 1
                if (data_in == 1'd1) begin
                    counter <= counter + 1'd1; // Increment the counter
                    if (counter == 2'd3) begin
                        // If the counter reaches 3, transition to State 2
                        state <= 2'd2;
                    end else begin
                        state <= 2'd1;
                    end
                end else if (data_in == 1'd0) begin
                    // If data_in is 0, check if the counter is greater than or equal to 1
                    if (counter >= 2'd1) begin
                        // If the counter is greater than or equal to 1, transition to State 2
                        state <= 2'd2;
                    end else begin
                        // If the counter is less than 1, transition to State 0 and reset the counter
                        state <= 2'd0;
                        counter <= 2'd0; // Reset the counter
                    end
                end
            end
            2'd2: begin
                // Set data_out to 1 and transition to State 0
                data_out <= 1'd1;
                state <= 2'd0;
                counter <= 2'd0; // Reset the counter
            end
        endcase
        // Update the previous value of data_in
        prev_data_in <= data_in;
    end
end

// If the current state is not State 2, set data_out to 0
always @(posedge clk) begin
    if (state != 2'd2) begin
        data_out <= 1'd0;
    end
end

endmodule