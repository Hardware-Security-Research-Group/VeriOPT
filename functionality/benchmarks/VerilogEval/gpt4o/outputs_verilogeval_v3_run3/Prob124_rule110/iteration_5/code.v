module TopModule (
    input wire clk,
    input wire load,
    input wire [511:0] data,
    output reg [511:0] q
);

    // Parameters
    parameter DATA_WIDTH = 512;

    // Registers to hold the current and next state
    reg [DATA_WIDTH-1:0] current_state;
    reg [DATA_WIDTH-1:0] next_state;

    // Declare temporary variables for neighbors outside the always block
    reg left_neighbor;
    reg right_neighbor;
    
    // Step 1: Module Declaration
    // Already done above within the module declaration

    // Step 2 & 3: Load Logic and Rule 110 Logic
    always @(posedge clk) begin
        if (load) begin
            // Fix: Ensure proper loading of data into the current state
            current_state <= data;
        end else begin
            // Fix: Initialize next_state to avoid undefined states
            next_state = 0;

            // Calculate next state based on Rule 110
            integer i;
            for (i = 0; i < DATA_WIDTH; i = i + 1) begin
                // Fix: Assign values to neighbors with correct initialization
                left_neighbor = (i == 0) ? 1'b0 : current_state[i-1];
                right_neighbor = (i == DATA_WIDTH-1) ? 1'b0 : current_state[i+1];
                
                // Apply Rule 110 logic
                case ({left_neighbor, current_state[i], right_neighbor})
                    3'b111: next_state[i] = 1'b0; // 111 -> 0
                    3'b110: next_state[i] = 1'b1; // 110 -> 1
                    3'b101: next_state[i] = 1'b1; // 101 -> 1
                    3'b100: next_state[i] = 1'b0; // 100 -> 0
                    3'b011: next_state[i] = 1'b1; // 011 -> 1
                    3'b010: next_state[i] = 1'b1; // 010 -> 1
                    3'b001: next_state[i] = 1'b1; // 001 -> 1
                    3'b000: next_state[i] = 1'b0; // 000 -> 0
                    default: next_state[i] = 1'b0; // Default case to handle unexpected scenarios
                endcase
            end
            // Update the current state with the computed next state
            current_state <= next_state;
        end
    end

    // Step 6: Output Assignment
    // Ensure output q is always reflective of the current state
    assign q = current_state;

endmodule