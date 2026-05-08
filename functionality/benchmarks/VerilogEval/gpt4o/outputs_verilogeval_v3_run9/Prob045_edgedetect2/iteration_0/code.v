module TopModule (
    input clk,           // Step 1: Input clock signal
    input [7:0] in,      // Step 1: 8-bit input vector
    output reg [7:0] anyedge // Step 1: 8-bit output vector
);

    reg [7:0] prev_in; // Step 2: Register to store previous state of 'in'

    always @(posedge clk) begin // Step 3: Always block triggered on positive edge of 'clk'
        // Step 4: Edge Detection Logic
        // Loop through each bit of the input vector 'in'
        integer i;
        for (i = 0; i < 8; i = i + 1) begin
            // Compare current bit with previous bit to detect transition
            if (in[i] != prev_in[i]) begin
                anyedge[i] <= 1'b1; // Set corresponding output bit to 1 if there is a transition
            end else begin
                anyedge[i] <= 1'b0; // Set corresponding output bit to 0 if no transition
            end
        end

        // Step 5: Update previous state
        prev_in <= in; // Update 'prev_in' with current state of 'in'
    end

endmodule