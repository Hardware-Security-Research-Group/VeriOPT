module TopModule(
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Define the states of the FSM as enumeration values
parameter A = 2'b00, B = 2'b01;

// Declare the current_state register
reg [1:0] current_state;

// Declare the w_count register to count the number of w = 1 in the next three clock cycles
reg [2:0] w_count;

// Declare a flag to indicate whether the state machine has transitioned to state B
reg flag;

// Initialize the current_state, w_count, and flag registers
initial current_state = A;
initial w_count = 0;
initial flag = 0;
initial z = 0;

// Implement the state transition logic and the logic to count the number of w = 1
always @(posedge clk or posedge reset) begin
    // Reset the state machine when the reset signal is high
    if (reset) begin
        current_state <= A;
        w_count <= 0;
        flag <= 0;
        z <= 0;
    end else begin
        // Transition to state B when the state machine is in state A and the s input is 1
        if (current_state == A && s) begin
            // Transition to state B
            current_state <= B;
            // Set the flag to indicate that the state machine has transitioned to state B
            flag <= 1;
            // Reset the w_count register
            w_count <= 0;
        end else if (current_state == B) begin
            // Count the number of w = 1 in the next three clock cycles
            if (w) begin
                // Increment the w_count register when w is 1
                w_count <= w_count + 1;
            end
            // Check if the count of w = 1 is exactly 2 and the flag is set
            if (w_count == 2 && flag) begin
                // Set the output z to 1
                z <= 1;
                // Reset the flag
                flag <= 0;
                // Reset the w_count register
                w_count <= 0;
            end else if (w_count == 3) begin
                // Reset the w_count register
                w_count <= 0;
                // Reset the output z
                z <= 0;
            end
        end
    end
end

endmodule