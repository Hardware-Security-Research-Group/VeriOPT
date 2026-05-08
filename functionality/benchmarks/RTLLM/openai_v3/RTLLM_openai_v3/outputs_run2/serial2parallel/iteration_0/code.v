`timescale 1ns/1ns

module serial2parallel(
    input clk,             // Clock signal
    input rst_n,           // Reset signal (active low)
    input din_serial,      // Serial input data
    input din_valid,       // Validity signal for input data
    output reg [7:0] dout_parallel, // Parallel output data (8 bits wide)
    output reg dout_valid  // Validity signal for the output data
);

    // Step 2: Declare a 4-bit counter to track the number of serial input data bits received
    reg [3:0] cnt;
    
    // Step 3: Declare an 8-bit shift register to store the serial data bits
    reg [7:0] shift_reg;

    // Synchronous logic for counter and shift register
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition for counter and shift register
            cnt <= 4'd0; 
            shift_reg <= 8'd0; 
            dout_valid <= 1'b0;
        end else begin
            if (din_valid) begin
                // Increment the counter when din_valid is high
                cnt <= cnt + 4'd1;
                // Shift in the serial data into the shift register
                shift_reg <= {shift_reg[6:0], din_serial};
                
                if (cnt == 4'd7) begin
                    // If 8 bits have been received, set dout_parallel and dout_valid
                    dout_parallel <= {shift_reg[6:0], din_serial};
                    dout_valid <= 1'b1; 
                    cnt <= 4'd0; // Reset the counter after 8 bits
                end else begin
                    // Otherwise, dout_valid should be 0
                    dout_valid <= 1'b0;
                end
            end
        end
    end

endmodule