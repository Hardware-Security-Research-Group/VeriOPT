module TopModule (
    input wire clk,
    input wire reset,
    input wire [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

// State Declaration
localparam HIGH      = 2'd0;  // Above s[2]
localparam MID_HIGH  = 2'd1;  // Between s[2] and s[1]
localparam MID_LOW   = 2'd2;  // Between s[1] and s[0]
localparam LOW       = 2'd3;  // Below s[0]

// Declare State Registers
reg [1:0] current_state, previous_state;

// Synchronous Reset and State Transition Logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure proper synchronous reset of states and outputs
        current_state <= LOW;
        previous_state <= LOW;
        fr2 <= 1;
        fr1 <= 1;
        fr0 <= 1;
        dfr <= 1;
    end else begin
        previous_state <= current_state; // Update previous state
        case (s)
            3'b111: current_state <= HIGH;     // Above s[2]
            3'b011: current_state <= MID_HIGH; // Between s[2] and s[1]
            3'b001: current_state <= MID_LOW;  // Between s[1] and s[0]
            3'b000: current_state <= LOW;      // Below s[0]
            default: current_state <= LOW;     // Default to LOW for safety
        endcase
    end
end

// Output Logic
always @(posedge clk) begin
    if (reset) begin
        // Fix: Ensure correct output initialization on reset
        fr2 <= 1;
        fr1 <= 1;
        fr0 <= 1;
        dfr <= 1;
    end else begin
        // Default all outputs to zero
        fr2 <= 0;
        fr1 <= 0;
        fr0 <= 0;
        dfr <= 0;

        case (current_state)
            HIGH: begin
                // No flow rate outputs asserted
            end
            MID_HIGH: begin
                fr0 <= 1;
                // Enhanced dfr logic for rising level
                dfr <= (previous_state < MID_HIGH) ? 1 : 0;
            end
            MID_LOW: begin
                fr0 <= 1;
                fr1 <= 1;
                // Enhanced dfr logic for rising level
                dfr <= (previous_state < MID_LOW) ? 1 : 0;
            end
            LOW: begin
                fr0 <= 1;
                fr1 <= 1;
                fr2 <= 1;
                dfr <= 1;
            end
        endcase
    end
end

endmodule