module serial2parallel (
    input clk,          // Clock signal
    input rst_n,        // Reset signal (active low)
    input din_serial,   // Serial input data
    input din_valid,    // Validity signal for input data
    output reg [7:0] dout_parallel, // Parallel output data (8 bits wide)
    output reg dout_valid  // Validity signal for the output data
);

    // Parameters and Registers
    reg [3:0] cnt;  // 4-bit counter to keep track of the number of serial input bits received

    // Sequential Logic for Counter and Data Loading
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset Logic
            cnt <= 4'b0;            // Reset the counter
            dout_parallel <= 8'b0;  // Reset the parallel output register
            dout_valid <= 1'b0;     // Reset the validity signal
        end else begin
            // Data Loading and Counting Logic
            if (din_valid) begin
                dout_parallel <= {din_serial, dout_parallel[7:1]}; // Shift in the serial input (MSB first)
                cnt <= cnt + 1'b1;  // Increment the counter
            end

            // Parallel Output and Validity Signal Logic
            if (cnt == 4'b1000 && din_valid) begin
                dout_valid <= 1'b1;  // Set dout_valid when 8 bits have been received
                cnt <= 4'b0;         // Reset the counter for the next sequence
            end else if (cnt != 4'b1000) begin
                dout_valid <= 1'b0;  // Ensure dout_valid is 0 if less than 8 bits are received
            end
        end
    end

    // Output Assignment
    // Outputs are directly driven by registers, no separate assignment needed
endmodule