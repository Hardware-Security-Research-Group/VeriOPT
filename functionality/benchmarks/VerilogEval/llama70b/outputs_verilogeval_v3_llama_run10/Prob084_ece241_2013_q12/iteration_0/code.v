// Step 1: Define the module interface
module TopModule(
    input clk, 
    input enable, 
    input S, 
    input A, 
    input B, 
    input C, 
    output Z
);

// Step 2: Implement the 8-bit shift register
reg [7:0] Q; // Define the 8-bit shift register
always @(posedge clk) begin
    // Step 2: Implement the shift register logic
    if (enable) begin
        // Shift the bits from Q[7] to Q[0]
        Q <= {S, Q[7:1]};
    end
end

// Step 3: Implement the multiplexer logic
wire [7:0] mux_inputs; // Define the multiplexer inputs
assign mux_inputs = Q; // Connect the shift register outputs to the multiplexer inputs

// Step 4: Define the multiplexer output
reg output; // Define the multiplexer output
always @(*) begin
    // Step 3: Implement the multiplexer logic
    case ({A, B, C})
        3'b000: output = Q[0]; // Select Q[0] when ABC is 000
        3'b001: output = Q[1]; // Select Q[1] when ABC is 001
        3'b010: output = Q[2]; // Select Q[2] when ABC is 010
        3'b011: output = Q[3]; // Select Q[3] when ABC is 011
        3'b100: output = Q[4]; // Select Q[4] when ABC is 100
        3'b101: output = Q[5]; // Select Q[5] when ABC is 101
        3'b110: output = Q[6]; // Select Q[6] when ABC is 110
        3'b111: output = Q[7]; // Select Q[7] when ABC is 111
    endcase
end

// Step 5: Define the output
assign Z = output; // Assign the multiplexer output to the module output

// No need for steps 6, 7, and 8 as they are already covered in the above code

endmodule