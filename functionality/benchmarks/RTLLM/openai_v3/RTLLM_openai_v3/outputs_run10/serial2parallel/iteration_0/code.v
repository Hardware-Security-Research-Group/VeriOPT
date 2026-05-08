module serial2parallel (
    input clk,            // Clock signal
    input rst_n,          // Reset signal (active low)
    input din_serial,     // Serial input data
    input din_valid,      // Validity signal for input data
    output reg [7:0] dout_parallel, // Parallel output data (8 bits wide)
    output reg dout_valid // Validity signal for the output data
);

// Step 2: Register Declarations
reg [3:0] cnt;               // 4-bit counter to track number of received bits
reg [7:0] shift_reg;         // 8-bit shift register to store serial data

// Step 3: Counter Logic and Shift Register Logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 3a: Reset Logic
        cnt <= 4'b0;
        shift_reg <= 8'b0;
        dout_parallel <= 8'b0;
        dout_valid <= 1'b0;
    end
    else begin
        if (din_valid) begin
            // Step 3b: Counting Logic
            cnt <= cnt + 1'b1;
            
            // Step 4a: Shift Register Logic
            shift_reg <= {shift_reg[6:0], din_serial};

            if (cnt == 4'd7) begin
                // Step 3c: When count reaches 8, output data
                dout_parallel <= {shift_reg[6:0], din_serial};
                dout_valid <= 1'b1;
                cnt <= 4'b0; // Reset the counter
            end
            else begin
                // Step 5a: If count is not 8, ensure dout_valid is 0
                dout_valid <= 1'b0;
            end
        end
    end
end

endmodule