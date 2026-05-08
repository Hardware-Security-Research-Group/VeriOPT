module TopModule(
    input  clk,
    input  x,
    input  [2:0] y,
    output Y0,
    output z
);

// Step 1: Define the module and its ports
// a. Define the module name as TopModule.
// b. Declare the input ports: clk, x, and y (3 bits).
// c. Declare the output ports: Y0 and z.

// Step 2: Determine the states and next states
// a. Identify the present states and next states based on the given table.
// b. Determine the number of states required (in this case, 8 states: 000, 001, 010, 011, 100, 101, 110, 111).
reg [2:0] present_state; // Present state register

// Step 3: Implement the next state logic
// a. Implement the next state logic using a case statement or if-else statements.
// b. Consider both cases (x=0 and x=1) for each present state.
always @(posedge clk) begin
    case (present_state)
        3'b000: begin
            if (!x) present_state <= 3'b000;
            else present_state <= 3'b001;
        end
        3'b001: begin
            if (!x) present_state <= 3'b001;
            else present_state <= 3'b100;
        end
        3'b010: begin
            if (!x) present_state <= 3'b010;
            else present_state <= 3'b001;
        end
        3'b011: begin
            if (!x) present_state <= 3'b001;
            else present_state <= 3'b010;
        end
        3'b100: begin
            if (!x) present_state <= 3'b011;
            else present_state <= 3'b100;
        end
        default: present_state <= 3'b000; // Default state
    endcase
end

// Step 4: Implement the output logic
// a. Determine the output z based on the present state and input y.
// b. Implement the output logic using a case statement or if-else statements.
reg z_reg; // Output z register
always @(posedge clk) begin
    case (present_state)
        3'b000: z_reg <= 1'b0;
        3'b001: z_reg <= 1'b0;
        3'b010: z_reg <= 1'b0;
        3'b011: z_reg <= 1'b1;
        3'b100: z_reg <= 1'b1;
        default: z_reg <= 1'b0; // Default output
    endcase
end

// Step 5: Define the state register and output register
// a. Define a register to hold the present state (Y[2:0]).
// b. Define a register to hold the output z.
assign z = z_reg; // Assign output z

// Step 6: Implement the state transition and output update
// a. Update the state register and output register on the positive edge of the clock signal (clk).
// b. Reset the state register and output register to their initial values when the reset signal is active (if provided).
initial begin
    present_state <= 3'b000; // Initialize present state
    z_reg <= 1'b0; // Initialize output z
end

// Step 7: Assign the output Y0
// a. Assign the output Y0 to the least significant bit of the next state signal (Y[0]).
assign Y0 = present_state[0]; // Assign output Y0

endmodule