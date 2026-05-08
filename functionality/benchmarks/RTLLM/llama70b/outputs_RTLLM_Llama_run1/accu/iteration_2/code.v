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
        counter <= 2'd0;
        accumulator <= 10'd0; // Reset accumulator to 0 when rst_n is low
        valid_out <= 1'b0;
        data_out <= 10'd0;
    end else begin
        // Increment counter when valid_in is high
        if (valid_in) begin
            if (counter == 2'd3) begin
                // Reset counter after 4 valid inputs
                counter <= 2'd0;
                valid_out <= 1'b1;
                // Assign data_out the value of accumulator + data_in when valid_out is 1
                // Fix: assign accumulator + data_in to data_out instead of just accumulator
                data_out <= accumulator + data_in; 
                // Reset accumulator after 4 valid inputs
                accumulator <= 10'd0; // Fix: reset accumulator after 4 valid inputs
            end else begin
                counter <= counter + 1'b1;
                // Accumulate input data
                accumulator <= accumulator + data_in;
                valid_out <= 1'b0;
                // Reset data_out when valid_out is 0
                data_out <= 10'd0;
            end
        end else begin
            valid_out <= 1'b0;
            // Reset data_out when valid_in is 0
            data_out <= 10'd0;
        end
    end
end

endmodule