// Step 1: Declare the module and ports
module TopModule(
    input [99:0] in,
    output [99:0] out_both,
    output [99:0] out_any,
    output [99:0] out_different
);

// Step 2: Define the output logic for out_both
// Step 2a: Loop through each bit in the in vector
// Step 2b: Check if the current bit and its neighbor to the left are both '1'
// Step 2c: Set the corresponding output bit in out_both
always @(*) begin
    // Initialize out_both to 0
    out_both = 0;
    // Loop through each bit in the in vector
    for (int i = 0; i < 100; i++) begin
        // Check if the current bit is not the most significant bit
        if (i < 99) begin
            // Check if the current bit and its neighbor to the left are both '1'
            if (in[i] == 1 && in[i+1] == 1) begin
                // Set the corresponding output bit in out_both to '1'
                out_both[i] = 1;
            end
        end
    end
end

// Step 3: Define the output logic for out_any
// Step 3a: Loop through each bit in the in vector
// Step 3b: Check if the current bit or its neighbor to the right is '1'
// Step 3c: Set the corresponding output bit in out_any
always @(*) begin
    // Initialize out_any to 0
    out_any = 0;
    // Loop through each bit in the in vector
    for (int i = 0; i < 100; i++) begin
        // Check if the current bit is not the least significant bit
        if (i > 0) begin
            // Check if the current bit or its neighbor to the right is '1'
            if (in[i] == 1 || in[i-1] == 1) begin
                // Set the corresponding output bit in out_any to '1'
                out_any[i] = 1;
            end
        end
    end
end

// Step 4: Define the output logic for out_different
// Step 4a: Loop through each bit in the in vector
// Step 4b: Check if the current bit is different from its neighbor to the left
// Step 4c: Set the corresponding output bit in out_different
always @(*) begin
    // Initialize out_different to 0
    out_different = 0;
    // Loop through each bit in the in vector
    for (int i = 0; i < 100; i++) begin
        // Calculate the index of the neighbor to the left
        int left_index = (i == 0) ? 99 : i - 1;
        // Check if the current bit is different from its neighbor to the left
        if (in[i] != in[left_index]) begin
            // Set the corresponding output bit in out_different to '1'
            out_different[i] = 1;
        end
    end
end

endmodule