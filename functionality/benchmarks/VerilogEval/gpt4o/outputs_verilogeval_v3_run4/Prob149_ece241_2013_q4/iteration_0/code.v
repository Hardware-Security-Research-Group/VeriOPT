module TopModule (
    input wire clk,
    input wire reset,
    input wire [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

// Step 2: State Management
reg [2:0] prev_sensors;  // Register to store the previous state of sensors

// Step 5: Sensor Input Handling
wire [2:0] current_sensors;
assign current_sensors = s;

// Step 2: Initialize or Update previous sensors state
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset logic: Initialize prev_sensors to zero
        prev_sensors <= 3'b000;
    end else begin
        // Update prev_sensors with current sensor state
        prev_sensors <= current_sensors;
    end
end

// Step 3: Output Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Step 4: Reset Logic
        // On reset, set all outputs to 1 to simulate lowest water level condition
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
                // Increase flow rate if previous level was lower
                dfr <= (prev_sensors == 3'b001 || prev_sensors == 3'b000);
            end
            3'b001: begin
                // Between s[1] and s[0]: Nominal flow rate fr0 and fr1
                fr2 <= 0;
                fr1 <= 1;
                fr0 <= 1;
                // Increase flow rate if previous level was lower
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
                // Default case for safety
                fr2 <= 0;
                fr1 <= 0;
                fr0 <= 0;
                dfr <= 0;
            end
        endcase
    end
end

endmodule