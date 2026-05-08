module TopModule(
    input clk,
    input [7:0] in,
    output [7:0] pedge
);
// Step 1: Declare internal registers
reg [7:0] prev_in; // Internal register to store the previous value of in
reg [7:0] pedge_reg; // Internal register to store the output signal pedge

// Step 2: Initialize internal registers
initial begin
    prev_in = 8'b0; // Initialize prev_in to 0
    pedge_reg = 8'b0; // Initialize pedge_reg to 0
end

// Step 3: Detect positive edge transitions
always @(posedge clk) begin
    // Compare current value of in with previous value
    for (int i = 0; i < 8; i++) begin
        // Step 3a: Check for positive edge transition
        if (~prev_in[i] && in[i]) begin
            // Set corresponding bit in pedge_reg to 1
            pedge_reg[i] <= 1'b1;
        end else begin
            // Step 3b: Reset pedge_reg bit if no positive edge transition
            pedge_reg[i] <= 1'b0;
        end
    end
    // Step 4: Update previous input value
    prev_in <= in; // Update prev_in with the current value of in
end

// Step 5: Assign output signal
assign pedge = pedge_reg; // Assign pedge with the value of pedge_reg

// Step 6: Handle reset condition
always @(negedge clk) begin
    // Reset internal registers and output signal
    prev_in <= 8'b0; // Reset prev_in to 0
    pedge_reg <= 8'b0; // Reset pedge_reg to 0
end

endmodule