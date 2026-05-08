module up_counter8(
    input clk,          // Step 1: Module declaration with input ports
    input rst,          // Step 1: Module declaration with input ports
    output reg [7:0] count // Step 1: Module declaration with output ports
);

// Step 2: Register declaration
reg [7:0] count_reg;

// Step 3: Synchronous logic triggered by clock edge
always @(posedge clk) begin
    // Step 4: Reset logic
    if (rst) begin
        count_reg <= 8'b0; // Reset count to 0
    end
    else begin
        // Step 5: Increment logic
        count_reg <= count_reg + 1'b1; // Increment count
    end
end

// Step 6: Output assignment
assign count = count_reg;

endmodule