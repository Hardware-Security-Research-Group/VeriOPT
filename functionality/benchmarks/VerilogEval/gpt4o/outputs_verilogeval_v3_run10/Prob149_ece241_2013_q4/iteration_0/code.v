module TopModule (
    input wire clk,
    input wire reset,
    input wire [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

// Step 2: State Declaration
localparam HIGH      = 2'd0;  // Above s[2]
localparam MID_HIGH  = 2'd1;  // Between s[2] and s[1]
localparam MID_LOW   = 2'd2;  // Between s[1] and s[0]
localparam LOW       = 2'd3;  // Below s[0]

// Step 2: Declare State Registers
reg [1:0] current_state, previous_state;

// Step 3: State Transition Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 3: Reset Condition
        current_state <= LOW;
        previous_state <= LOW;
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

// Step 4: Output Logic
always @(*) begin
    // Default all outputs to zero
    fr2 = 0;
    fr1 = 0;
    fr0 = 0;
    dfr = 0;

    case (current_state)
        HIGH: begin
            // No flow rate outputs asserted
        end
        MID_HIGH: begin
            fr0 = 1;
            // Step 4: Set dfr if previous level was lower
            if (previous_state == MID_LOW || previous_state == LOW) begin
                dfr = 1;
            end
        end
        MID_LOW: begin
            fr0 = 1;
            fr1 = 1;
            // Step 4: Set dfr if previous level was lower
            if (previous_state == LOW) begin
                dfr = 1;
            end
        end
        LOW: begin
            fr0 = 1;
            fr1 = 1;
            fr2 = 1;
            dfr = 1;
        end
    endcase
end

endmodule