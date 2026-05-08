// Step 1: Define the module and its interface
module TopModule(
    input [5:0] y, // 6-bit input
    input w,      // 1-bit input
    input rst_n,  // reset signal
    output Y1,    // 1-bit output
    output Y3     // 1-bit output
);

// Step 2: Understand the state machine
// Since we are using one-hot encoding, we can directly use the bits of 'y' to represent the states
// We will use these bits to determine the next state
// The state machine has the following states:
// - State A: 000001
// - State B: 000010
// - State C: 000100
// - State D: 001000
// - State E: 010000
// - State F: 100000

// Step 3: Derive the logic equations for Y1 and Y3
// Y1 corresponds to state B, so it should be 1 when the next state is B
// Y3 corresponds to state D, so it should be 1 when the next state is D

// From the state machine, we can see that:
// - State A (000001) goes to B (000010) when w = 0
// - State B (000010) goes to C (000100) when w = 0, and to D (001000) when w = 1
// - State C (000100) goes to E (010000) when w = 0, and to D (001000) when w = 1
// - State D (001000) goes to F (100000) when w = 0, and to A (000001) when w = 1
// - State E (010000) stays in E when w = 1, and goes to D (001000) when w = 0
// - State F (100000) goes to C (000100) when w = 0, and to D (001000) when w = 1

// Based on the above transitions, we can derive the logic equations for Y1 and Y3:
// We are using one-hot encoding, so we can directly use the bits of 'y' to represent the states
// We will use these bits to determine the next state

// Step 4: Implement the reset condition
// The module should reset into state A when the reset signal is asserted
reg [5:0] y_reg;
always @(posedge w or negedge rst_n) begin
    if (!rst_n) begin
        // Reset the state to A (000001) when the reset signal is asserted
        y_reg <= 6'b000001;
    end else begin
        // Update the state based on the current state and the input w
        case (y)
            6'b000001: begin
                if (!w) begin
                    // State A goes to B when w = 0
                    y_reg <= 6'b000010;
                end else begin
                    // State A stays in A when w = 1
                    y_reg <= 6'b000001;
                end
            end
            6'b000010: begin
                if (!w) begin
                    // State B goes to C when w = 0
                    y_reg <= 6'b000100;
                end else begin
                    // State B goes to D when w = 1
                    y_reg <= 6'b001000;
                end
            end
            6'b000100: begin
                if (!w) begin
                    // State C goes to E when w = 0
                    y_reg <= 6'b010000;
                end else begin
                    // State C goes to D when w = 1
                    y_reg <= 6'b001000;
                end
            end
            6'b001000: begin
                if (!w) begin
                    // State D goes to F when w = 0
                    y_reg <= 6'b100000;
                end else begin
                    // State D goes to A when w = 1
                    y_reg <= 6'b000001;
                end
            end
            6'b010000: begin
                if (!w) begin
                    // State E goes to D when w = 0
                    y_reg <= 6'b001000;
                end else begin
                    // State E stays in E when w = 1
                    y_reg <= 6'b010000;
                end
            end
            6'b100000: begin
                if (!w) begin
                    // State F goes to C when w = 0
                    y_reg <= 6'b000100;
                end else begin
                    // State F goes to D when w = 1
                    y_reg <= 6'b001000;
                end
            end
        endcase
    end
end

// Step 5: Derive the logic equations for Y1 and Y3 based on the updated state
// Y1 corresponds to state B, so it should be 1 when the next state is B
// Y3 corresponds to state D, so it should be 1 when the next state is D

assign Y1 = y_reg[1]; // Y1 is 1 when the state is B
assign Y3 = y_reg[3]; // Y3 is 1 when the state is D

endmodule