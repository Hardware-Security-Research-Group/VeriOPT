module serial2parallel (
    input wire clk,
    input wire rst_n,
    input wire din_serial,
    input wire din_valid,
    output reg [7:0] dout_parallel,
    output reg dout_valid
);

    // Step 1: Declare a 4-bit counter to track the number of serial inputs received
    reg [3:0] cnt;

    // Step 2: Always block for synchronous logic to handle reset and serial input processing
    always @(posedge clk or negedge rst_n) begin
        // Step 5: Reset logic to initialize registers when reset is active
        if (!rst_n) begin
            cnt <= 4'd0; // Reset counter to 0
            dout_parallel <= 8'd0; // Clear parallel output register
            dout_valid <= 1'b0; // Set output validity to false
        end else if (din_valid) begin
            // Step 3: Data storage logic
            // Shift the incoming din_serial into dout_parallel
            dout_parallel <= {dout_parallel[6:0], din_serial};

            // Step 2: Counter logic
            cnt <= cnt + 1;

            // Step 4: Validity logic
            // Check if 8 bits have been received to set dout_valid
            if (cnt == 4'd7) begin
                dout_valid <= 1'b1; // Set dout_valid to true after 8 bits
            end else begin
                dout_valid <= 1'b0; // Reset dout_valid otherwise
            end
        end
    end
endmodule