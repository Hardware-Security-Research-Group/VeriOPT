// Implementation step 1: Declare the module and ports
module TopModule(
    input clk,
    input x,
    input [2:0] y,
    output Y0,
    output z
);

// Implementation step 2: Declare the registers and wires
reg [2:0] present_state; // Initial value not specified, may cause issues during simulation
reg [2:0] next_state; // Initial value not specified, may cause issues during simulation

// Implementation step 3: Implement the next state logic
always @(posedge clk) begin
    // Implementation step 3: Use a case statement to implement the next state logic
    case (present_state)
        3'b000: begin
            if (!x) begin
                next_state <= 3'b000;
            end else begin
                next_state <= 3'b001;
            end
        end
        3'b001: begin
            if (!x) begin
                next_state <= 3'b001;
            end else begin
                next_state <= 3'b100;
            end
        end
        3'b010: begin
            if (!x) begin
                next_state <= 3'b010;
            end else begin
                next_state <= 3'b001;
            end
        end
        3'b011: begin
            if (!x) begin
                next_state <= 3'b001;
            end else begin
                next_state <= 3'b010;
            end
        end
        3'b100: begin
            if (!x) begin
                next_state <= 3'b011;
            end else begin
                next_state <= 3'b100;
            end
        end
        default: begin
            next_state <= 3'b000;
        end
    endcase
end

// Implementation step 4: Implement the output logic
always @(posedge clk) begin
    // Implementation step 4: Use a case statement to implement the output logic
    case (present_state)
        3'b000: begin
            z <= 1'b0;
        end
        3'b001: begin
            z <= 1'b0;
        end
        3'b010: begin
            z <= 1'b0;
        end
        3'b011: begin
            z <= 1'b1;
        end
        3'b100: begin
            z <= 1'b1;
        end
        default: begin
            z <= 1'b0;
        end
    endcase
end

// Implementation step 5: Assign the output Y0
always @(posedge clk) begin
    // Implementation step 5: Assign the output Y0 to Y[0] of the next state signal
    Y0 <= next_state[0];
end

// Implementation step 6: Update the present state
always @(posedge clk) begin
    // Implementation step 6: Update the present state register with the next state value
    present_state <= next_state;
end

// Fix: Remove reg declaration for Y0 and z
// reg Y0; // Removed
// reg z; // Removed

endmodule