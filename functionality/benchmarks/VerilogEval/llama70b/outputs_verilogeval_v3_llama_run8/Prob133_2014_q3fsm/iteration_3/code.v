module TopModule(
    input  clk,
    input  reset,
    input  s,
    input  w,
    output reg z
);

// Step 1: Define the states of the finite state machine (FSM)
reg [1:0] state; // 2 states: A (0) and B (1)
reg [2:0] counter; // Counter for 3 clock cycles in state B
reg [2:0] w_count; // Counter for w = 1 in 3 clock cycles

// Step 2: Implement the state machine logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the state machine to state A
        state <= 2'b00; 
        // Reset the counter and w_count
        counter <= 3'b000; 
        w_count <= 3'b000; 
        // Reset the output z
        z <= 1'b0; 
    end else begin
        case(state)
            2'b00: begin // State A
                // If the 's' signal is high, transition to state B
                if (s) begin
                    // Fix 1: Move to state B and reset counter and w_count
                    state <= 2'b01; 
                    counter <= 3'b001; 
                    w_count <= 3'b000; 
                end
            end
            2'b01: begin // State B
                // Fix 2: Ignore the 's' signal after state A to B transition
                if (s) begin
                    // Do nothing, ignore 's' signal
                end else begin
                    // Increment the counter
                    counter <= counter + 1'b1; 
                    // If the 'w' signal is high, increment the w_count
                    if (w) begin 
                        w_count <= w_count + 1'b1;
                    end
                    // Check if the counter has reached 3
                    if (counter == 3'b100) begin 
                        // Check if the w_count is 2 or 3
                        if (w_count == 3'b010 || w_count == 3'b100) begin 
                            // Set the output z to 1
                            z <= 1'b1; 
                        end else begin
                            // Set the output z to 0
                            z <= 1'b0; 
                        end
                        // Reset the counter and w_count
                        counter <= 3'b000; 
                        w_count <= 3'b000; 
                    end else begin
                        // Fix 3: Reset the output z to 0 when counter is not at the end of 3 clock cycles
                        z <= 1'b0;
                    end
                end
            end
        endcase
    end
end

endmodule