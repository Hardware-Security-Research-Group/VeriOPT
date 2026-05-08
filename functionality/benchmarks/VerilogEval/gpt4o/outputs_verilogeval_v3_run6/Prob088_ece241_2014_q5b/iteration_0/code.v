module TopModule (
    input clk,
    input areset,
    input x,
    output reg z
);

// State Encoding using One-Hot Encoding
localparam STATE_A = 2'b01;
localparam STATE_B = 2'b10;

// State Register
reg [1:0] state;

// Step 3: Asynchronous Reset Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Reset the state to STATE_A
        state <= STATE_A;
    end else begin
        // Step 4: State Transition Logic
        case (state)
            STATE_A: begin
                if (x == 1'b0) begin
                    // Transition: A --x=0--> A
                    state <= STATE_A;
                end else if (x == 1'b1) begin
                    // Transition: A --x=1--> B
                    state <= STATE_B;
                end
            end
            STATE_B: begin
                if (x == 1'b0) begin
                    // Transition: B --x=0--> B
                    state <= STATE_B;
                end else if (x == 1'b1) begin
                    // Transition: B --x=1--> B
                    state <= STATE_B;
                end
            end
            default: begin
                state <= STATE_A;
            end
        endcase
    end
end

// Step 5: Output Logic
always @(*) begin
    case (state)
        STATE_A: begin
            if (x == 1'b0) begin
                // Output: A --x=0 (z=0)
                z = 1'b0;
            end else begin
                // Output: A --x=1 (z=1)
                z = 1'b1;
            end
        end
        STATE_B: begin
            if (x == 1'b0) begin
                // Output: B --x=0 (z=1)
                z = 1'b1;
            end else begin
                // Output: B --x=1 (z=0)
                z = 1'b0;
            end
        end
        default: begin
            z = 1'b0;
        end
    endcase
end

endmodule