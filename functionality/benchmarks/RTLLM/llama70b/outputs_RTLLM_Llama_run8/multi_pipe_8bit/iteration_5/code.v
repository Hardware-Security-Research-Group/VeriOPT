// Module declaration
module multi_pipe_8bit(
    input clk,
    input rst_n,
    input mul_en_in,
    input [7:0] mul_a,
    input [7:0] mul_b,
    output mul_en_out,
    output [15:0] mul_out
);

// Input control
reg mul_en_out_reg;
always @(posedge clk or negedge rst_n) begin
    // Step 2: Input control - sample input enable signal
    if (!rst_n) begin
        // Step 2: Input control - handle reset condition
        mul_en_out_reg <= 1'b0;
    end else begin
        mul_en_out_reg <= mul_en_in;
    end
end
assign mul_en_out = mul_en_out_reg; // Step 2: Derive output enable signal

// Input registers
reg [7:0] mul_a_reg;
reg [7:0] mul_b_reg;
always @(posedge clk or negedge rst_n) begin
    // Step 3: Input registers - sample input values
    if (!rst_n) begin
        // Step 3: Input registers - handle reset condition
        mul_a_reg <= 8'b0;
        mul_b_reg <= 8'b0;
    end else if (mul_en_in) begin
        // Step 3: Input registers - handle the case when mul_en_in is active
        mul_a_reg <= mul_a;
        mul_b_reg <= mul_b;
    end else begin
        // Step 3: Input registers - handle the case when mul_en_in is inactive
        mul_a_reg <= mul_a_reg;
        mul_b_reg <= mul_b_reg;
    end
end

// Partial product generation
reg [15:0] temp;
always @(posedge clk or negedge rst_n) begin
    // Step 4: Partial product generation - perform bitwise operations
    if (!rst_n) begin
        // Step 4: Partial product generation - handle reset condition
        temp <= 16'b0;
    end else if (mul_en_in) begin
        // Step 4: Partial product generation - calculate partial products
        // Fix: Correctly implement the partial product generation
        temp <= (mul_b_reg[0] ? mul_a_reg : 16'b0) +
                (mul_b_reg[1] ? {mul_a_reg, 1'b0} : 16'b0) +
                (mul_b_reg[2] ? {mul_a_reg, 2'b0} : 16'b0) +
                (mul_b_reg[3] ? {mul_a_reg, 3'b0} : 16'b0) +
                (mul_b_reg[4] ? {mul_a_reg, 4'b0} : 16'b0) +
                (mul_b_reg[5] ? {mul_a_reg, 5'b0} : 16'b0) +
                (mul_b_reg[6] ? {mul_a_reg, 6'b0} : 16'b0) +
                (mul_b_reg[7] ? {mul_a_reg, 7'b0} : 16'b0);
    end else begin
        // Step 4: Partial product generation - handle the case when mul_en_in is inactive
        temp <= temp;
    end
end

// Partial sum calculation
reg [15:0] sum;
always @(posedge clk or negedge rst_n) begin
    // Step 5: Partial sum calculation - perform addition operations
    if (!rst_n) begin
        // Step 5: Partial sum calculation - handle reset condition
        sum <= 16'b0;
    end else if (mul_en_in) begin
        // Step 5: Partial sum calculation - calculate partial sums
        sum <= temp;
    end else begin
        // Step 5: Partial sum calculation - handle the case when mul_en_in is inactive
        sum <= sum;
    end
end

// Final product calculation
reg [15:0] mul_out_reg;
always @(posedge clk or negedge rst_n) begin
    // Step 6: Final product calculation - sum up partial sums
    if (!rst_n) begin
        // Step 6: Final product calculation - handle reset condition
        mul_out_reg <= 16'b0;
    end else if (mul_en_out_reg) begin
        // Step 6: Final product calculation - check if mul_en_out_reg is active
        // Fix: Update mul_out_reg with the correct product
        mul_out_reg <= sum;
    end else begin
        // Step 6: Final product calculation - handle the case when mul_en_out_reg is inactive
        mul_out_reg <= mul_out_reg;
    end
end

// Output assignment
reg [15:0] mul_out_delay;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_out_delay <= 16'b0;
    end else begin
        mul_out_delay <= mul_out_reg;
    end
end; // Fix: Added semicolon to end the always block

reg [3:0] counter;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        counter <= 4'b0;
    end else if (mul_en_in) begin
        counter <= 4'b1;
    end else if (counter != 4'b0) begin
        counter <= counter + 1'b1;
    end else begin
        counter <= counter;
    end
end; // Fix: Added semicolon to end the always block

reg mul_out_valid;
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        mul_out_valid <= 1'b0;
    end else if (counter == 4'd4) begin // Fix: Changed 4'b4 to 4'd4
        mul_out_valid <= 1'b1;
    end else begin
        mul_out_valid <= mul_out_valid;
    end
end; // Fix: Added semicolon to end the always block

assign mul_out = mul_out_valid ? mul_out_delay : 16'b0; // Step 7: Output assignment

endmodule