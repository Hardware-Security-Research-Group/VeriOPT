// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

// Step 2: Determine the Water Level and Sensor States
reg [2:0] current_level;
always @(s) begin
    case (s)
        3'b000: current_level = 3'b000; // Below s[0]
        3'b001: current_level = 3'b001; // Between s[1] and s[0]
        3'b011: current_level = 3'b010; // Between s[2] and s[1]
        3'b111: current_level = 3'b111; // Above s[2]
        default: current_level = 3'b000; // Default to below s[0]
    endcase
end

// Step 3: Define the Nominal Flow Rate Table
reg [2:0] previous_level;
always @(posedge clk) begin
    if (reset) begin
        previous_level <= 3'b000; // Reset to below s[0]
    end else begin
        previous_level <= current_level;
    end
end

// Step 4: Determine the Flow Rate Based on Water Level and Previous Level
reg flow_rate_increase;
always @(posedge clk) begin
    if (reset) begin
        flow_rate_increase <= 1'b0;
    end else if (current_level > previous_level) begin
        // Fix: Set flow_rate_increase to 1 only when current level is greater than previous level
        flow_rate_increase <= 1'b1;
    end else begin
        flow_rate_increase <= 1'b0;
    end
end

// Step 5: Implement the Synchronous Reset
always @(posedge clk) begin
    if (reset) begin
        // Reset all signals to their default values
        fr2 <= 1'b1;
        fr1 <= 1'b1;
        fr0 <= 1'b1;
        dfr <= 1'b1;
        current_level <= 3'b000;
        previous_level <= 3'b000;
        flow_rate_increase <= 1'b0;
    end else begin
        // Step 6: Implement the Logic for Output Signals
        case (current_level)
            3'b000: begin // Below s[0]
                fr2 <= 1'b1;
                fr1 <= 1'b1;
                fr0 <= 1'b1;
                // Fix: Set dfr to 1 only when water level is rising and previous level was lower than current level
                if (previous_level == 3'b000 && current_level > previous_level) begin
                    dfr <= 1'b1;
                end else begin
                    dfr <= 1'b0;
                end
            end
            3'b001: begin // Between s[1] and s[0]
                fr2 <= 1'b0;
                fr1 <= 1'b1;
                fr0 <= 1'b1;
                // Fix: Set dfr to 1 only when water level is rising and previous level was lower than current level
                if (previous_level == 3'b000 || previous_level == 3'b001 && current_level > previous_level) begin
                    dfr <= 1'b1;
                end else begin
                    dfr <= 1'b0;
                end
            end
            3'b010: begin // Between s[2] and s[1]
                fr2 <= 1'b0;
                fr1 <= 1'b0;
                fr0 <= 1'b1;
                // Fix: Set dfr to 1 only when water level is rising and previous level was lower than current level
                if (previous_level == 3'b001 || previous_level == 3'b010 && current_level > previous_level) begin
                    dfr <= 1'b1;
                end else begin
                    dfr <= 1'b0;
                end
            end
            3'b111: begin // Above s[2]
                fr2 <= 1'b0;
                fr1 <= 1'b0;
                fr0 <= 1'b0;
                dfr <= 1'b0;
            end
        endcase
    end
end

// Step 7: Implement the Sequential Logic
// The sequential logic is implemented using always blocks
// The always blocks update the output signals based on the input clk and reset

endmodule