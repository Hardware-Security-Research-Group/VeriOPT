module TopModule (
    input clk,
    input areset,
    input load,
    input ena,
    input [3:0] data,
    output reg [3:0] q
);

// Implementation Step 1: Asynchronous Reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Sub-step for Asynchronous Reset: Reset q to 4'b0000
        q <= 4'b0000;
    end else begin
        // Implementation Step 2: Load and Shift Logic
        if (load) begin
            // Sub-step for Load Logic: Load data into q
            q <= data;
        end else if (ena) begin
            // Sub-step for Shift Logic: Right shift q
            q <= {1'b0, q[3:1]};
        end
    end
end

// Output Assignment: The q register is continuously assigned to the output port q

endmodule