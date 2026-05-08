module TopModule(
    input clk,
    input reset,
    output reg shift_ena
);

// Step 1: Define the module and parameters
parameter COUNTER_WIDTH = 3; // 2^3 = 8, but we need 4 clock cycles
reg [COUNTER_WIDTH-1:0] counter;

// Step 2: Determine the reset logic
reg reset_state;
always @(posedge clk or posedge reset) begin
    // Step 2a: Reset logic to assert shift_ena for 4 cycles when reset
    if (reset) begin
        reset_state <= 1'b1;
        counter <= 0;
    end else if (reset_state && (counter < 4)) begin
        counter <= counter + 1;
    end else if (reset_state && (counter == 4)) begin
        reset_state <= 1'b0;
    end
end

// Step 3: Define the state machine
reg [1:0] state;
always @(posedge clk or posedge reset) begin
    // Step 3a: Initialize state to idle when reset
    if (reset) begin
        state <= 2'b00;
    end else begin
        // Step 3b: Transition to enable state when idle
        case (state)
            2'b00: begin
                // Step 3c: Stay in idle state until proper bit pattern is detected
                // For this example, we will assume the proper bit pattern is always detected
                state <= 2'b01;
            end
            2'b01: begin
                // Step 3d: Enable shift register for 4 clock cycles
                if (counter < 4) begin
                    state <= 2'b01;
                end else begin
                    state <= 2'b00;
                end
            end
            default: state <= 2'b00;
        endcase
    end
end

// Step 4: Implement the state machine logic
always @(posedge clk or posedge reset) begin
    // Step 4a: Output shift_ena based on state and reset_state
    if (reset_state || (state == 2'b01)) begin
        shift_ena <= 1'b1;
    end else begin
        shift_ena <= 1'b0;
    end
end

// Step 5: Combine the reset logic and state machine logic
// Already combined in the above code

// Step 6: Add clock and reset sensitivity
// Already added in the above code

endmodule