module TopModule(
    input clk,
    input reset,
    input [31:0] in,
    output reg [31:0] out
);

    // Declare registers for previous input state and capture transitions
    reg [31:0] prev_in;   // Register to store previous state of input 'in'
    reg [31:0] capture;   // Register to store captured transitions

    // Always block for sequential logic
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Ensure both capture and prev_in are reset correctly
            capture <= 32'b0;   // Reset capture register
            prev_in <= 32'b0;   // Reset prev_in register
        end else begin
            integer i;
            for (i = 0; i < 32; i = i + 1) begin
                // Fix: Correctly capture transitions from 1 to 0
                if (prev_in[i] == 1 && in[i] == 0) begin
                    capture[i] <= 1'b1;  // Set capture bit on 1 to 0 transition
                end
                // Ensure captured state remains until reset
            end
            prev_in <= in;  // Fix: Ensure prev_in is updated after checking for transitions
        end
    end

    // Assign the capture register to the out output
    assign out = capture;

endmodule