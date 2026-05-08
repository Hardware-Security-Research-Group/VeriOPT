module piso_8bit(
    input clk,
    input rst,
    input load,
    input [7:0] pin,
    output sout
);

// Step 1: Define the module and its parameters
// (already defined in the module declaration)

// Step 2: Declare the internal registers and wires
reg [7:0] data_reg; // 8-bit register to store the parallel input data
wire [7:0] data_out; // wire to connect the output of the register to the serial output

// Step 3: Implement the load logic
// Step 3a: Load the parallel input data into the register when load is active
// Step 3b: Reset the register when rst is active
always @(posedge clk or posedge rst) begin
    if (rst) begin // Step 3b: Reset the register when rst is active
        data_reg <= 8'd0;
    end else if (load) begin // Step 3a: Load the parallel input data into the register when load is active
        data_reg <= pin;
    end else begin
        // No action
    end
end

// Step 4: Implement the shift logic
// Step 4a: Shift the data in the register out serially on subsequent clock cycles
// Step 4b: Use the clk signal to trigger the shift operation on the rising edge
always @(posedge clk) begin
    if (!rst) begin
        // Shift the data in the register out serially on subsequent clock cycles
        data_reg <= {data_reg[6:0], 1'b0};
    end else begin
        // No action
    end
end

// Step 5: Implement the serial output logic
// Step 5a: Assign the output of the register to the serial output wire
assign sout = data_reg[7];

// Step 6: Handle the synchronous reset
// (already handled in Step 3b)

endmodule