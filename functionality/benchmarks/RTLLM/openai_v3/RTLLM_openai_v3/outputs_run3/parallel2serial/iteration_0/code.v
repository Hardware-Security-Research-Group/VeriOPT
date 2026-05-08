module parallel2serial (
    input wire clk,               // Clock signal
    input wire rst_n,             // Active low reset signal
    input wire [3:0] d,           // 4-bit parallel data input
    output reg valid_out,         // Valid signal indicating the availability of serial output
    output reg dout               // Serial output representing the converted data
);

    // Register Declarations
    reg [3:0] data;               // 4-bit register to hold the parallel input data
    reg [1:0] cnt;                // 2-bit counter to track the number of bits processed

    // Always block for reset and sequential logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset Logic: Reset the counter, data, and valid registers
            cnt <= 2'd0;
            data <= 4'd0;
            valid_out <= 1'b0;
        end else begin
            // Parallel-to-Serial Conversion Logic
            if (cnt == 2'd3) begin
                // If cnt is 3, load the parallel input into data, reset cnt, and set valid_out
                data <= d;
                cnt <= 2'd0;
                valid_out <= 1'b1;
            end else begin
                // Increment cnt, shift data left, and clear valid_out
                cnt <= cnt + 1'b1;
                data <= {data[2:0], 1'b0}; // Shift left
                valid_out <= 1'b0;
            end
        end
    end

    // Output Assignment: Assign the MSB of data to dout
    always @(*) begin
        dout = data[3];
    end

endmodule