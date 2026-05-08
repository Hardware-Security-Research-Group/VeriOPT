module TopModule (
    input clk,      // Clock signal
    input ar,       // Asynchronous reset signal (active high)
    input d,        // Data input
    output reg q    // Output signal
);

    // Step 3: Implement the Always Block
    // This always block triggers on the positive edge of clk or the positive edge of ar
    always @(posedge clk or posedge ar) begin
        // Step 4: Handle Asynchronous Reset
        if (ar) begin
            q <= 0;  // Reset the output q to 0 when ar is high
        end else begin
            // Step 5: Handle Clock Edge
            q <= d;  // On the positive edge of clk, assign the input d to q
        end
    end

endmodule