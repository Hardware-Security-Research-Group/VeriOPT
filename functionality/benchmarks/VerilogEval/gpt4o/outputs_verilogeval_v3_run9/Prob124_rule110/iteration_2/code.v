module TopModule (
    input clk,
    input load,
    input [511:0] data,
    output reg [511:0] q
);

    // Parameters
    parameter WIDTH = 512;

    // Registers for current and next state
    reg [WIDTH-1:0] current_state;
    reg [WIDTH-1:0] next_state;

    // Temporary registers for left, center, and right cells
    reg left, center, right;

    // Initial Setup (Step 2)
    // Initialize current_state and next_state to zero.
    // Fix: Ensure initial conditions are explicitly set to zero.
    initial begin
        current_state = 0;
        next_state = 0;
    end

    // Load Logic and State Update (Step 3 and Step 5)
    always @(posedge clk) begin
        if (load) begin
            // Load data into current_state when load is high.
            current_state <= data;
        end else begin
            // Update current_state with next_state when load is low.
            current_state <= next_state;
        end
    end

    // Next State Calculation (Step 4)
    always @* begin
        integer i;
        for (i = 0; i < WIDTH; i = i + 1) begin
            // Handle boundary conditions:
            // Assume q[-1] = 0 for the leftmost cell
            // Assume q[WIDTH] = 0 for the rightmost cell
            left = (i == 0) ? 0 : current_state[i-1];
            center = current_state[i];
            right = (i == WIDTH-1) ? 0 : current_state[i+1];

            // Apply Rule 110 logic to determine next state
            case ({left, center, right})
                3'b111: next_state[i] = 0;
                3'b110: next_state[i] = 1;
                3'b101: next_state[i] = 1;
                3'b100: next_state[i] = 0;
                3'b011: next_state[i] = 1;
                3'b010: next_state[i] = 1;
                3'b001: next_state[i] = 1;
                3'b000: next_state[i] = 0;
                default: next_state[i] = 0; // Default case (should not occur)
            endcase
        end
    end

    // Output Assignment (Step 6)
    // Assign current_state to output q.
    assign q = current_state;

endmodule