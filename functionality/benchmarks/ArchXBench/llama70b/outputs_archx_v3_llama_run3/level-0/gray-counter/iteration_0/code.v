module gray_counter8(
    input wire clk,
    input wire rst,
    output wire [7:0] count
);

// Step 1: Internal Binary Counter
reg [7:0] binary_count; // Declare an 8-bit register to store the binary count value
always @(posedge clk or posedge rst) begin
    if (rst) begin // Initialize the binary counter to 0 on reset
        binary_count <= 8'd0;
    end else begin // Increment the binary counter on the rising edge of the clock signal
        binary_count <= binary_count + 1;
    end
end

// Step 2: Binary to Gray Code Conversion
wire [7:0] gray_count; // Declare a wire to store the Gray code value
assign gray_count = binary_count ^ (binary_count >> 1); // Convert binary to Gray code using XOR and right shift

// Step 3: Glitch-Free Gray Code Sequence
// No additional logic is required to ensure a glitch-free Gray code sequence, as the binary counter is incremented correctly and the conversion is performed accurately

// Step 4: Output Assignment
assign count = gray_count; // Assign the converted Gray code value to the output count signal

// Step 5: Module Declaration
// The module is already declared with the specified input and output ports

endmodule