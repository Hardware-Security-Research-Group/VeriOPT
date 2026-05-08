module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// Define the states of the FSM
parameter idle = 2'b00;
parameter byte1 = 2'b01;
parameter byte2 = 2'b10;
parameter byte3 = 2'b11;

// Declare registers to keep track of the current state and the received bytes
reg [1:0] state; // current state of the FSM
reg [1:0] byte_count; // count the number of bytes received in a message
reg done_reg; // register to store the done signal

// Implement the FSM logic
always @(posedge clk or posedge reset) begin
    // step4: Implement the reset logic
    // Fix: Correctly handle the active high reset signal
    if (reset) begin
        // Reset state to idle
        state <= idle;
        // Reset byte count to 0
        byte_count <= 2'b00;
        // Reset done to 0
        done_reg <= 1'b0;
        // Reset done to 0
        done <= 1'b0;
    end else begin
        // Implement the FSM logic
        case (state)
            idle: begin
                // Check if the input byte has in[3]=1
                if (in[3] == 1'b1) begin
                    // Transition to byte1 state
                    state <= byte1;
                    // Increment byte count
                    byte_count <= 2'b01;
                end else begin
                    // Stay in idle state
                    state <= idle;
                    // Reset byte count to 0
                    byte_count <= 2'b00;
                end
            end
            byte1: begin
                // Transition to byte2 state
                state <= byte2;
                // Increment byte count
                byte_count <= 2'b10;
            end
            byte2: begin
                // Transition to byte3 state
                state <= byte3;
                // Increment byte count
                byte_count <= 2'b11;
            end
            byte3: begin
                // Set done to 1
                done_reg <= 1'b1;
                // Transition back to idle state
                state <= idle;
                // Reset byte count to 0
                byte_count <= 2'b00;
            end
        endcase
    end
end

// Fix: Reset done to 0 when state is not byte3
always @(posedge clk) begin
    if (state != byte3) begin
        // Reset done to 0
        done_reg <= 1'b0;
    end
    // Assign done_reg to done
    done <= done_reg;
end

endmodule