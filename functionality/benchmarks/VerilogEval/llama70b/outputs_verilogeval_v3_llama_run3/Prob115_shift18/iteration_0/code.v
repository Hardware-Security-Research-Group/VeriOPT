module TopModule(
    input  clk,
    input  load,
    input  ena,
    input  [1:0] amount,
    input  [63:0] data,
    output reg [63:0] q
);

// Step 2: Define the internal registers and wires
reg [63:0] q_reg; // internal register to store the current value of the shift register
reg [63:0] q_next; // wire to store the next value of the shift register

// Step 3: Implement the load logic
// Step 3.1: Check if load is high and assign data to q_reg if true
always @(posedge clk) begin
    if (load) begin // Step 3.1: load data into q_reg if load is high
        q_reg <= data;
    end else if (ena) begin // Step 4: Implement the shift logic
        // Step 4: Use a case statement to determine the shift direction and amount based on amount
        case (amount)
            2'b00: begin // Step 4.1: shift left by 1 bit
                q_reg <= {q_reg[62:0], 1'b0}; // shift left by 1 bit
            end
            2'b01: begin // Step 4.2: shift left by 8 bits
                q_reg <= {q_reg[55:0], 8'b0}; // shift left by 8 bits
            end
            2'b10: begin // Step 4.3: shift right by 1 bit
                // Step 6: Handle the arithmetic right shift
                if (q_reg[63]) begin // Step 6.1: check if the most significant bit is 1
                    q_reg <= {1'b1, q_reg[63:1]}; // fill the vacant bit with 1
                end else begin
                    q_reg <= {1'b0, q_reg[63:1]}; // fill the vacant bit with 0
                end
            end
            2'b11: begin // Step 4.4: shift right by 8 bits
                // Step 6: Handle the arithmetic right shift
                if (q_reg[63]) begin // Step 6.1: check if the most significant bit is 1
                    q_reg <= {8'b11111111, q_reg[63:8]}; // fill the vacant bits with 1
                end else begin
                    q_reg <= {8'b0, q_reg[63:8]}; // fill the vacant bits with 0
                end
            end
        endcase
    end
end

// Step 5: Assign the output
assign q = q_reg; // assign the value of q_reg to q

endmodule