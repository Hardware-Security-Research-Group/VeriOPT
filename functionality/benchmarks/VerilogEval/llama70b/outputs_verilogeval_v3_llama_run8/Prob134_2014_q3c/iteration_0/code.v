// Step 1: Define the module and its ports
module TopModule(
    input  clk,
    input  x,
    input  [2:0] y,
    output Y0,
    output z
);

// Step 2: Determine the state representation
reg [2:0] Y; // 3-bit signal to represent the state

// Step 3: Implement the next state logic
always @(posedge clk) begin
    // Determine the next state based on the present state and input x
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
assign Y0 = Y[0]; // Y0 is Y[0] of the next state signal

// Step 6: Implement the state update logic
// Reset the state Y to a default value (e.g., 000)
initial Y = 3'b000;

endmodule