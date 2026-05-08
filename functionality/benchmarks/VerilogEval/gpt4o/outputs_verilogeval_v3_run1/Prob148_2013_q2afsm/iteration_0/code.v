module TopModule (
    input wire clk,
    input wire resetn,
    input wire [2:0] r,
    output reg [2:0] g
);

    // Step 2: State Encoding
    localparam A = 2'b00, B = 2'b01, C = 2'b10, D = 2'b11;

    // Step 3: State Register Declaration
    reg [1:0] current_state, next_state;

    // Step 4: State Transition Logic
    always @(posedge clk or negedge resetn) begin
        if (!resetn) begin
            // Step 4.2: If resetn is low, set current_state to state A
            current_state <= A;
        end else begin
            // Step 4.3: Update current_state with next_state
            current_state <= next_state;
        end
    end

    // Step 5: Next State Logic
    always @(*) begin
        case (current_state)
            A: begin
                // Step 5.2: Implement state transitions from A based on priority
                if (r[0])
                    next_state = B; // Highest priority
                else if (r[1])
                    next_state = C; // Second priority
                else if (r[2])
                    next_state = D; // Lowest priority
                else
                    next_state = A; // Stay in A if no requests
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
        // Default outputs
        g = 3'b000;
        case (current_state)
            B: g[0] = 1'b1; // g[0] is 1 in state B
            C: g[1] = 1'b1; // g[1] is 1 in state C
            // g is 0 in other states
        endcase
    end

endmodule