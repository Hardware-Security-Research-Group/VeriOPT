module TopModule (
    input wire clk,           // Clock signal
    input wire load,          // Load signal
    input wire [1:0] ena,     // Enable signal for direction control
    input wire [99:0] data,   // Data input for loading
    output reg [99:0] q       // Output of the rotator
);

    // Internal register to hold the current contents of the rotator
    reg [99:0] q_reg;

    // Synchronous logic for load and rotation
    always @(posedge clk) begin
        // Step 4: Load Operation
        if (load) begin
            q_reg <= data;  // Load data into q_reg when load is high
        end else begin
            // Step 5: Rotation Logic
            case (ena)
                2'b01: begin
                    // Right Rotation: Rotate right by one bit
                    q_reg <= {q_reg[0], q_reg[99:1]};
                end
                2'b10: begin
                    // Left Rotation: Rotate left by one bit
                    q_reg <= {q_reg[98:0], q_reg[99]};
                end
                default: begin
                    // No Rotation: Keep the value of q_reg unchanged
                    q_reg <= q_reg;
                end
            endcase
        end
    end

    // Step 6: Output Assignment
    // Assign the internal register to the output
    assign q = q_reg;

endmodule