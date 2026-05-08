`timescale 1ns/1ns

module serial2parallel(
    input clk,
    input rst_n,
    input din_serial,
    input din_valid,
    output reg [7:0] dout_parallel,
    output reg dout_valid
);

    // Register to hold the serial data as it is received
    reg [7:0] shift_register;
    // 3-bit counter to count the number of bits received
    reg [2:0] cnt;
    // Wire to indicate when to load data into parallel output
    wire load_data;

    // Step 2: Counter Logic
    // Manage the count of received serial bits
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            cnt <= 3'd0; // Fix: Reset the counter on reset
        end else if (din_valid) begin
            if (cnt == 3'd7) begin
                cnt <= 3'd0; // Fix: Reset counter after 8 bits
            end else begin
                cnt <= cnt + 1'b1; // Increment counter
            end
        end
    end

    // Step 3: Shift Register Logic
    // Shift in the serial data to form parallel data
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            shift_register <= 8'd0; // Fix: Reset shift register on reset
        end else if (din_valid) begin
            shift_register <= {shift_register[6:0], din_serial}; // Shift in new bit
        end
    end

    // Step 5: Load Data Signal
    // Determine when to load data into parallel output
    assign load_data = (cnt == 3'd7) && din_valid; // Fix: Ensure load_data condition is correct

    // Step 4: Output Data Logic
    // Manage the parallel output and its validity
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            dout_parallel <= 8'd0; // Fix: Reset parallel output on reset
            dout_valid <= 1'b0; // Fix: Reset valid signal on reset
        end else if (load_data) begin
            dout_parallel <= shift_register; // Output parallel data
            dout_valid <= 1'b1; // Set valid signal
        end else begin
            dout_valid <= 1'b0; // Clear valid signal
        end
    end

endmodule