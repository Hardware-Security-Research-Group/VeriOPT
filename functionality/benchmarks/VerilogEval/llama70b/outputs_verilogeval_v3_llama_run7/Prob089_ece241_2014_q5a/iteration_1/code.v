// Module TopModule: A one-input one-output serial 2's complementer Moore state machine
module TopModule(
    input clk, // clock signal
    input areset, // asynchronous reset
    input x, // input bit
    output reg z // output bit
);

// Step 1: Define the States of the Moore Machine
// We'll use a simple state machine with two states: idle and accumulating
reg [1:0] state; // 2 states: idle (0) and accumulating (1)

// Step 2: Implement the Accumulation and 2's Complement Logic
// We'll use a reg to accumulate the input bits
reg [31:0] accumulator; // 32-bit accumulator for input bits
reg [31:0] ones_complement; // temporary reg for 1's complement
reg [31:0] twos_complement; // temporary reg for 2's complement

// Step 3: Handle the Output
// The output will be the 2's complement of the accumulator when reset is asserted
always @(posedge clk or negedge areset) begin
    // Step 4: Implement the Reset Logic
    if (~areset) begin // asynchronous reset
        // Reset all regs
        state <= 0; // idle state
        accumulator <= 0; // clear accumulator
        z <= 0; // clear output
    end else begin
        // Step 5: Implement the State Transition Logic
        // We'll use a case statement to handle state transitions
        case (state)
            0: begin // idle state
                // If input is 1, transition to accumulating state
                if (x == 1'b1) begin
                    state <= 1; // accumulating state
                    accumulator <= 1; // start accumulating
                end
            end
            1: begin // accumulating state
                // Keep accumulating until reset is asserted
                accumulator <= {accumulator[30:0], x}; // shift and add new bit
                // Fix 1: Calculate the 2's complement correctly
                ones_complement <= ~accumulator;
                twos_complement <= ones_complement + 1;
                // Fix 2: Output the least significant bit of the 2's complement
                z <= twos_complement[0];
                // Fix 3: Handle the timing of the output correctly
                if (~x) begin
                    state <= 0; // transition back to idle state
                end
            end
        endcase
    end
end

endmodule