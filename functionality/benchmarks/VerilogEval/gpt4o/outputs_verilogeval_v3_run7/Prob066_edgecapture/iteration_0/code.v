module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output [31:0] out
);

    // Step 2: Declare necessary 32-bit registers
    reg [31:0] prev_in;   // Register to store previous state of input 'in'
    reg [31:0] capture;   // Register to store captured transitions

    // Step 3: Implement an always block for sequential logic
    always @(posedge clk) begin
        // Step 3a: Handle the synchronous reset
        if (reset) begin
            capture <= 32'b0;   // Reset capture register
            prev_in <= 32'b0;   // Reset prev_in register
        end else begin
            // Step 3b and 3c: Iterate over each bit to detect 1 to 0 transitions
            integer i;
            for (i = 0; i < 32; i = i + 1) begin
                if (prev_in[i] == 1 && in[i] == 0) begin
                    capture[i] <= 1'b1;  // Step 3c: Capture transition by setting bit in capture
                end
            end
            // Step 3d: Update prev_in with the current state of 'in'
            prev_in <= in;
        end
    end

    // Step 4: Assign the capture register to the out output
    assign out = capture;

endmodule