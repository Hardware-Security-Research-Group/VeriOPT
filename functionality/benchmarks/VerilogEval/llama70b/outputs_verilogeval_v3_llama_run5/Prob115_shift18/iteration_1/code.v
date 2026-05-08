module TopModule (
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

// Step 1: Declare the module TopModule with the given interface
// (Already done in the module declaration above)

// Step 2: Determine the shift operation based on the amount signal
reg [1:0] amount_reg;

// Step 3: Implement the synchronous load operation
always @(posedge clk) begin
    // Check if the load signal is active high
    if (load) begin
        // Load the shift register with the data input
        q <= data;
    end else if (ena) begin
        // Step 4: Implement the shift operation
        case (amount)
            2'b00: begin
                // Shift left by 1 bit
                q <= {q[62:0], 1'b0};
            end
            2'b01: begin
                // Shift left by 8 bits
                q <= {q[55:0], 8'b0}; // Fix: changed q[63:8] to q[55:0]
            end
            2'b10: begin
                // Shift right by 1 bit (arithmetic right shift)
                if (q[63]) begin
                    q <= {q[63], q[63:1]}; // Fix: added comment to explain arithmetic right shift
                end else begin
                    q <= {1'b0, q[63:1]};
                end
            end
            2'b11: begin
                // Shift right by 8 bits (arithmetic right shift)
                if (q[63]) begin
                    q <= {8{q[63]}, q[56:0]}; // Fix: changed q[63:8] to q[56:0] and used correct repeat operator
                end else begin
                    q <= {8'b0, q[56:0]}; // Fix: changed q[63:8] to q[56:0]
                end
            end
        endcase
    end
end

// Step 5: Implement the enable signal
// (Already done in the if statement above)

// Step 6: Assign the output q
// (Already done in the always block above)

// Step 7: Handle the arithmetic right shift
// (Already done in the shift right operations above)

endmodule