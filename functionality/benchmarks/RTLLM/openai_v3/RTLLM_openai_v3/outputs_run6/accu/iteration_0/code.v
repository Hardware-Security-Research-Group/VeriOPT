`timescale 1ns/1ps

module accu (
    input clk,
    input rst_n,
    input [7:0] data_in,
    input valid_in,
    output reg valid_out,
    output reg [9:0] data_out
);

// Internal registers
reg [9:0] accumulator;  // Step 2: Register to store accumulated sum
reg [1:0] count;        // Step 2: Register to count the number of valid inputs
reg valid_out_reg;      // Step 2: Register to manage the valid_out signal

// Always block for reset and accumulation logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Step 3: Reset logic
        accumulator <= 10'd0;     // Reset accumulator
        count <= 2'd0;            // Reset input count
        valid_out_reg <= 1'b0;    // Reset valid_out signal
    end else begin
        if (valid_in) begin
            // Step 4: Data Accumulation Logic
            accumulator <= accumulator + data_in;  // Accumulate input data
            count <= count + 1;                    // Increment input count

            if (count == 2'd3) begin
                // Step 5: Output Logic
                data_out <= accumulator + data_in; // Output the accumulated result
                valid_out_reg <= 1'b1;             // Set valid_out signal to 1
                accumulator <= 10'd0;              // Reset accumulator
                count <= 2'd0;                     // Reset input count
            end else begin
                valid_out_reg <= 1'b0;             // Keep valid_out signal low
            end
        end else begin
            valid_out_reg <= 1'b0;                 // Keep valid_out signal low
        end
    end
end

// Step 6: Assign Outputs
assign valid_out = valid_out_reg;  // Assign valid_out signal

endmodule