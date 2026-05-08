module TopModule (
    input  clk,
    input  load,
    input  ena,
    input  [1:0] amount,
    input  [63:0] data,
    output [63:0] q
);

// Step 2: Define the internal registers and wires
reg [63:0] q_reg;

// Step 3: Implement the load functionality
// Step 6: Handle the clock and reset
always @(posedge clk) begin
    // Step 3: If load is high, assign the data input to q_reg
    if (load) begin
        // Step 3: Load the data into q_reg
        q_reg <= data;
    end
    // Step 4: Implement the shift functionality
    else if (ena) begin
        // Check if amount signal is valid
        if (amount == 2'b00 || amount == 2'b01 || amount == 2'b10 || amount == 2'b11) begin
            // Fix: Compare amount signal to 2-bit wide values
            // Step 4: For 2'b00 (shift left by 1 bit): assign q_reg shifted left by 1 bit to q_reg
            if (amount == 2'b00) begin
                // Step 4: Shift q_reg left by 1 bit
                q_reg <= {q_reg[62:0], 0};
            end
            // Step 4: For 2'b01 (shift left by 8 bits): assign q_reg shifted left by 8 bits to q_reg
            else if (amount == 2'b01) begin
                // Step 4: Shift q_reg left by 8 bits
                q_reg <= {q_reg[55:0], {8{q_reg[63]}}};
            end
            // Step 4: For 2'b10 (shift right by 1 bit): assign q_reg shifted right by 1 bit (arithmetic right shift) to q_reg
            else if (amount == 2'b10) begin
                // Step 4: Shift q_reg right by 1 bit (arithmetic right shift)
                q_reg <= {q_reg[63], q_reg[63:1]};
            end
            // Step 4: For 2'b11 (shift right by 8 bits): assign q_reg shifted right by 8 bits (arithmetic right shift) to q_reg
            else if (amount == 2'b11) begin
                // Step 4: Shift q_reg right by 8 bits (arithmetic right shift)
                q_reg <= {{8{q_reg[63]}}, q_reg[63:8]};
            end
        end
        // Handle invalid amount signal
        else begin
            // Do not change q_reg
            q_reg <= q_reg;
        end
    end
    // Handle ena signal being low
    else begin
        // Retain current value of q_reg
        q_reg <= q_reg;
    end
end

// Step 5: Assign the output q
assign q = q_reg;

// Additional fix: Add input validation for load, ena, amount, and data signals
always @(posedge clk) begin
    if (load === 1'bx || ena === 1'bx || amount === 2'bx || data === 64'bx) begin
        // Handle invalid input signals
        q_reg <= q_reg;
    end
end

// Additional fix: Add clock handling
always @(posedge clk) begin
    if (clk === 1'b0) begin
        // Handle clock being low
        q_reg <= q_reg;
    end
end

// Additional fix: Add reset condition handling
reg reset;
always @(posedge clk) begin
    if (reset) begin
        // Handle reset condition
        q_reg <= 64'd0;
    end
end

endmodule