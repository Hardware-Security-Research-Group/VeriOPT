module TopModule (
    input wire clk,
    input wire reset,
    input wire [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

// State Management
reg [2:0] prev_sensors;  // Register to store the previous state of sensors

// Sensor Input Handling
wire [2:0] current_sensors;
assign current_sensors = s;

// Fix 1: Synchronous Reset Implementation
always @(posedge clk) begin
    if (reset) begin
        // Synchronous Reset Logic: Initialize prev_sensors to zero
        prev_sensors <= 3'b000;
    end else begin
        // Update prev_sensors with current sensor state
        prev_sensors <= current_sensors;
    end
end

// Fix 2: Correct Output Logic
always @(posedge clk) begin
    if (reset) begin
        // Synchronous Reset Logic: On reset, set all outputs to 1
        fr2 <= 1;
        fr1 <= 1;
        fr0 <= 1;
        dfr <= 1;
    end else begin
        // Determine flow rates based on current and previous sensor states
        case (current_sensors)
            3'b111: begin
                // Above s[2]: No flow rate
                fr2 <= 0;
                fr1 <= 0;
                fr0 <= 0;
                dfr <= 0;
            end
            3'b011: begin
                // Between s[2] and s[1]: Nominal flow rate fr0
                fr2 <= 0;
                fr1 <= 0;
                fr0 <= 1;
                // Corrected logic for dfr: Increase flow rate if previous level was lower
                dfr <= (prev_sensors == 3'b001 || prev_sensors == 3'b000);
            end
            3'b001: begin
                // Between s[1] and s[0]: Nominal flow rate fr0 and fr1
                fr2 <= 0;
                fr1 <= 1;
                fr0 <= 1;
                // Corrected logic for dfr: Increase flow rate if previous level was lower
                dfr <= (prev_sensors == 3'b000);
            end
            3'b000: begin
                // Below s[0]: Maximum flow rate
                fr2 <= 1;
                fr1 <= 1;
                fr0 <= 1;
                dfr <= 1;
            end
            default: begin
                // Default case for safety: Ensure all outputs are zero
                fr2 <= 0;
                fr1 <= 0;
                fr0 <= 0;
                dfr <= 0;
            end
        endcase
    end
end

endmodule