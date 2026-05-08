module TopModule(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output [99:0] q
);

// Step 1: Define the module and its interface
// (already defined above)

// Step 2: Determine the rotation logic
// Based on the ena signal, determine the rotation direction and amount
reg [99:0] internal_q; // internal register to store the data

// Step 3: Implement the load logic
// When load is high, load the data input into the internal register instead of rotating
always @(posedge clk) begin
    // Step 3: Implement the load logic
    if (load) begin
        internal_q <= data;
    end else begin
        // Step 4: Implement the rotation logic
        case (ena)
            2'b01: begin // rotate right by one bit
                internal_q <= {internal_q[0], internal_q[99:1]};
            end
            2'b10: begin // rotate left by one bit
                internal_q <= {internal_q[98:0], internal_q[99]};
            end
            default: begin // no rotation
                internal_q <= internal_q;
            end
        endcase
    end
end

// Step 5: Implement the output logic
// Assign the rotated or loaded data to the output q
assign q = internal_q;

// Step 6: Handle the enable signals
// (already handled in the case statement above)

// Step 7: Implement the internal register
// (already implemented as reg [99:0] internal_q)

endmodule