module TopModule(
    input clk,
    input load,
    input [1:0] ena,
    input [99:0] data,
    output [99:0] q
);

// Step 1: Define the module interface
// Module interface is defined above

// Step 2: Declare the internal signals and registers
reg [99:0] rotator; // 100-bit register to store the current state of the rotator

// Step 3: Implement the load functionality
// Use an always block to load the data into the rotator when the load signal is high
always @(posedge clk) begin
    // Step 3: Load the data into the rotator when the load signal is high
    if (load) begin
        rotator <= data;
    end else begin
        // Step 4: Implement the rotation functionality
        case (ena)
            2'b01: begin // Rotate the bits right by one position
                rotator <= {rotator[0], rotator[99:1]};
            end
            2'b10: begin // Rotate the bits left by one position
                rotator <= {rotator[98:0], rotator[99]};
            end
            default: begin // Do not rotate when ena is 2'b00 or 2'b11
                rotator <= rotator;
            end
        endcase
    end
end

// Step 5: Implement the output logic
// Assign the current state of the rotator to the output port q
assign q = rotator;

endmodule