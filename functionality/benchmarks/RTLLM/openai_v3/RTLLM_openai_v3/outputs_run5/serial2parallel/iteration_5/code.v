module serial2parallel (
    input wire clk,
    input wire rst_n,
    input wire din_serial,
    input wire din_valid,
    output reg [7:0] dout_parallel,
    output reg dout_valid
);

    // Declare a 4-bit counter to track the number of serial inputs received
    reg [3:0] cnt;
    reg [3:0] cnt_next; // Next state counter

    // Always block for synchronous logic to handle reset and serial input processing
    always @(posedge clk or negedge rst_n) begin
        // Reset logic to initialize registers when reset is active
        if (!rst_n) begin
            cnt <= 4'd0; // Reset counter to 0
            dout_parallel <= 8'd0; // Clear parallel output register
            dout_valid <= 1'b0; // Set output validity to false
        end else if (din_valid) begin
            // Data storage logic
            // Shift the incoming din_serial into dout_parallel
            dout_parallel <= {dout_parallel[6:0], din_serial};
            cnt <= cnt_next; // Update counter with next state value
        end

        // State Machine: Validity Logic
        if (cnt == 4'd7 && din_valid) begin
            dout_valid <= 1'b1; // Set dout_valid after 8 bits
            cnt_next <= 4'd0; // Reset counter for next batch
        end else begin
            dout_valid <= 1'b0; // Reset dout_valid otherwise
            cnt_next <= cnt + 1; // Increment counter for next state
        end
    end
endmodule