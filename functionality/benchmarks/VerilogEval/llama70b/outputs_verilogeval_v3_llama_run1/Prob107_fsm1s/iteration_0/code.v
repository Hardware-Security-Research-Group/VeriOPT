module TopModule(
    input clk,
    input reset,
    input in,
    output reg out
);

// Step 1: Define the states
parameter B = 1'b0;
parameter A = 1'b1;

// Step 2: Define the state register
reg state;

// Step 3: Implement the state transition logic
always @(posedge clk or posedge reset) begin
    // Step 6: Implement the reset logic
    if (reset) begin
        state <= B; // Reset state to B
    end else begin
        // Step 4: Implement the state transition logic
        case (state)
            B: begin
                if (!in) begin
                    // B (out=1) --in=0--> A
                    state <= A;
                end else begin
                    // B (out=1) --in=1--> B
                    state <= B;
                end
            end
            A: begin
                if (!in) begin
                    // A (out=0) --in=0--> B
                    state <= B;
                end else begin
                    // A (out=0) --in=1--> A
                    state <= A;
                end
            end
        endcase
    end
end

// Step 5: Implement the output logic
always @(*) begin
    case (state)
        B: out = 1'b1; // out = 1 when state is B
        A: out = 1'b0; // out = 0 when state is A
    endcase
end

endmodule