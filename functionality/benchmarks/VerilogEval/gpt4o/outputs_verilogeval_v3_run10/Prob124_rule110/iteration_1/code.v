module TopModule (
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

// Internal registers to hold current and next state
reg [511:0] q_reg, q_next;

// Step 3: Implement the Loading Mechanism and State Update
always @(posedge clk) begin
    if (load) begin
        // Load the initial state from data when load is high
        q_reg <= data;
    end else begin
        // Update q_reg with the next state
        q_reg <= q_next;
    end
end

// Step 4: Calculate Next State Based on Rule 110
always @* begin
    integer i;
    for (i = 0; i < 512; i = i + 1) begin
        // Calculate next state for each cell based on Rule 110
        // Fix: Ensure correct handling of boundary conditions
        case ({(i == 0) ? 1'b0 : q_reg[i-1], q_reg[i], (i == 511) ? 1'b0 : q_reg[i+1]})
            3'b111: q_next[i] = 1'b0;
            3'b110: q_next[i] = 1'b1;
            3'b101: q_next[i] = 1'b1;
            3'b100: q_next[i] = 1'b0;
            3'b011: q_next[i] = 1'b1;
            3'b010: q_next[i] = 1'b1;
            3'b001: q_next[i] = 1'b1;
            3'b000: q_next[i] = 1'b0;
            default: q_next[i] = 1'b0; // Default case should be consistent with rule
        endcase
    end
end

// Step 6: Assign Output
// Assign the current state register to the output
assign q = q_reg;

endmodule