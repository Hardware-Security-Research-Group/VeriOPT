module TopModule (
    input clk,              // Step 1a: Declare input clock
    input load,             // Step 1a: Declare input load signal
    input [511:0] data,     // Step 1b: Declare 512-bit wide input data
    output reg [511:0] q    // Step 1b: Declare 512-bit wide output q
);

    // Step 2a: Declare a 512-bit register to store the current state
    reg [511:0] current_state;

    // Step 2b: Declare a 512-bit register to compute the next state
    reg [511:0] next_state;

    // Step 3a: Create an always block sensitive to the positive edge of the clock
    always @(posedge clk) begin
        // Step 3b: Check the load signal
        if (load) begin
            // Step 3c: If load is high, assign data to current_state
            current_state <= data;
        end else begin
            // Step 4a: If load is not active, compute next_state based on Rule 110

            // Step 4b: Iterate over each bit position (0 to 511) in current_state
            integer i;
            for (i = 0; i < 512; i = i + 1) begin
                // Neighbor bits
                wire left = (i == 0) ? 1'b0 : current_state[i - 1];
                wire center = current_state[i];
                wire right = (i == 511) ? 1'b0 : current_state[i + 1];

                // Step 4c: Determine next_state based on Rule 110
                next_state[i] = (left & ~center & ~right) | 
                                (~left & center & right) | 
                                (~left & center & ~right) | 
                                (~left & ~center & right);
            end
        end

        // Step 5a: Update current_state with next_state
        current_state <= next_state;
    end

    // Step 6a: Continuously assign the value of current_state to q
    always @* begin
        q = current_state;
    end

endmodule