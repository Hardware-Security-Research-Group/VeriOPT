module TopModule (
    input wire clk,
    input wire areset,
    input wire load,
    input wire ena,
    input wire [3:0] data,
    output reg [3:0] q
);

// Implementation Step 1: Module Declaration
// The module is declared with the specified input and output ports.

// Implementation Step 2: Register Declaration
// The register q is already declared in the module's port list; no need for additional declaration inside the module.

// Implementation Step 3: Asynchronous Reset Logic
// Always block sensitive to the positive edge of clk and areset.
always @(posedge clk or posedge areset) begin
    // Check if areset is high
    if (areset) begin
        // Set the register q to zero
        q <= 4'b0000;
    end
    else begin
        // Implementation Step 4: Shift Register Operation

        // Implementation Step 4a: Load Operation
        // Check if load signal is high
        if (load) begin
            // Load the value of data into the q register
            q <= data;
        end
        // Implementation Step 4b: Shift Operation
        // If load is not high, check if ena is high
        else if (ena) begin
            // Perform the right shift operation
            // q[3:1] gets q[2:0] (shifting bits to the right)
            q <= {1'b0, q[3:1]};
        end
    end
end

// Implementation Step 5: Output Assignment
// The output q directly reflects the current state of the register
// This is inherently done as q is already declared as an output reg.

endmodule