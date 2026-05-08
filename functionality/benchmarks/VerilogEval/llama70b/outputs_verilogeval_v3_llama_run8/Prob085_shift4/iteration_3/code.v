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
// Fix: Use a separate always block to handle the asynchronous reset
always @(negedge areset) begin
    // Asynchronous reset: reset q_reg to 0 immediately when areset is low
    q_reg <= 4'd0;
end

// Step 4: Implement the clocked logic
always @(posedge clk) begin
    // Fix: Check the reset signal and hold the internal registers' current values when the reset signal is low
    if (!areset) begin
        // Hold the current values of the internal registers when the reset signal is low
        q_reg <= q_reg;
    end else begin
        // Fix: Handle the clocked logic separately from the asynchronous reset
        // Load has higher priority than ena
        if (load) begin
            // Load the shift register with the input data
            q_reg <= data;
        end else if (ena) begin
            // Shift the contents of the shift register to the right
            q_reg <= {1'b0, q_reg[3:1]};
        end else begin
            // Do nothing if neither load nor ena is high
            q_reg <= q_reg;
        end
    end
end

// Step 5: Assign the output
assign q = q_reg;

endmodule