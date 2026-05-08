// Step 1: Define the module interface
module TopModule(
    input clk, 
    input enable, 
    input S, 
    input A, 
    input B, 
    input C, 
    output reg Z
);

// Step 2: Implement the 8-bit shift register
reg [7:0] Q = 8'b0; // Initialize Q with 8'b0 to avoid undefined values
// Fix: Initialize Q explicitly to avoid undefined values

always @(posedge clk) begin
    // Step 2: Implement the shift register logic
    // Fix: Use if-else statement to handle enable and disable conditions
    if (enable) begin
        // Shift the bits from Q[7] to Q[0]
        Q <= {S, Q[7:1]};
    end else begin
        // Fix: Reset Q to 0 when enable is 0
        Q <= 8'b0;
    end
end

// Step 3: Implement the multiplexer logic
reg [2:0] addr; // Define the address for the multiplexer
always @(posedge clk) begin
    // Fix: Update addr based on A, B, and C
    addr <= {A, B, C}; 
end

// Step 4: Define the multiplexer output
always @(posedge clk) begin
    // Step 3: Implement the multiplexer logic
    // Fix: Use case statement for multiplexer logic
    case (addr)
        3'b000: Z <= Q[0]; // Select Q[0] when ABC is 000
        3'b001: Z <= Q[1]; // Select Q[1] when ABC is 001
        3'b010: Z <= Q[2]; // Select Q[2] when ABC is 010
        3'b011: Z <= Q[3]; // Select Q[3] when ABC is 011
        3'b100: Z <= Q[4]; // Select Q[4] when ABC is 100
        3'b101: Z <= Q[5]; // Select Q[5] when ABC is 101
        3'b110: Z <= Q[6]; // Select Q[6] when ABC is 110
        3'b111: Z <= Q[7]; // Select Q[7] when ABC is 111
        default: Z <= 1'bx; // Fix: Handle default case to avoid undefined values
    endcase
end

endmodule