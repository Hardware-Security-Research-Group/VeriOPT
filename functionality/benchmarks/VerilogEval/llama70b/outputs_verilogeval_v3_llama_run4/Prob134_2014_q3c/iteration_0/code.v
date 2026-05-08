module TopModule(
    input  clk,
    input  x,
    input  [2:0] y,
    output Y0,
    output z
);

// Step 1: Define the module and its ports
// (already defined above)

// Step 2-3: Determine and implement the next state logic
reg [2:0] present_state;
reg [2:0] next_state;
always @(posedge clk) begin
    // Step 3: Implement the next state logic
    case (present_state)
        3'b000: begin
            if (!x) next_state <= 3'b000;
            else next_state <= 3'b001;
        end
        3'b001: begin
            if (!x) next_state <= 3'b001;
            else next_state <= 3'b100;
        end
        3'b010: begin
            if (!x) next_state <= 3'b010;
            else next_state <= 3'b001;
        end
        3'b011: begin
            if (!x) next_state <= 3'b001;
            else next_state <= 3'b010;
        end
        3'b100: begin
            if (!x) next_state <= 3'b011;
            else next_state <= 3'b100;
        end
        default: next_state <= 3'b000;
    endcase
    present_state <= next_state;
end

// Step 4-5: Determine and implement the output logic
reg z_reg;
always @(*) begin
    // Step 5: Implement the output logic
    case (present_state)
        3'b000: z_reg <= 1'b0;
        3'b001: z_reg <= 1'b0;
        3'b010: z_reg <= 1'b0;
        3'b011: z_reg <= 1'b1;
        3'b100: z_reg <= 1'b1;
        default: z_reg <= 1'b0;
    endcase
end

// Step 6: Define the registers and variables
// (already defined above)

// Step 7: Implement the clock and reset logic
// (already implemented above)

// Step 8: Assign the output Y0
assign Y0 = next_state[0];

// Assign the output z
assign z = z_reg;

endmodule