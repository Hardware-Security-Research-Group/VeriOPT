`timescale 1ns/1ns

// Step 1: Declare the module pulse_detect with input and output ports as specified in the ports statement.
module pulse_detect(
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 2: Declare a register state to keep track of the current state of the pulse detection process.
parameter s0 = 2'b00; // initial state
parameter s1 = 2'b01; // state after detecting 0
parameter s2 = 2'b10; // state after detecting 01
parameter s3 = 2'b11; // state after detecting 010

reg [1:0] state; // state register
reg [1:0] next_state; // next state register

// Step 3: Inside an always block, sensitive to the positive edge of the clk signal and the negative edge of the rst_n signal, implement the logic for pulse detection and output generation.
always @(posedge clk or negedge rst_n) begin
    // Step 4: In the reset condition (~rst_n), set the state register to the initial state and set the data_out output to 0, indicating no pulse.
    if (~rst_n) begin
        state <= s0;
        data_out <= 0;
    end
    else begin
        // Fix: Update the state register with the next state
        state <= next_state;
        
        // Step 5: Continue the detection process for the remaining states.
        case (state)
            s0: begin
                // Step 6: If the current state satisfies the last state of a "pulse", set data_out to 1, indicating the end of a pulse. Otherwise, set data_out to 0.
                if (data_in == 0) begin
                    // Fix: Stay in state s0 if data_in is 0
                    next_state <= s0; 
                    data_out <= 0;
                end
                else begin
                    // Fix: Transition to state s1 when data_in is 1
                    next_state <= s1; 
                    data_out <= 0;
                end
            end
            s1: begin
                if (data_in == 1) begin
                    // Fix: Transition to state s2 when data_in is 1
                    next_state <= s2; 
                    data_out <= 0;
                end
                else begin
                    // Fix: Transition back to state s0 when data_in is 0
                    next_state <= s0; 
                    data_out <= 0;
                end
            end
            s2: begin
                if (data_in == 0) begin
                    // Fix: Transition to state s3 when data_in is 0
                    next_state <= s3; 
                    data_out <= 0;
                end
                else begin
                    // Fix: Stay in state s2 when data_in is 1
                    next_state <= s2; 
                    data_out <= 0;
                end
            end
            s3: begin
                if (data_in == 0) begin
                    // Fix: Transition to state s0 and set data_out to 1 when data_in is 0
                    next_state <= s0; 
                    data_out <= 1;
                end
                else begin
                    // Fix: Transition back to state s2 when data_in is 1
                    next_state <= s2; 
                    data_out <= 0;
                end
            end
        endcase
    end
end

endmodule