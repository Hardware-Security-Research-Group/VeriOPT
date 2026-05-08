module TopModule (
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

// Internal registers to hold current and next state
reg [511:0] q_reg, q_next;

// Always block to implement loading mechanism and state update
always @(posedge clk) begin
    if (load) begin
        // Load the initial state from data when load is high
        q_reg <= data;
    end else begin
        // Update q_reg with the next state
        q_reg <= q_next;
    end
end

// Always block to calculate the next state based on Rule 110
always @* begin
    integer i;

    // Handle the first cell (i=0)
    // Fix: Correct logic for the first cell boundary condition
    q_next[0] = (q_reg[0] == 0 && q_reg[1] == 1) ? 1'b1 : 1'b0;

    // Handle cells from index 1 to 510
    for (i = 1; i < 511; i = i + 1) begin
        // Calculate next state for each cell based on Rule 110
        case ({q_reg[i-1], q_reg[i], q_reg[i+1]})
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

    // Handle the last cell (i=511)
    // Fix: Correct logic for the last cell boundary condition
    q_next[511] = (q_reg[510] == 1 && q_reg[511] == 0) ? 1'b1 : 1'b0;
end

// Continuous assignment to output
assign q = q_reg;

endmodule