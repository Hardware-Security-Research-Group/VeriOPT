module width_8to16 (
    input clk,
    input rst_n,
    input valid_in,
    input [7:0] data_in,
    output reg valid_out,
    output reg [15:0] data_out
);

// Step 1: Module Declaration
// Declaring the module width_8to16 with the specified input and output ports

// Step 2: Internal Signals and Registers
reg [7:0] data_lock; // 8-bit register to store the first valid input data
reg flag; // 1-bit signal to indicate whether the first valid data has been stored

// Step 3: Reset Logic
// Implementing the reset logic to clear the internal registers and signals when rst_n is low
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset logic: clearing data_lock, flag, valid_out, and data_out when rst_n is low
        data_lock <= 8'd0;
        flag <= 1'b0;
        valid_out <= 1'b0;
        data_out <= 16'd0;
    end else begin
        // Step 4: Data Storage and Concatenation
        // Storing the input data in data_lock if flag is 0
        if (valid_in) begin
            if (!flag) begin
                // Store first valid data in data_lock
                data_lock <= data_in;
                flag <= 1'b1;
            end else begin
                // Concatenate data_lock and data_in to form the 16-bit output data
                data_out <= {data_lock, data_in};
                // Set valid_out to 1
                valid_out <= 1'b1;
                // Reset flag for the next data
                flag <= 1'b0;
            end
        end else begin
            // If valid_in is 0, reset valid_out
            valid_out <= 1'b0;
        end
    end
end

endmodule