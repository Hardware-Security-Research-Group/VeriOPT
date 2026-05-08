module accu (
    input           clk,
    input           rst_n,
    input   [7:0]   data_in,
    input           valid_in,
    output reg          valid_out,
    output reg [9:0]   data_out
);

// Declare signals and registers
reg [1:0] counter; // Counter to keep track of the number of valid input data
reg [9:0] accumulator; // Register to accumulate the sum of the input data

// Reset logic: reset counter and accumulator when rst_n is low
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Reset counter, accumulator, valid_out, and data_out
        // Fix: reset accumulator to 0 when rst_n is low
        counter <= 2'd0;
        accumulator <= 10'd0; 
        valid_out <= 1'b0;
        data_out <= 10'd0;
    end else begin
        // Increment counter when valid_in is high
        if (valid_in) begin
            if (counter == 2'd3) begin
                // Reset counter and accumulator after 4 valid inputs
                // Fix: reset accumulator after 4 valid inputs
                counter <= 2'd0;
                accumulator <= 10'd0; 
                valid_out <= 1'b1;
                // Assign data_out the value of accumulator when valid_out is 1
                // Fix: assign accumulator to data_out instead of accumulator + data_in
                data_out <= accumulator; // Fix: changed to accumulator
            end else begin
                counter <= counter + 1'b1;
                // Accumulate input data
                accumulator <= accumulator + data_in;
                valid_out <= 1'b0;
                // Reset data_out when valid_out is 0
                // Fix: reset data_out to 0 when valid_out is 0
                data_out <= 10'd0;
            end
        end else begin
            valid_out <= 1'b0;
            // Reset data_out when valid_in is 0
            // Fix: reset data_out to 0 when valid_in is 0
            data_out <= 10'd0;
        end
    end
end

endmodule