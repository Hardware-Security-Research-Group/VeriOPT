module TopModule(
    input clk,
    input [7:0] in,
    output reg [7:0] anyedge // Changed from wire to reg to allow assignment
);

// Step 1: Define the Module Interface
// Input port: clk (clock signal)
// Input port: in (8-bit input vector)
// Output port: anyedge (8-bit output vector)

// Step 2: Declare Registers for Input Storage
reg [7:0] in_prev; // register to store the previous input value

// Step 3 and 4: Implement the Edge Detection Logic and Update the Previous Input Value
always @(posedge clk) begin
    // Store the current input value
    reg [7:0] in_curr;
    in_curr = in;

    // For each bit, compare the current value with the previous value to detect any edge
    for (int i = 0; i < 8; i++) begin
        // If an edge is detected, set the corresponding output bit to 1
        if (in_curr[i] != in_prev[i]) begin
            anyedge[i] <= 1'b1; // Now we can assign a value to anyedge[i] since anyedge is a reg
        end else begin
            anyedge[i] <= 1'b0; // Now we can assign a value to anyedge[i] since anyedge is a reg
        end
    end

    // Update the previous input value register with the current input value
    in_prev <= in_curr;
end

// Step 5: Initialize the Previous Input Value
initial begin
    in_prev = 8'b0; // Initialize in_prev to 0
end

endmodule