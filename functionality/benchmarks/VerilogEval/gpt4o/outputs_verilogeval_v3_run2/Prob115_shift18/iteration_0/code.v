module TopModule (
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

    // Step 3: Always block for synchronous operations
    always @(posedge clk) begin
        // Step 4: Load operation
        if (load) begin
            q <= data; // Load the input data into the register q
        end
        // Step 5: Enable shifting logic
        else if (ena) begin
            // Step 6: Shift direction and amount
            case (amount)
                2'b00: q <= q << 1;  // Shift left by 1 bit
                2'b01: q <= q << 8;  // Shift left by 8 bits
                2'b10: q <= $signed(q) >>> 1; // Arithmetic shift right by 1 bit
                2'b11: q <= $signed(q) >>> 8; // Arithmetic shift right by 8 bits
                default: q <= q; // Default case to maintain current state
            endcase
        end
    end

endmodule