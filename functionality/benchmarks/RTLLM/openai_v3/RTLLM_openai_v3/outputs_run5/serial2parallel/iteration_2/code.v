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
    reg valid_flag; // New register to hold the valid state

    // Always block for synchronous logic to handle reset and serial input processing
    always @(posedge clk or negedge rst_n) begin
        // Reset logic to initialize registers when reset is active
        if (!rst_n) begin
            cnt <= 4'd0; // Reset counter to 0
            dout_parallel <= 8'd0; // Clear parallel output register
            dout_valid <= 1'b0; // Set output validity to false
            valid_flag <= 1'b0; // Initialize valid flag
        end else begin
            if (din_valid) begin
                // Data storage logic
                // Shift the incoming din_serial into dout_parallel
                dout_parallel <= {dout_parallel[6:0], din_serial};

                // Counter logic
                cnt <= cnt + 1;

                // Validity logic
                if (cnt == 4'd7) begin
                    valid_flag <= 1'b1; // Set valid flag after 8 bits
                    cnt <= 4'd0; // Reset counter for next batch
                end else begin
                    valid_flag <= 1'b0; // Reset valid flag otherwise
                end
            end 

            // Ensure dout_valid is asserted correctly
            if (valid_flag) begin
                dout_valid <= 1'b1; // Set dout_valid based on valid flag
            end else begin
                dout_valid <= 1'b0; // Reset dout_valid otherwise
            end
        end
    end
endmodule