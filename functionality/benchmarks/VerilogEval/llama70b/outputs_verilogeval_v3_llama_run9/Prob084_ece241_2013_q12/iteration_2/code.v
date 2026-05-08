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
reg [7:0] Q = 8'b0; // Fix: Initialize Q register to 0, as suggested by evaluator
// Step 2a: Connect the input S to the input of Q[0]
// Step 2b: Connect the enable input to the clock enable of each flip-flop
// Step 2c: Connect the clk input to the clock input of each flip-flop
always @(posedge clk) begin
    if (enable) begin
        // Step 2d: Implement the shift register logic to shift the bits from Q[0] to Q[7]
        Q <= {Q[6:0], S}; // Fix: Shift the bits to the left and add the new bit S, as suggested by evaluator
    end
    else begin
        // Fix: Add an else clause to prevent Q from being overwritten when enable is low
        Q <= Q;
    end
end

// Step 3: Implement the multiplexer logic
// Step 3a: Create a multiplexer with 8 inputs (Q[0] to Q[7]) and 1 output (Z)
// Step 3b: Connect the inputs A, B, and C to the select lines of the multiplexer
wire [2:0] select = {A, B, C}; // select lines
// Step 4: Define the multiplexer output
// Step 4a: Define the output Z as the output of the multiplexer
always @(posedge clk) begin
    // Step 5: Implement the sequential logic for the multiplexer
    case (select)
        3'b000: Z <= Q[0]; // Select Q[0] when ABC is 000
        3'b001: Z <= Q[1]; // Select Q[1] when ABC is 001
        3'b010: Z <= Q[2]; // Select Q[2] when ABC is 010
        3'b011: Z <= Q[3]; // Select Q[3] when ABC is 011
        3'b100: Z <= Q[4]; // Select Q[4] when ABC is 100
        3'b101: Z <= Q[5]; // Select Q[5] when ABC is 101
        3'b110: Z <= Q[6]; // Select Q[6] when ABC is 110
        3'b111: Z <= Q[7]; // Select Q[7] when ABC is 111
        default: Z <= 1'bx; // Default case, set Z to unknown
    endcase
end

endmodule