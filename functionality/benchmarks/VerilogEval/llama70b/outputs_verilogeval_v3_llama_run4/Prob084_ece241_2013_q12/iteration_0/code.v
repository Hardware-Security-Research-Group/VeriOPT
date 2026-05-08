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
reg [7:0] Q;
always @(posedge clk) begin
    // Implement the shift register logic to shift the bits from Q[0] to Q[7] when enable is high
    if (enable) begin
        Q <= {S, Q[7:1]};
    end
end

// Step 3: Implement the multiplexer logic
wire [7:0] Q_out;
assign Q_out[0] = Q[0];
assign Q_out[1] = Q[1];
assign Q_out[2] = Q[2];
assign Q_out[3] = Q[3];
assign Q_out[4] = Q[4];
assign Q_out[5] = Q[5];
assign Q_out[6] = Q[6];
assign Q_out[7] = Q[7];

// Step 4: Define the multiplexer logic
wire [2:0] select;
assign select = {A, B, C};
always @(*) begin
    case (select)
        3'b000: Z = Q_out[0]; // Step 4: Select Q[0] when ABC is 000
        3'b001: Z = Q_out[1]; // Step 4: Select Q[1] when ABC is 001
        3'b010: Z = Q_out[2]; // Step 4: Select Q[2] when ABC is 010
        3'b011: Z = Q_out[3]; // Step 4: Select Q[3] when ABC is 011
        3'b100: Z = Q_out[4]; // Step 4: Select Q[4] when ABC is 100
        3'b101: Z = Q_out[5]; // Step 4: Select Q[5] when ABC is 101
        3'b110: Z = Q_out[6]; // Step 4: Select Q[6] when ABC is 110
        3'b111: Z = Q_out[7]; // Step 4: Select Q[7] when ABC is 111
    endcase
end

// Step 5: Combine the shift register and multiplexer logic
// The shift register and multiplexer logic are combined in the above code

endmodule