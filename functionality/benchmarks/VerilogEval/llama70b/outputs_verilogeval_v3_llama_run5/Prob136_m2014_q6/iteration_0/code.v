// Step 1: Define the states and their corresponding binary representations
// Define the states A, B, C, D, E, F and assign them unique binary values
// Use the following binary representations: A = 3'b000, B = 3'b001, C = 3'b010, D = 3'b011, E = 3'b100, F = 3'b101
module TopModule(
    input clk,
    input reset,
    input w,
    output reg z
);

// Step 2: Determine the next state logic for each state
// Create a table or list of the next states for each current state and input combination
// Use the following next state logic:
//   - A (0) --0--> B
//   - A (0) --1--> A
//   - B (0) --0--> C
//   - B (0) --1--> D
//   - C (0) --0--> E
//   - C (0) --1--> D
//   - D (0) --0--> F
//   - D (0) --1--> A
//   - E (1) --0--> E
//   - E (1) --1--> D
//   - F (1) --0--> C
//   - F (1) --1--> D

// Step 3: Implement the state register and next state logic
// Declare a register to hold the current state (e.g., reg [2:0] state)
reg [2:0] state;

// Step 4: Implement the output logic
// Determine the output z for each state
// Use a case statement or if-else statements to implement the output logic

// Step 5: Add reset logic
// Add a reset signal to reset the state register to its initial value (e.g., A = 3'b000)
// Use the reset signal to reset the state register on the positive edge of the clock

// Step 6: Combine the state register, next state logic, output logic, and reset logic
// Combine the Verilog code from the previous steps into a single module
// Use the always block to implement the sequential logic
always @(posedge clk or negedge reset) begin
    // Step 5: Add reset logic
    if (!reset) begin
        // Reset the state register to its initial value (e.g., A = 3'b000)
        state <= 3'b000;
    end else begin
        // Step 3: Implement the state register and next state logic
        case (state)
            3'b000: begin
                // A (0) --0--> B
                // A (0) --1--> A
                if (w) begin
                    state <= 3'b000;
                end else begin
                    state <= 3'b001;
                end
            end
            3'b001: begin
                // B (0) --0--> C
                // B (0) --1--> D
                if (w) begin
                    state <= 3'b011;
                end else begin
                    state <= 3'b010;
                end
            end
            3'b010: begin
                // C (0) --0--> E
                // C (0) --1--> D
                if (w) begin
                    state <= 3'b011;
                end else begin
                    state <= 3'b100;
                end
            end
            3'b011: begin
                // D (0) --0--> F
                // D (0) --1--> A
                if (w) begin
                    state <= 3'b000;
                end else begin
                    state <= 3'b110;
                end
            end
            3'b100: begin
                // E (1) --0--> E
                // E (1) --1--> D
                if (w) begin
                    state <= 3'b011;
                end else begin
                    state <= 3'b100;
                end
            end
            3'b110: begin
                // F (1) --0--> C
                // F (1) --1--> D
                if (w) begin
                    state <= 3'b011;
                end else begin
                    state <= 3'b010;
                end
            end
            default: begin
                state <= 3'b000;
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Determine the output z for each state
    case (state)
        3'b000: z <= 0;
        3'b001: z <= 0;
        3'b010: z <= 0;
        3'b011: z <= 0;
        3'b100: z <= 1;
        3'b110: z <= 1;
        default: z <= 0;
    endcase
end

endmodule