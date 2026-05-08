module TopModule (
    input clk,
    input areset,
    input load,
    input ena,
    input [3:0] data,
    output reg [3:0] q
);

// Step 2: Declare Registers
// q is a 4-bit register that holds the contents of the shift register

always @(posedge clk or posedge areset) begin
    // Step 3: Asynchronous Reset Logic
    if (areset) begin
        // When areset is asserted, set q to zero immediately
        q <= 4'b0000;
    end
    else begin
        // Step 4: Synchronous Logic for Load and Enable
        if (load) begin
            // Load Logic: When load is asserted, load the shift register q with the 4-bit input data
            q <= data;
        end
        else if (ena) begin
            // Enable Logic: When ena is asserted and load is not asserted, perform a right shift on q
            // During the right shift, set q[3] to zero
            q <= {1'b0, q[3:1]};
        end
    end
end

// Step 6: Output Assignment
// The output q is continuously assigned to the value of the register q
// This is implicitly done by using q as a reg

endmodule