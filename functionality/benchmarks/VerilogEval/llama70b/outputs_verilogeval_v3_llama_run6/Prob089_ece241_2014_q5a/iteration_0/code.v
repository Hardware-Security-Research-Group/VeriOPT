module TopModule(
    input clk,
    input areset,
    input x,
    output reg z
);

// Step 1: Define the states of the Moore state machine
reg [1:0] state; // 2 states: S0 (00) and S1 (01)
parameter S0 = 2'b00;
parameter S1 = 2'b01;

// Step 2: Determine the state transitions
always @(posedge clk or negedge areset) begin
    // Step 3: Reset condition
    if (~areset) begin
        state <= S0; // Reset to S0
        z <= 1'b0; // Reset output to 0
    end else begin
        case (state)
            S0: begin
                // Transition from S0 to S1 when first input bit is received
                if (x) begin
                    state <= S1;
                end else begin
                    state <= S0;
                end
            end
            S1: begin
                // Stay in S1 when subsequent input bits are received
                if (~x) begin
                    state <= S1;
                end else if (~areset) begin
                    // Transition from S1 to S0 when reset is asserted
                    state <= S0;
                end else begin
                    state <= S1;
                end
            end
        endcase
    end
end

// Step 4: Implement the 2's complement logic
reg [7:0] accumulated_bits; // Register to store accumulated input bits
reg [7:0] twos_complement; // Register to store 2's complement
always @(posedge clk) begin
    // Step 5: Update accumulated bits based on input bits
    if (state == S1) begin
        accumulated_bits <= {accumulated_bits[6:0], x}; // Shift left and add new bit
        // Step 6: Calculate 2's complement
        twos_complement <= ~accumulated_bits + 1'b1;
    end
end

// Step 7: Handle the reset condition for accumulated bits and twos_complement
always @(posedge clk or negedge areset) begin
    if (~areset) begin
        accumulated_bits <= 8'b0; // Reset accumulated bits to 0
        twos_complement <= 8'b0; // Reset twos_complement to 0
    end
end

// Step 8: Implement the Moore state machine output
always @(posedge clk) begin
    // Step 9: Output 2's complement of accumulated bits
    if (state == S1) begin
        z <= twos_complement[0]; // Output least significant bit of 2's complement
    end else begin
        z <= 1'b0; // Output 0 in S0
    end
end

// Additional implementation to ensure output z is always driven
always @(*) begin
    if (state == S0 || state == S1) begin
        // Do nothing, z is already assigned in the always @(posedge clk) block
    end else begin
        z <= 1'b0; // Default value for z
    end
end

endmodule