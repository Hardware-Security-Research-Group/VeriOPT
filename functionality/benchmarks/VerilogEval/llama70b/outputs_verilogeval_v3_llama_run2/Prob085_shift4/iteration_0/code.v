module TopModule(
    input  clk,
    input  areset,
    input  load,
    input  ena,
    input  [3:0] data,
    output [3:0] q
);

// Step 1: Declare the module and its ports (already done)

// Step 2: Define the internal signals and registers
reg [3:0] q_reg; // register to store the contents of the shift register
reg [3:0] q_next; // signal to store the next value of the shift register

// Step 3: Implement the asynchronous reset logic
always @(posedge clk or negedge areset) begin
    // Step 3: Reset the q_reg to zero when areset is asserted (active low)
    if (~areset) begin
        q_reg <= 4'b0;
    end else begin
        // Step 4-7: Update q_reg based on load, ena, and shift logic
        q_reg <= q_next;
    end
end

// Step 4-6: Implement the load, shift, and priority logic
always @(*) begin
    // Step 4: Check if load is asserted and ena is not asserted
    if (load && !ena) begin
        // If load is asserted, assign the data input to q_next
        q_next = data;
    end else if (ena && !load) begin
        // Step 5: Shift the contents of q_reg one bit to the right
        q_next = {1'b0, q_reg[3:1]};
    end else if (load && ena) begin
        // Step 6: Give priority to the load input
        q_next = data;
    end else begin
        // If none of the above conditions are met, keep q_next the same as q_reg
        q_next = q_reg;
    end
end

// Step 7: Update the q output
assign q = q_reg;

endmodule