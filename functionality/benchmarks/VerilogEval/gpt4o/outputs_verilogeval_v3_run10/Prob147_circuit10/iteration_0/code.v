module TopModule (
    input clk,
    input a,
    input b,
    output reg q,
    output reg state
);

// Step 2: Declare Internal Registers
// Internal register `state` to hold the flip-flop state
// Internal register `q` to hold the output

always @(posedge clk) begin
    // Step 3: Implement State Logic
    // Toggle the state based on input combinations
    if (b) begin
        // If `b` is high, toggle the state
        state <= ~state;
    end else if (a & b) begin
        // If both `a` and `b` are high, toggle the state
        state <= ~state;
    end else begin
        // Otherwise, maintain the current state
        state <= state;
    end
end

always @(*) begin
    // Step 4: Implement Output Logic
    // Set `q` based on `state`, `a`, and `b`
    if ((b & ~state) || (a & b & state)) begin
        // `q` is high when `b` is 1 and `state` is 0, or both `a` and `b` are 1 and `state` is 1
        q = 1;
    end else begin
        // Otherwise, `q` is low
        q = 0;
    end
end

endmodule