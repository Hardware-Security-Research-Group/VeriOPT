module TopModule (
    input clk,              // Declare input clock
    input load,             // Declare input load signal
    input [511:0] data,     // Declare 512-bit wide input data
    output reg [511:0] q    // Declare 512-bit wide output q
);

    // Declare a 512-bit register to store the current state
    reg [511:0] current_state;

    // Declare a 512-bit register to compute the next state
    reg [511:0] next_state;

    // Create an always block sensitive to the positive edge of the clock
    always @(posedge clk) begin
        // Check the load signal
        if (load) begin
            // If load is high, assign data to current_state
            current_state <= data;
        end else begin
            // If load is not active, compute next_state based on Rule 110

            // Iterate over each bit position (0 to 511) in current_state
            integer i;
            for (i = 0; i < 512; i = i + 1) begin
                // Neighbor bits
                wire left = (i == 0) ? 1'b0 : current_state[i - 1]; // Fix: Handle boundary for left neighbor
                wire center = current_state[i];
                wire right = (i == 511) ? 1'b0 : current_state[i + 1]; // Fix: Handle boundary for right neighbor

                // Fix: Correctly determine next_state based on Rule 110
                next_state[i] = (left & ~center & ~right) |  // 110 -> 0
                                (left & center & ~right) |   // 111 -> 0
                                (left & ~center & right) |   // 101 -> 1
                                (~left & center & right) |   // 011 -> 1
                                (~left & center & ~right);   // 010 -> 1
            end
        end

        // Update current_state with next_state
        current_state <= next_state;
    end

    // Continuously assign the value of current_state to q
    always @* begin
        q = current_state;
    end

endmodule