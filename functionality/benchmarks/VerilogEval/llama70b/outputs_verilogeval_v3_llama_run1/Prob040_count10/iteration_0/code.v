module TopModule(
    input clk,
    input reset,
    output reg [3:0] q
);

// Step 2: Define the Internal Registers and Wires
reg [3:0] count; // internal register to store the current count value
reg [3:0] count_next; // wire to store the next count value

// Step 3: Implement the Counter Logic
always @(*) begin
    // Implement the counter logic using a conditional statement to handle the counting from 0 to 9
    if (count == 4'd9) begin
        count_next = 4'd0; // reset the counter to 0 when it reaches 9
    end else begin
        count_next = count + 1; // increment the counter
    end
end

// Step 4: Implement the Reset Logic
always @(*) begin
    // Implement the reset logic to reset the counter to 0 when the reset signal is active high
    if (reset) begin
        q = 4'd0; // reset the output signal q to 0
    end else begin
        // do nothing
    end
end

// Step 5: Implement the Sequential Logic
always @(posedge clk) begin
    // Implement the sequential logic to update the count register on the positive edge of the clock signal
    if (reset) begin
        count <= 4'd0; // reset the counter to 0 when the reset signal is active high
    end else begin
        count <= count_next; // update the count register with the next count value
    end
end

// Step 6: Assign the Output Signal
always @(*) begin
    // Assign the output signal q to the count register
    q = count;
end

endmodule