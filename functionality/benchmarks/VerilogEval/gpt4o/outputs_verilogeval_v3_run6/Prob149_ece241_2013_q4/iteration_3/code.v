// Verilog implementation of TopModule with revised dfr logic

module TopModule (
    input wire clk,               // Clock signal
    input wire reset,             // Active-high synchronous reset
    input wire [2:0] s,           // 3-bit input representing sensor states
    output reg fr2,               // Flow rate control outputs
    output reg fr1,
    output reg fr0,
    output reg dfr                // Supplemental flow control
);

// Define state encoding
localparam S0 = 2'b00; // Below s[0]
localparam S1 = 2'b01; // Between s[1] and s[0]
localparam S2 = 2'b10; // Between s[2] and s[1]
localparam S3 = 2'b11; // Above s[2]

// Declare state registers
reg [1:0] current_state;
reg [1:0] previous_state;

// Synchronous state transition logic
always @(posedge clk) begin
    if (reset) begin
        // Reset to initial state
        current_state <= S0;
        previous_state <= S0;
    end else begin
        // Update previous state
        previous_state <= current_state;
        
        // Determine current state based on sensor inputs
        case (s)
            3'b000: current_state <= S0; // No sensors asserted
            3'b001: current_state <= S1; // s[0] asserted
            3'b011: current_state <= S2; // s[0] and s[1] asserted
            3'b111: current_state <= S3; // s[0], s[1], s[2] asserted
            default: current_state <= S0; // Default to S0
        endcase
    end
end

// Output logic
always @(*) begin
    case (current_state)
        S0: begin
            fr0 = 1;
            fr1 = 1;
            fr2 = 1;
            dfr = 1;
        end
        S1: begin
            fr0 = 1;
            fr1 = 1;
            fr2 = 0;
            // Fix: Ensure dfr is set correctly based on any rise in water level
            dfr = ((previous_state == S0) || (previous_state < S1)) ? 1 : 0;
        end
        S2: begin
            fr0 = 1;
            fr1 = 0;
            fr2 = 0;
            // Fix: Ensure dfr is set correctly based on any rise in water level
            dfr = ((previous_state == S1) || (previous_state < S2)) ? 1 : 0;
        end
        S3: begin
            fr0 = 0;
            fr1 = 0;
            fr2 = 0;
            dfr = 0;
        end
        default: begin
            fr0 = 1;
            fr1 = 1;
            fr2 = 1;
            dfr = 1;
        end
    endcase
end

endmodule