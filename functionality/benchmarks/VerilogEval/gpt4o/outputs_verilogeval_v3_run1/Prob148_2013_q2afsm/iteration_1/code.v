module TopModule (
    input wire clk,
    input wire resetn,
    input wire [2:0] r,
    output reg [2:0] g
);

    // State Encoding
    localparam A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

    // State Register Declaration
    reg [1:0] current_state, next_state;

    // Step 4: State Transition Logic with Synchronous Reset
    always @(posedge clk) begin
        if (!resetn) begin
            // Fix: Synchronous reset - setting current_state to A on clock edge if reset is active
            current_state <= A;  
        end else begin
            // Update current_state with next_state
            current_state <= next_state;
        end
    end

    // Step 5: Next State Logic
    always @(*) begin
        case (current_state)
            A: begin
                // Implement state transitions from A based on priority
                if (r[0])
                    next_state = B;  // Highest priority
                else if (r[1])
                    next_state = C;  // Second priority
                else if (r[2])
                    next_state = D;  // Lowest priority
                else
                    next_state = A;  // Stay in A if no requests
            end
            B: begin
                // Stay in B if r[0] is 1, else go to A
                if (r[0])
                    next_state = B;
                else
                    next_state = A;
            end
            C: begin
                // Stay in C if r[1] is 1, else go to A
                if (r[1])
                    next_state = C;
                else
                    next_state = A;
            end
            D: begin
                // Go to A from D
                next_state = A;
            end
            default: next_state = A;
        endcase
    end

    // Step 6: Output Logic
    always @(*) begin
        g = 3'b000;  // Default outputs
        case (current_state)
            B: g[0] = 1'b1;  // g[0] is 1 in state B
            C: g[1] = 1'b1;  // g[1] is 1 in state C
            D: g[2] = 1'b1;  // Fix: g[2] is 1 in state D
        endcase
    end

endmodule