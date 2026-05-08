module TopModule(
    input [99:0] in,              // 100-bit input vector
    output reg [99:0] out_both,   // 100-bit output for both condition
    output reg [99:0] out_any,    // 100-bit output for any condition
    output reg [99:0] out_different // 100-bit output for different condition
);

    integer i; // Loop variable

    // Step 2: Implement `out_both` Logic
    always @* begin
        // Set out_both[99] to 0 since in[99] has no neighbour to the left
        out_both[99] = 0;
        // Loop through bits 0 to 98
        for (i = 0; i < 99; i = i + 1) begin
            out_both[i] = in[i] & in[i + 1]; // Check if both in[i] and in[i+1] are 1
        end
    end

    // Step 3: Implement `out_any` Logic
    always @* begin
        // Set out_any[0] to 0 since in[0] has no neighbour to the right
        out_any[0] = 0;
        // Loop through bits 1 to 99
        for (i = 1; i < 100; i = i + 1) begin
            out_any[i] = in[i] | in[i - 1]; // Check if any of in[i] or in[i-1] is 1
        end
    end

    // Step 4: Implement `out_different` Logic
    always @* begin
        // Loop through bits 0 to 99
        for (i = 0; i < 100; i = i + 1) begin
            if (i == 99) begin
                out_different[i] = in[i] ^ in[0]; // Wrapping around for in[99]
            end else begin
                out_different[i] = in[i] ^ in[i + 1]; // Check if in[i] is different from in[i+1]
            end
        end
    end

endmodule