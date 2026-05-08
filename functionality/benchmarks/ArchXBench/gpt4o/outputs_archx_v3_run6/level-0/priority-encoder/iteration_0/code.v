module priority_encoder_4to2 (
    input  [3:0] in,     // Step 1: Declare input port
    output reg [1:0] out, // Step 2: Declare 2-bit output
    output reg        valid // Step 2: Declare valid output
);

// Step 5: Combinational Logic Block
always @(*) begin
    // Step 4: Determine the Priority and Set Outputs
    if (in[3]) begin
        out = 2'b11;   // Highest priority is in[3]
        valid = 1;     // Set valid if any input is active
    end else if (in[2]) begin
        out = 2'b10;   // Next highest priority is in[2]
        valid = 1;
    end else if (in[1]) begin
        out = 2'b01;   // Next highest priority is in[1]
        valid = 1;
    end else if (in[0]) begin
        out = 2'b00;   // Lowest priority is in[0]
        valid = 1;
    end else begin
        out = 2'b00;   // Default value when no input is active
        valid = 0;     // No active input, valid is 0
    end
end

endmodule