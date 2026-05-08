module TopModule (
    input clk,
    input load,
    input ena,
    input [1:0] amount,
    input [63:0] data,
    output reg [63:0] q
);

    // Step 2: Define Registers
    reg [63:0] shifted_data;

    // Step 3: Synchronous Load and Shift Logic in an Always Block
    always @(posedge clk) begin
        // Step 4: Implement Load Logic
        if (load) begin
            // Load the input data into q
            q <= data;
        end 
        // Step 5: Implement Shift Logic
        else if (ena) begin
            case (amount)
                // Substep 5a: Shift left by 1 bit
                2'b00: shifted_data <= q << 1;
                // Substep 5b: Shift left by 8 bits
                2'b01: shifted_data <= q << 8;
                // Substep 5c: Shift right by 1 bit (arithmetic)
                2'b10: shifted_data <= {q[63], q[63:1]};
                // Substep 5d: Shift right by 8 bits (arithmetic)
                2'b11: shifted_data <= {{8{q[63]}}, q[63:8]};
            endcase
            // Assign the shifted_data to q after shift operation
            q <= shifted_data;
        end
    end

    // Step 6: Assign Output
    // The output q is continuously assigned to the register q
    // (This is inherently handled by the output declaration)
endmodule