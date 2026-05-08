// Step 1: Declare the module and ports
// Fix: Declare output ports as reg instead of wire
module TopModule(
    input [99:0] in,
    output reg [99:0] out_both, // Fix: Declare as reg
    output reg [99:0] out_any, // Fix: Declare as reg
    output reg [99:0] out_different // Fix: Declare as reg
);

// Step 2-4: Define the output logic for out_both, out_any, and out_different
// Fix: Use a single always block to assign values to all three output ports
always @(*) begin
    // Initialize outputs to 0
    out_both = 0; // Fix: Use reg to assign value
    out_any = 0; // Fix: Use reg to assign value
    out_different = 0; // Fix: Use reg to assign value
    
    // Loop through each bit in the in vector
    for (integer i = 0; i < 100; i++) begin
        // Check if the current bit is not the most significant bit
        if (i < 99) begin
            // Check if the current bit and its neighbor to the left are both '1'
            if (in[i] == 1 && in[i+1] == 1) begin
                // Set the corresponding output bit in out_both to '1'
                out_both[i] = 1; // Fix: Use reg to assign value
            end
        end
        
        // Check if the current bit is not the least significant bit
        if (i > 0) begin
            // Check if the current bit or its neighbor to the right is '1'
            if (in[i] == 1 || in[i-1] == 1) begin
                // Set the corresponding output bit in out_any to '1'
                out_any[i] = 1; // Fix: Use reg to assign value
            end
        end
        
        // Calculate the index of the neighbor to the left
        integer left_index = (i == 0) ? 99 : i - 1;
        // Check if the current bit is different from its neighbor to the left
        if (in[i] != in[left_index]) begin
            // Set the corresponding output bit in out_different to '1'
            out_different[i] = 1; // Fix: Use reg to assign value
        end
    end
end

endmodule