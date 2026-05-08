module TopModule (
    input clk,                // Clock signal
    input load,               // Load signal
    input [9:0] data,         // 10-bit data input
    output reg tc             // Terminal count output
);

    // Step 2: Register Declarations
    reg [9:0] counter;        // 10-bit register to store the countdown value
    reg [9:0] counter_next;   // 10-bit register for next state logic

    // Step 3: Combinational Logic for Next State
    always @(*) begin
        if (load) begin
            // Load new value into counter
            counter_next = data;
        end else if (counter != 0) begin
            // Decrement counter if it is not zero
            counter_next = counter - 1;
        end else begin
            // Maintain counter value at zero
            counter_next = counter;
        end
    end

    // Step 4: Output Logic
    always @(*) begin
        // Set tc_next to 1 if counter_next is zero, otherwise 0
        tc = (counter_next == 0);
    end

    // Step 5: Sequential Logic (D Flip-Flop)
    always @(posedge clk) begin
        // Update counter and tc on the positive edge of clk
        counter <= counter_next;
    end

endmodule