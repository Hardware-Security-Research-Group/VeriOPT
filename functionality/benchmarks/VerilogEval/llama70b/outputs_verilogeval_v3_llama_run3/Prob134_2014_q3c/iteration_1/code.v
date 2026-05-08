module TopModule(
    input clk,
    input x,
    input [2:0] y,
    output logic Y0, // Fix: Changed output type from reg to logic
    output logic z // Fix: Changed output type from reg to logic
);

// Implementation step 1: Declare the module TopModule with the specified input and output ports
// (already done above)

// Implementation step 2: Declare a 3-bit signal Y[2:0] to represent the current state
reg [2:0] Y;

// Implementation step 3: Implement the next state logic using a case statement or if-else statement
always @(posedge clk) begin
    // Implementation step 3.1: For each current state, check the value of input x and update the next state accordingly
    reg [2:0] next_Y;
    case (Y)
        3'b000: begin
            if (!x) next_Y = 3'b000;
            else next_Y = 3'b001;
        end
        3'b001: begin
            if (!x) next_Y = 3'b001;
            else next_Y = 3'b100;
        end
        3'b010: begin
            if (!x) next_Y = 3'b010;
            else next_Y = 3'b001;
        end
        3'b011: begin
            if (!x) next_Y = 3'b001;
            else next_Y = 3'b010;
        end
        3'b100: begin
            if (!x) next_Y = 3'b011;
            else next_Y = 3'b100;
        end
        default: next_Y = 3'b000; 
    endcase
    Y <= next_Y;
end

// Implementation step 4: Implement the output logic using a case statement or if-else statement
always @(*) begin
    // Implementation step 4.1: For each current state, check the value of input y[2:0] and assign the value of output z accordingly
    case (Y)
        3'b000: z <= 0;
        3'b001: z <= 0;
        3'b010: z <= 0;
        3'b011: z <= 1;
        3'b100: z <= 1;
        default: z <= 0; 
    endcase
    Y0 <= Y[0]; // Fix: Assign Y0 as Y[0] of the current state signal
end

// Implementation step 5: Initialize the current state
initial Y = 3'b000; // Fix: Initialize Y to a default value

endmodule