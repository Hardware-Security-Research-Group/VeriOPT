module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 1: Declare the module and its ports
// (Already done in the module declaration)

// Step 2: Define the counter logic
reg [3:0] count; // Initialize a 4-bit register to store the count value
always @(posedge clk) begin
    // Step 3: Implement the reset logic
    if (reset) begin
        // On the active high reset signal, reset the count value to 1
        count <= 4'd1; 
    end else begin
        // Step 4: Handle the counting sequence
        if (count == 4'd10) begin
            // If the count value reaches 10, reset it to 1 on the next clock cycle
            count <= 4'd1; 
        end else begin
            // Increment the count value by 1 if it is less than 10
            count <= count + 4'd1; 
        end
    end
end

// Step 5: Assign the output
always @(*) begin
    // Assign the count value to the output port q
    q <= count;
end

endmodule