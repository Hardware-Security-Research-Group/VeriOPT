// Step 1: Define the States of the Moore Machine
// We'll use a simple state machine with two states: idle and accumulating
module TopModule(
    input clk, // clock signal
    input areset, // asynchronous reset
    input x, // input bit
    output reg z // output bit
);

// Step 2: Determine the State Transitions
// We'll use a reg to keep track of the current state
reg [1:0] state; // 2 states: idle (0) and accumulating (1)

// Step 3: Implement the Accumulation and 2's Complement Logic
// We'll use a reg to accumulate the input bits
reg [31:0] accumulator; // 32-bit accumulator for input bits
reg [31:0] ones_complement; // temporary reg for 1's complement
reg [31:0] twos_complement; // temporary reg for 2's complement

// Step 4: Handle the Output
// The output will be the 2's complement of the accumulator when reset is asserted
always @(posedge clk or negedge areset) begin
    // Step 5: Implement the Reset Logic
    if (~areset) begin // asynchronous reset
        // Reset all regs
        state <= 0; // idle state
        accumulator <= 0; // clear accumulator
        z <= 0; // clear output
    end else begin
        // Step 6: Define the Signals and Variables
        // We'll use a case statement to handle state transitions
        case (state)
            0: begin // idle state
                // If reset is released, transition to accumulating state
                if (x == 1'b1) begin
                    state <= 1; // accumulating state
                    accumulator <= 1; // start accumulating
                end
            end
            1: begin // accumulating state
                // Keep accumulating until reset is asserted
                accumulator <= {accumulator[30:0], x}; // shift and add new bit
                if (~areset) begin // reset asserted
                    // Calculate 1's complement
                    ones_complement <= ~accumulator;
                    // Calculate 2's complement
                    twos_complement <= ones_complement + 1;
                    z <= twos_complement[0]; // output least significant bit
                    state <= 0; // transition back to idle state
                end
            end
        endcase
    end
end

endmodule