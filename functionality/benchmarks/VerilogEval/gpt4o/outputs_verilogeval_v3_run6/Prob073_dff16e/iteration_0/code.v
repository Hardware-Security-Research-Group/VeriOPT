module TopModule (
    input wire clk,            // Clock signal
    input wire resetn,         // Synchronous active-low reset
    input wire [1:0] byteena,  // Byte-enable signals
    input wire [15:0] d,       // 16-bit input data
    output reg [15:0] q        // 16-bit output data
);

    // Step 2: Define the Internal Register
    reg [15:0] q_reg;

    // Step 3: Implement the Always Block
    always @(posedge clk) begin
        // Step 4: Handle Synchronous Reset
        if (!resetn) begin
            q_reg <= 16'b0; // Reset all flip-flops to 0
        end else begin
            // Step 5: Implement Byte-Enable Control Logic
            if (byteena[1]) begin
                q_reg[15:8] <= d[15:8]; // Update upper byte if byteena[1] is high
            end
            if (byteena[0]) begin
                q_reg[7:0] <= d[7:0];   // Update lower byte if byteena[0] is high
            end
        end
    end

    // Step 6: Assign Output
    assign q = q_reg;

endmodule