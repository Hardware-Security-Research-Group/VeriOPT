module TopModule(
    input clk,
    input areset,
    input load,
    input ena,
    input [3:0] data,
    output [3:0] q
);

// Step 2: Define the internal signals and registers
reg [3:0] q_reg; // 4-bit register to store the contents of the shift register

// Step 3: Implement the asynchronous reset logic
always @(posedge areset or posedge clk) begin
    // Step 3: Reset the q_reg register to zero when areset is asserted
    if (!areset) begin
        q_reg <= 4'd0;
    end else begin
        // Step 4: Load the q_reg register with the data input when load is asserted and ena is not asserted
        // Step 5: Implement the shift logic
        // Step 6: Implement the priority logic for load and ena
        if (load && !ena) begin
            // Load the q_reg register with the data input
            q_reg <= data;
        end else if (ena && !load) begin
            // Shift the q_reg register right by one bit
            q_reg <= {1'b0, q_reg[3:1]};
        end else begin
            // Do nothing if neither load nor ena is asserted
            q_reg <= q_reg;
        end
    end
end

// Step 7: Assign the output
assign q = q_reg;

endmodule