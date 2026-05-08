module serial2parallel (
    input clk,            // Clock signal
    input rst_n,          // Active low reset signal
    input din_serial,     // Serial input data
    input din_valid,      // Validity signal for input data
    output reg [7:0] dout_parallel, // Parallel output data (8 bits wide)
    output reg dout_valid           // Validity signal for the output data
);

// Internal Registers
reg [3:0] cnt;                   // 4-bit counter to count serial inputs
reg [7:0] shift_reg;             // 8-bit shift register to store serial inputs

// Always block for serial to parallel conversion
always @(posedge clk or negedge rst_n) begin
    // Reset logic - reset counter, shift register, and outputs
    if (!rst_n) begin
        cnt <= 4'b0;
        shift_reg <= 8'b0;
        dout_parallel <= 8'b0;
        dout_valid <= 1'b0;
    end
    // Process input data when din_valid is high
    else if (din_valid) begin
        shift_reg <= {shift_reg[6:0], din_serial};  // Shift left and add new serial bit
        cnt <= cnt + 1'b1;                          // Increment counter

        if (cnt == 4'd7) begin
            dout_parallel <= {shift_reg[6:0], din_serial}; // Fix: Include current serial bit in parallel data
            dout_valid <= 1'b1;          // Set output valid signal
            cnt <= 4'b0;                 // Fix: Reset counter after capturing 8 bits
        end
        else begin
            dout_valid <= 1'b0;          // Ensure dout_valid is reset until 8 bits are captured
        end
    end
    else begin
        dout_valid <= 1'b0;              // Ensure dout_valid is reset when din_valid is low
    end

    // Enhanced Debugging statements for visibility
    $display("Time: %0t | cnt: %d | shift_reg: %b | dout_parallel: %b | dout_valid: %b", $time, cnt, shift_reg, dout_parallel, dout_valid);
end

endmodule