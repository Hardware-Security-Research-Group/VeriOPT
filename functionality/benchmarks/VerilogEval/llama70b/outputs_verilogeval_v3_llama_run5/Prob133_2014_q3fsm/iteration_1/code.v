`timescale 1ns/1ns

module TopModule(
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// step1: Declare the module TopModule with the specified input and output ports
// (already done above)

// Define the states of the finite state machine
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;

// Define a counter to count the number of w = 1 in the next three clock cycles
reg [1:0] counter;

// Define a register to store the current state
reg [1:0] state;

// Define a register to store the previous values of w
reg [2:0] w_prev;

// step2: Define the states of the finite state machine and the corresponding transitions
always @(posedge clk) begin
    // step3: Implement the state transition logic using an always block sensitive to the positive edge of the clock
    if (reset) begin
        // step5: Implement the reset logic to reset the FSM to state A when the reset signal is active high
        // Fix: Removed the extra declaration of z
        state <= A;
        z <= 0; // Using the output port z directly
        counter <= 0;
        w_prev <= 0;
    end else begin
        case (state)
            A: begin
                // If s = 0, stay in state A; if s = 1, move to state B
                if (s == 1) begin
                    state <= B;
                    w_prev <= {w, 2'b00};
                    counter <= 0;
                end else begin
                    state <= A;
                end
            end
            B: begin
                // Count the number of w = 1 in the next three clock cycles
                counter <= counter + (w ? 1 : 0);
                w_prev <= {w, w_prev[2:1]};
                if (w_prev == 3'b101 || w_prev == 3'b110 || w_prev == 3'b011) begin
                    state <= C;
                end else if (w_prev == 3'b111) begin
                    state <= B;
                end else if (counter == 2) begin
                    state <= C;
                end else begin
                    state <= B;
                end
            end
            C: begin
                // Set output z to 1 if w = 1 in exactly two of the previous three clock cycles, otherwise set z to 0
                if (counter == 2) begin
                    z <= 1;
                end else begin
                    z <= 0;
                end
                state <= B;
            end
        endcase
    end
end

// step4: Implement the counter logic to count the number of w = 1 in the next three clock cycles
// (already done above)

// step6: Assign the output signal z based on the current state and the count of w = 1
// (already done above)

endmodule