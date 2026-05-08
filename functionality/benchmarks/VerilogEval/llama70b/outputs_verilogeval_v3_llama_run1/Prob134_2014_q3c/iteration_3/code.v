// Step 1: Declare the module
module TopModule(
    input  clk,
    input  x,
    input  [2:0] y,
    output reg Y0,
    output reg z
);

// Step 2: Define the state machine
// We need to define the present state and next state as 3-bit registers, Y[2:0]
reg [2:0] Y;

// Step 3: Determine the next state
// Use the table provided to determine the next state for each present state and input x
always @(posedge clk) begin
    // Step 3a: Define the case statement to determine the next state
    case (Y)
        3'b000: begin
            // Step 3b: Use the table provided to fill in the next state values for each present state and input x
            if (!x) Y <= 3'b000;
            else Y <= 3'b001;
        end
        3'b001: begin
            if (!x) Y <= 3'b001;
            else Y <= 3'b100;
        end
        3'b010: begin
            if (!x) Y <= 3'b010;
            else Y <= 3'b001;
        end
        3'b011: begin
            if (!x) Y <= 3'b001;
            else Y <= 3'b010;
        end
        3'b100: begin
            if (!x) Y <= 3'b011;
            else Y <= 3'b100;
        end
        default: Y <= 3'b000; // default state
    endcase
    // Fix: Added a debug statement to print out the current state and the output z
    $display("Current state: %b, Output z: %b", Y, z);
end

// Step 4: Assign the output
// Assign the output z based on the present state and input x
always @(*) begin
    // Step 4a: Assign the output z
    case (Y)
        3'b000: z <= 0;
        3'b001: z <= 0;
        3'b010: z <= 0;
        3'b011: z <= 1;
        3'b100: z <= 1;
        default: z <= 0; // default output
    endcase
end

// Step 5: Assign the output Y0
// Assign the output Y0 to Y[0] of the present state signal
always @(posedge clk) begin
    Y0 <= Y[0]; // Assign Y0 to Y[0] of the present state signal
end

// Step 6: Initialize the state register Y
// Fix: Removed the reset signal and initialized the state register Y to 000
initial Y <= 3'b000;

endmodule