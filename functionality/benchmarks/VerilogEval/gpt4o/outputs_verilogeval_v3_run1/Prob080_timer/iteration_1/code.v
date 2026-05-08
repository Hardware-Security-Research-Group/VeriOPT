module TopModule (
    input clk,                // Clock signal
    input load,               // Load signal
    input [9:0] data,         // 10-bit data input
    output reg tc             // Terminal count output
);

    // Register Declarations
    reg [9:0] counter;        // 10-bit register to store the countdown value
    reg [9:0] counter_next;   // 10-bit register for next state logic

    // Combinational Logic for Next State
    always @(*) begin
        if (load) begin
            // Fix: Load new value into counter
            counter_next = data;
        end else if (counter != 0) begin
            // Fix: Decrement counter if it is not zero
            counter_next = counter - 1;
        end else begin
            // Fix: Maintain counter value at zero
            counter_next = 0;
        end
    end

    // Output Logic
    always @(*) begin
        // Fix: Set tc to 1 if counter is zero, otherwise 0
        tc = (counter == 0);
    end

    // Sequential Logic (D Flip-Flop)
    always @(posedge clk) begin
        // Fix: Update counter on the positive edge of clk
        counter <= counter_next;
    end

endmodule