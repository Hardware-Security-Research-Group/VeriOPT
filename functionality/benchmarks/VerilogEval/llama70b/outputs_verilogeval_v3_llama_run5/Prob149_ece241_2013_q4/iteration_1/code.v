module TopModule(
    input clk,
    input reset,
    input [2:0] s,
    output reg fr0,
    output reg fr1,
    output reg fr2,
    output reg dfr
);

// Step 1: Parameters and Registers
reg [2:0] prev_s; // Register to store the previous state of the sensors

// Step 2: Reset Logic
// Fix: Added reset condition to update prev_s and flow rate outputs
always @(posedge clk or posedge reset) begin
    // Implement an active-high synchronous reset
    if (reset) begin
        // Reset the state machine to a state equivalent to if the water level had been low for a long time
        prev_s <= 3'b000; // Reset prev_s to 0
        fr0 <= 1'b1; // Reset fr0 to 1
        fr1 <= 1'b1; // Reset fr1 to 1
        fr2 <= 1'b1; // Reset fr2 to 1
        dfr <= 1'b1; // Reset dfr to 1
    end else begin
        // Update the prev_s register with the current value of s
        prev_s <= s;
    end
end

// Step 3: Sensor State Update and Flow Rate Control
// Fix: Added additional logic to handle cases where water level is at s[1] or s[2]
always @(posedge clk) begin
    // Compare the current s with prev_s to determine if the water level has changed
    if (s != prev_s) begin
        // Determine the current flow rate based on the current s and the comparison with prev_s
        if (s == 3'b111) begin
            // Water level is above s[2]
            fr0 <= 1'b0; // Set fr0 to 0
            fr1 <= 1'b0; // Set fr1 to 0
            fr2 <= 1'b0; // Set fr2 to 0
            dfr <= 1'b0; // Set dfr to 0
        end else if (s == 3'b000) begin
            // Water level is below s[0]
            fr0 <= 1'b1; // Set fr0 to 1
            fr1 <= 1'b1; // Set fr1 to 1
            fr2 <= 1'b1; // Set fr2 to 1
            dfr <= 1'b1; // Set dfr to 1
        end else if (s == 3'b011) begin
            // Water level is between s[2] and s[1]
            fr0 <= 1'b1; // Set fr0 to 1
            fr1 <= 1'b0; // Set fr1 to 0
            fr2 <= 1'b0; // Set fr2 to 0
            if (prev_s < s) begin
                dfr <= 1'b1; // Set dfr to 1 if prev_s is less than s
            end else begin
                dfr <= 1'b0; // Set dfr to 0 if prev_s is not less than s
            end
        end else if (s == 3'b001) begin
            // Water level is between s[1] and s[0]
            fr0 <= 1'b1; // Set fr0 to 1
            fr1 <= 1'b1; // Set fr1 to 1
            fr2 <= 1'b0; // Set fr2 to 0
            if (prev_s < s) begin
                dfr <= 1'b1; // Set dfr to 1 if prev_s is less than s
            end else begin
                dfr <= 1'b0; // Set dfr to 0 if prev_s is not less than s
            end
        end else if (s == 3'b010) begin
            // Water level is at s[1]
            fr0 <= 1'b1; // Set fr0 to 1
            fr1 <= 1'b0; // Set fr1 to 0
            fr2 <= 1'b0; // Set fr2 to 0
            if (prev_s < s) begin
                dfr <= 1'b1; // Set dfr to 1 if prev_s is less than s
            end else begin
                dfr <= 1'b0; // Set dfr to 0 if prev_s is not less than s
            end
        end else if (s == 3'b100) begin
            // Water level is at s[2]
            fr0 <= 1'b0; // Set fr0 to 0
            fr1 <= 1'b0; // Set fr1 to 0
            fr2 <= 1'b0; // Set fr2 to 0
            dfr <= 1'b0; // Set dfr to 0
        end
    end
end

endmodule