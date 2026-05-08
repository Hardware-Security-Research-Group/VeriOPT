module TopModule (
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output reg [99:0] q
);

// Register to hold the current value of the rotator
reg [99:0] q_reg;

// Always block for synchronous operations based on the clock signal
always @(posedge clk) begin
    // Step 4a: Synchronous load
    if (load) begin
        // Load q_reg with input data[99:0]
        q_reg <= data;
    end
    else begin
        // Step 4b: Check ena for rotating
        case (ena)
            2'b01: begin
                // Step 4b1: Rotate right by one bit
                q_reg <= {q_reg[0], q_reg[99:1]};
            end
            2'b10: begin
                // Step 4b2: Rotate left by one bit
                q_reg <= {q_reg[98:0], q_reg[99]};
            end
            default: begin
                // Step 4b3: Do not change q_reg for 2'b00 or 2'b11
                q_reg <= q_reg;
            end
        endcase
    end
end

// Step 5: Continuously assign the value of q_reg to output q
assign q = q_reg;

endmodule