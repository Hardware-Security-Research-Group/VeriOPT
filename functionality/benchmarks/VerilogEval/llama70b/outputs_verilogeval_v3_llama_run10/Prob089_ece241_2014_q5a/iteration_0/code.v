// Step 1: Declare the module and its ports
module TopModule(
    input clk, 
    input areset, 
    input x, 
    output reg z
);

// Step 2: Define the states and state transitions
// Step 2a: Define the initial state
reg [1:0] state; // 2 states: initial and calculating
// Step 2b: Define the calculating state
reg [31:0] count; // to keep track of the current bit position
reg [31:0] value; // to store the accumulated value of the input number

// Step 3: Implement the logic for calculating the 2's complement
// Step 3a: Calculate the value of the input number
always @(posedge clk or posedge areset) begin
    // Step 4: Handle the reset condition
    // Step 4a: Reset the state when areset is asserted
    if (areset) begin
        // Reset to initial state
        state <= 2'b00;
        count <= 32'b0;
        value <= 32'b0;
        z <= 1'b0;
    end else begin
        // Step 2: State transitions
        case (state)
            2'b00: begin
                // Initial state: start calculating when input is available
                // Step 5: Implement the output logic
                // Step 5a: Output the 2's complement of the input number
                if (x == 1'b1) begin
                    state <= 2'b01;
                    count <= 32'b1;
                    value <= 32'b1;
                end else if (x == 1'b0) begin
                    state <= 2'b01;
                    count <= 32'b1;
                    value <= 32'b0;
                end
            end
            2'b01: begin
                // Calculating state: calculate 2's complement
                // Step 3b: Calculate the 2's complement of the input number
                count <= count + 1'b1;
                if (x == 1'b1) begin
                    value <= (value << 1) + 1'b1;
                end else begin
                    value <= (value << 1);
                end
                // If count is 32, we have received all bits
                if (count == 32'b100000) begin
                    // Calculate 2's complement
                    // Step 6: Write the Verilog code
                    z <= ~(value) + 1'b1;
                    state <= 2'b00;
                end
            end
        endcase
    end
end

endmodule