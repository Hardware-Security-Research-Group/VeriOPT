module TopModule (
    input clk,           // Clock signal
    input load,          // Load signal
    input [511:0] data,  // Input data to load
    output reg [511:0] q // Output representing the current state
);

    // Step 2: Declare Registers
    reg [511:0] q_reg;   // Register to hold the current state of the cells
    reg [511:0] q_next;  // Register to hold the next state of the cells

    // Step 3: Implement the Synchronous Logic
    always @(posedge clk) begin
        if (load) begin
            // Load the initial state when load is high
            q_reg <= data;
        end else begin
            // Update the current state with the next state
            q_reg <= q_next;
        end
    end

    // Step 4: Compute the Next State
    always @* begin
        integer i;
        for (i = 0; i < 512; i = i + 1) begin
            // Fix: Use reg types to hold the left, center, and right values
            reg left, center, right;
            
            // Determine the left, center, and right cells
            // Assuming boundaries are zero (off)
            left = (i == 511) ? 0 : q_reg[i + 1];
            center = q_reg[i];
            right = (i == 0) ? 0 : q_reg[i - 1];

            // Apply Rule 110 to compute the next state for the center cell
            case ({left, center, right})
                3'b111: q_next[i] = 0;
                3'b110: q_next[i] = 1;
                3'b101: q_next[i] = 1;
                3'b100: q_next[i] = 0;
                3'b011: q_next[i] = 1;
                3'b010: q_next[i] = 1;
                3'b001: q_next[i] = 1;
                3'b000: q_next[i] = 0;
                default: q_next[i] = 0; // Default case
            endcase
        end
    end

    // Step 5: Assign the Output
    always @* begin
        q = q_reg; // Assign the current state to output q
    end

endmodule