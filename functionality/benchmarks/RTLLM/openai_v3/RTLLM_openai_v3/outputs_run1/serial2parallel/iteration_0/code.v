`timescale 1ns/1ns

module serial2parallel(
    input wire clk,
    input wire rst_n,
    input wire din_serial,
    input wire din_valid,
    output reg [7:0] dout_parallel,
    output reg dout_valid
);

    // Step 2: Parameter Definition
    parameter WIDTH = 8; // Define the width of parallel data

    // Step 3: Internal Register and Counter Declaration
    reg [WIDTH-1:0] shift_reg; // Register to store serial data until it forms a complete parallel word
    reg [3:0] cnt; // 4-bit counter to keep track of the number of bits received

    // Step 4: Sequential Logic for Data Reception
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset condition: Initialize shift_reg, cnt, and dout_valid
            shift_reg <= 8'b0;
            cnt <= 4'b0;
            dout_valid <= 1'b0;
        end else if (din_valid) begin
            // If input data is valid, shift the register and insert the new serial data
            shift_reg <= {shift_reg[WIDTH-2:0], din_serial};
            cnt <= cnt + 1;

            // Step 5: Output Logic
            if (cnt == (WIDTH - 1)) begin
                // When 8 bits are received, load them to dout_parallel and set dout_valid
                dout_parallel <= {shift_reg[WIDTH-2:0], din_serial};
                dout_valid <= 1'b1;
                cnt <= 4'b0; // Reset counter after processing 8 bits
            end else begin
                dout_valid <= 1'b0; // Reset dout_valid if cnt is not 8
            end
        end
    end

endmodule