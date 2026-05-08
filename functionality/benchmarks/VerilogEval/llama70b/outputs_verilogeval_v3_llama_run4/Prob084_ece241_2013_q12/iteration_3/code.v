// Step 1: Define the module interface
module TopModule(
    input clk,
    input enable,
    input S,
    input A,
    input B,
    input C,
    // Fix 1: Change output Z from wire to reg
    output reg Z
);

// Step 2: Implement the 8-bit shift register
reg [7:0] Q;
// Fix 2: Add a counter to keep track of the number of bits that have been shifted into the shift register
reg [2:0] count;
always @(posedge clk) begin
    // Fix 3: Check if the input S is not 1'bx before shifting it into the shift register
    if (enable && S !== 1'bx) begin
        Q <= {S, Q[7:1]};
        // Fix 4: Increment the counter when a bit is shifted into the shift register
        count <= count + 1'b1;
    end else if (!enable) begin
        // Fix 5: Reset the counter and shift register when enable is low
        count <= 3'd0;
        Q <= 8'd0;
    end
end

// Step 3: Implement the multiplexer logic
wire [7:0] Q_out;
// Fix 6: Define Q_out as an array of wires and assign the values of Q to Q_out
assign Q_out[0] = Q[0];
assign Q_out[1] = Q[1];
assign Q_out[2] = Q[2];
assign Q_out[3] = Q[3];
assign Q_out[4] = Q[4];
assign Q_out[5] = Q[5];
assign Q_out[6] = Q[6];
assign Q_out[7] = Q[7];

// Step 4: Define the multiplexer logic
always @(*) begin
    // Fix 7: Check if the shift register is fully loaded with data before selecting a bit using the multiplexer
    if (count < 8) begin
        Z = 1'bx; // If the shift register is not fully loaded, set Z to 1'bx
    end else begin
        // Fix 8: Use non-blocking assignment to assign the value of Q_out to Z
        case ({A, B, C})
            3'b000: Z = Q_out[0]; // Select Q[0] when ABC is 000
            3'b001: Z = Q_out[1]; // Select Q[1] when ABC is 001
            3'b010: Z = Q_out[2]; // Select Q[2] when ABC is 010
            3'b011: Z = Q_out[3]; // Select Q[3] when ABC is 011
            3'b100: Z = Q_out[4]; // Select Q[4] when ABC is 100
            3'b101: Z = Q_out[5]; // Select Q[5] when ABC is 101
            3'b110: Z = Q_out[6]; // Select Q[6] when ABC is 110
            3'b111: Z = Q_out[7]; // Select Q[7] when ABC is 111
            default: Z = 1'bx; // Handle unexpected values of ABC
        endcase
    end
end

endmodule