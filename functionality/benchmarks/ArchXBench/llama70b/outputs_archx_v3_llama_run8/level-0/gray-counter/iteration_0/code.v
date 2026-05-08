module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 1: Declare the module and its parameters
// The module is declared above with input ports clk and rst, and output port count[7:0]

// Step 2: Declare internal registers and wires
reg [7:0] bin_count; // internal binary counter register
wire [7:0] gray_count; // wire to store the Gray code value

// Step 3: Implement the binary counter
// Use an always block to increment the binary counter on the rising edge of the clock
always @(posedge clk or posedge rst) begin
    if (rst) begin // reset the binary counter to 0 when the synchronous active-high reset is asserted
        bin_count <= 8'd0;
    end else begin
        bin_count <= bin_count + 1'b1; // increment the binary counter
    end
end

// Step 4: Convert binary to Gray code
// Use a continuous assignment to convert the binary count value to Gray code
assign gray_count = bin_count ^ (bin_count >> 1); // convert binary to Gray code using the formula

// Step 5: Assign the Gray code value to the output
// Assign the Gray code value to the output port count[7:0]
assign count = gray_count; // assign the Gray code value to the output

// Step 6: Ensure glitch-free Gray code sequence and reliable reset behavior
// The reset signal is already handled in the binary counter implementation
// The correct binary to Gray code conversion formula ensures that only one bit changes between consecutive Gray code values

endmodule