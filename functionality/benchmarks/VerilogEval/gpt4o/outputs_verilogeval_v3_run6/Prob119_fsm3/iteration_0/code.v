module TopModule (
    input clk,
    input areset,
    input in,
    output reg out
);

// Step 2: Define State Encoding
parameter A = 2'b00;
parameter B = 2'b01;
parameter C = 2'b10;
parameter D = 2'b11;

// Step 3: Declare Registers for State and Next State Logic
reg [1:0] state, next_state;

// Step 3: State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Asynchronous reset to state A
        state <= A;
    end else begin
        // Update current state to the next state
        state <= next_state;
    end
end

// Step 4: Next State Logic (Combinational Logic)
always @(*) begin
    case (state)
        A: begin
            if (in)
                next_state = B;
            else
                next_state = A;
        end
        B: begin
            if (in)
                next_state = B;
            else
                next_state = C;
        end
        C: begin
            if (in)
                next_state = D;
            else
                next_state = A;
        end
        D: begin
            if (in)
                next_state = B;
            else
                next_state = C;
        end
        default: next_state = A;
    endcase
end

// Step 5: Output Logic
always @(*) begin
    case (state)
        D: out = 1'b1;
        default: out = 1'b0;
    endcase
end

endmodule