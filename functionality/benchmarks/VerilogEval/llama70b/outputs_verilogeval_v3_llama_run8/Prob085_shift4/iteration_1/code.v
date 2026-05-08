module TopModule(
    input  clk,
    input  areset,
    input  load,
    input  ena,
    input  [3:0] data,
    output [3:0] q
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Define the internal registers and wires
reg [3:0] q_reg; // Internal register to hold the state of the shift register

// Step 3: Implement the asynchronous reset logic
// Fix: Use asynchronous reset instead of synchronous reset
always @(posedge clk or negedge areset) begin
    if (!areset) begin
        // Asynchronous reset: reset q_reg to 0 immediately when areset is low
        q_reg <= 4'd0;
    end else begin
        // Step 4: Implement the load logic
        // Load the shift register with the input data when load is high
        if (load) begin
            // Fix: Ensure load has higher priority than ena
            q_reg <= data;
        end else if (ena) begin
            // Step 5: Implement the shift logic
            // Shift the contents of the shift register to the right when ena is high
            q_reg <= {1'b0, q_reg[3:1]};
        end else begin
            // Do nothing if neither load nor ena is high
            q_reg <= q_reg;
        end
    end
end

// Step 6: Assign the output
assign q = q_reg;

endmodule