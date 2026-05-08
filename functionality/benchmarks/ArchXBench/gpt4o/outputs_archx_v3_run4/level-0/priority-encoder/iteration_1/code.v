module priority_encoder_4to2 (
    input  [3:0] in,   // Step 1: Declare module with input and output ports
    output reg [1:0] out,  // 2-bit output indicating the highest-priority active input
    output reg valid  // Output indicating if any input is active
);

    // Step 2: Combinational Logic for Priority Encoding
    always @(*) begin
        // Fix: Handle unknown inputs by setting out to an unknown state
        if (^in === 1'bx) begin
            out = 2'bxx; // Set out to unknown when any input is unknown
        end else if (in[3]) begin
            out = 2'b11;  // Highest priority if in[3] is active
        end else if (in[2]) begin
            out = 2'b10;  // Next priority if in[2] is active
        end else if (in[1]) begin
            out = 2'b01;  // Next priority if in[1] is active
        end else if (in[0]) begin
            out = 2'b00;  // Lowest priority if in[0] is active
        end else begin
            out = 2'b00;  // Default case for all-zero input
        end
    end

    // Step 3: Valid Signal Logic
    always @(*) begin
        valid = |in;  // Check if any input is active; if yes, valid is set to 1
    end

endmodule