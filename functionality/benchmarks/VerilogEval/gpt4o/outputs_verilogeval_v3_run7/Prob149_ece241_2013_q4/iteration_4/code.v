module TopModule(
    input clk,
    input reset,
    input [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

    // State Definitions
    localparam ABOVE_S2 = 2'b00;
    localparam BETWEEN_S2_S1 = 2'b01;
    localparam BETWEEN_S1_S0 = 2'b10;
    localparam BELOW_S0 = 2'b11;

    // Registers for State and Previous Sensor
    reg [1:0] current_state;
    reg [2:0] previous_sensors;

    // State Machine Implementation with Synchronous Reset
    always @(posedge clk) begin
        if (reset) begin
            // Fix: Implementing synchronous reset logic
            // Reset to state equivalent to no sensors asserted, and assert all outputs
            current_state <= BELOW_S0;
            previous_sensors <= 3'b000;
            fr2 <= 1;
            fr1 <= 1;
            fr0 <= 1;
            dfr <= 1;
        end else begin
            // Update previous sensors
            previous_sensors <= s;

            // Fix: Ensure correct state transitions based on sensor inputs
            case (current_state)
                ABOVE_S2: begin
                    if (s == 3'b011) current_state <= BETWEEN_S2_S1;
                    else if (s == 3'b001) current_state <= BETWEEN_S1_S0;
                    else if (s == 3'b000) current_state <= BELOW_S0;
                end
                BETWEEN_S2_S1: begin
                    if (s == 3'b111) current_state <= ABOVE_S2;
                    else if (s == 3'b001) current_state <= BETWEEN_S1_S0;
                    else if (s == 3'b000) current_state <= BELOW_S0;
                end
                BETWEEN_S1_S0: begin
                    if (s == 3'b111) current_state <= ABOVE_S2;
                    else if (s == 3'b011) current_state <= BETWEEN_S2_S1;
                    else if (s == 3'b000) current_state <= BELOW_S0;
                end
                BELOW_S0: begin
                    if (s == 3'b111) current_state <= ABOVE_S2;
                    else if (s == 3'b011) current_state <= BETWEEN_S2_S1;
                    else if (s == 3'b001) current_state <= BETWEEN_S1_S0;
                end
            endcase

            // Fix: Adjust flow rate control logic to match requirements
            case (current_state)
                ABOVE_S2: begin
                    fr2 <= 0;
                    fr1 <= 0;
                    fr0 <= 0;
                    dfr <= 0;
                end
                BETWEEN_S2_S1: begin
                    fr2 <= 0;
                    fr1 <= 0;
                    fr0 <= 1;
                    dfr <= (previous_sensors == 3'b010 || previous_sensors == 3'b000) ? 1 : 0; // Adjusted condition for dfr
                end
                BETWEEN_S1_S0: begin
                    fr2 <= 0;
                    fr1 <= 1;
                    fr0 <= 1;
                    dfr <= (previous_sensors == 3'b000) ? 1 : 0; // Adjusted condition for dfr
                end
                BELOW_S0: begin
                    fr2 <= 1;
                    fr1 <= 1;
                    fr0 <= 1;
                    dfr <= 0;
                end
            endcase
        end
    end

endmodule