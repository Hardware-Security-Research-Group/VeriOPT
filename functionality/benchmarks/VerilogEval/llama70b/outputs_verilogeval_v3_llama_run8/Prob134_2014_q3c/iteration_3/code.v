// Step 1: Define the module and its ports
// Fix: Added reset signal to the module
module TopModule(
    input  clk,
    input  rst_n, // Reset signal
    input  x,
    input  [2:0] y,
    output reg Y0,
    output reg z
);

// Step 2: Determine the state representation
reg [2:0] Y; // 3-bit signal to represent the state

// Step 3: Implement the next state logic
// Fix: Updated the always block to use the reset signal
always @(posedge clk or negedge rst_n) begin
    // Determine the next state based on the present state and input x
    if (~rst_n) begin
        // Reset the state to 0 when rst_n is low
        Y <= 3'b000;
        // Reset the output Y0 to 0 when rst_n is low
        Y0 <= 1'b0;
        // Reset the output z to 0 when rst_n is low
        z <= 1'b0;
    end
    else begin
        case (Y)
            3'b000: begin
                // Step 3a: Next state when x is 0
                if (~x) Y <= 3'b000;
                // Step 3b: Next state when x is 1
                else Y <= 3'b001;
            end
            3'b001: begin
                // Step 3c: Next state when x is 0
                if (~x) Y <= 3'b001;
                // Step 3d: Next state when x is 1
                else Y <= 3'b100;
            end
            3'b010: begin
                // Step 3e: Next state when x is 0
                if (~x) Y <= 3'b010;
                // Step 3f: Next state when x is 1
                else Y <= 3'b001;
            end
            3'b011: begin
                // Step 3g: Next state when x is 0
                if (~x) Y <= 3'b001;
                // Step 3h: Next state when x is 1
                else Y <= 3'b010;
            end
            3'b100: begin
                // Step 3i: Next state when x is 0
                if (~x) Y <= 3'b011;
                // Step 3j: Next state when x is 1
                else Y <= 3'b100;
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Determine the output z based on the present state and input x
    case (Y)
        3'b000: z <= 1'b0;
        3'b001: z <= 1'b0;
        3'b010: z <= 1'b0;
        3'b011: z <= 1'b1;
        3'b100: z <= 1'b1;
    endcase
end

// Step 5: Implement the Y0 output logic
// Fix: Assign Y0 directly from Y without using an initial statement
assign Y0 = Y[0]; // Y0 is Y[0] of the next state signal

// Fix: Added an initial statement to set the initial value of Y to 0
initial begin
    Y = 3'b000;
    Y0 = 1'b0;
    z = 1'b0;
end

endmodule