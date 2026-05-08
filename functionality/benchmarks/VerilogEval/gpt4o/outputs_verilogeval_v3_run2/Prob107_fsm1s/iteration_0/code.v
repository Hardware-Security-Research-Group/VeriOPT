module TopModule (
    input clk,        // Clock signal
    input reset,      // Synchronous active-high reset
    input in,         // Input signal
    output reg out    // Output signal
);

// Step 1: Define state parameters
parameter STATE_A = 1'b0;
parameter STATE_B = 1'b1;

// Step 2: Declare state register
reg state;

// Step 3: Implement synchronous reset and state transition logic
always @(posedge clk) begin
    if (reset) begin
        // Synchronous reset: set state to STATE_B
        state <= STATE_B;
    end else begin
        // State transition logic
        case (state)
            STATE_B: begin
                if (in == 1'b0) begin
                    state <= STATE_A;  // B --in=0--> A
                end else begin
                    state <= STATE_B;  // B --in=1--> B
                end
            end
            STATE_A: begin
                if (in == 1'b0) begin
                    state <= STATE_B;  // A --in=0--> B
                end else begin
                    state <= STATE_A;  // A --in=1--> A
                end
            end
        endcase
    end
end

// Step 5: Output logic based on the current state
always @(state) begin
    case (state)
        STATE_B: out = 1'b1;  // B (out=1)
        STATE_A: out = 1'b0;  // A (out=0)
    endcase
end

endmodule