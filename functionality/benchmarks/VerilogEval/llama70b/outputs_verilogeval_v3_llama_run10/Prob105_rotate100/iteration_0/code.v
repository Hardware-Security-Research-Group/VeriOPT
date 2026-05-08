module TopModule(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output [99:0] q
);

// Step 1: Declare the module and its ports
// The module TopModule is declared with the specified input and output ports

// Step 2: Define the internal registers and signals
reg [99:0] internal_reg; // Internal register to store the current state of the rotator

// Step 3: Implement the load functionality
always @(posedge clk) begin
    // Implement the load functionality (Step 3)
    if (load) begin
        // If load is high, load the data into the internal register
        internal_reg <= data;
    end else begin
        // Step 4: Implement the rotation logic
        case (ena)
            2'b01: begin
                // If ena is 2'b01, rotate the bits to the right by one position
                internal_reg <= {internal_reg[0], internal_reg[99:1]};
            end
            2'b10: begin
                // If ena is 2'b10, rotate the bits to the left by one position
                internal_reg <= {internal_reg[98:0], internal_reg[99]};
            end
            default: begin
                // If ena is 2'b00 or 2'b11, do not rotate the bits
                internal_reg <= internal_reg;
            end
        endcase
    end
end

// Step 5: Assign the output
// Assign the contents of the internal register to the output q
assign q = internal_reg;

endmodule