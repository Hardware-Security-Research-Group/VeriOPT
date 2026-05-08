module TopModule (
    input clk,      // Clock input
    input enable,   // Enable input to control shifting
    input S,        // Input to be shifted into the shift register
    input A,        // Input A for multiplexer selection
    input B,        // Input B for multiplexer selection
    input C,        // Input C for multiplexer selection
    output reg Z    // Output based on the selected shift register value
);

    // Step 1: Declare the 8-bit shift register
    reg [7:0] Q; // 8-bit shift register

    // Step 2: Implement the shift register logic with debugging
    always @(posedge clk) begin
        if (enable) begin
            // Shift the shift register to the right
            Q <= {S, Q[7:1]};
            // Debugging: Display the state of the shift register
            $display("Shift Register State: %b", Q);
        end
    end

    // Fix: Initialize the shift register to a known state
    initial begin
        Q = 8'b0; // Set all bits to 0 at the start
    end

    // Step 3: Multiplexer logic to select output based on ABC with debugging
    always @(*) begin
        case ({A, B, C})
            3'b000: Z = Q[0]; // When ABC is 000, select Q[0]
            3'b001: Z = Q[1]; // When ABC is 001, select Q[1]
            3'b010: Z = Q[2]; // When ABC is 010, select Q[2]
            3'b011: Z = Q[3]; // When ABC is 011, select Q[3]
            3'b100: Z = Q[4]; // When ABC is 100, select Q[4]
            3'b101: Z = Q[5]; // When ABC is 101, select Q[5]
            3'b110: Z = Q[6]; // When ABC is 110, select Q[6]
            3'b111: Z = Q[7]; // When ABC is 111, select Q[7]
            default: Z = 1'b0; // Default case
        endcase
        // Debugging: Display the selected output
        $display("Multiplexer Output: %b", Z);
    end

endmodule