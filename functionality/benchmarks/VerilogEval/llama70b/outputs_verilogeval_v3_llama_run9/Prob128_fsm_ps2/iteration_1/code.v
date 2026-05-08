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

// Implement the FSM logic
always @(posedge clk or posedge reset) begin
    // step4: Implement the reset logic
    // Fix: Correctly handle the active high reset signal
    if (reset) begin
        state <= idle; // reset state to idle
        byte_count <= 2'b00; // reset byte count to 0
        done <= 1'b0; // reset done to 0
    end else begin
        // Implement the FSM logic
        case (state)
            idle: begin
                // Check if the input byte has in[3]=1
                if (in[3] == 1'b1) begin
                    state <= byte1; // transition to byte1 state
                    byte_count <= 2'b01; // increment byte count
                end else begin
                    state <= idle; // stay in idle state
                    byte_count <= 2'b00; // reset byte count to 0
                end
            end
            byte1: begin
                // Transition to byte2 state
                state <= byte2;
                byte_count <= 2'b10; // increment byte count
            end
            byte2: begin
                // Transition to byte3 state
                state <= byte3;
                byte_count <= 2'b11; // increment byte count
            end
            byte3: begin
                // Set done to 1
                done <= 1'b1; 
                state <= idle; // transition back to idle state
                byte_count <= 2'b00; // reset byte count to 0
            end
        endcase
    end
end

// Fix: Reset done to 0 when state is not byte3
always @(posedge clk) begin
    if (state!= byte3) begin
        done <= 1'b0; // reset done to 0
    end
end

endmodule