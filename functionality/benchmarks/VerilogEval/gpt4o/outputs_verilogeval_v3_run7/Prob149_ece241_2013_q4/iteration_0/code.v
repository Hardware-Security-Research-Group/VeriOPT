module TopModule(
    input clk,
    input reset,
    input [2:0] s,
    output reg fr2,
    output reg fr1,
    output reg fr0,
    output reg dfr
);

    // Step 2: State Definitions
    localparam ABOVE_S2 = 2'b00;
    localparam BETWEEN_S2_S1 = 2'b01;
    localparam BETWEEN_S1_S0 = 2'b10;
    localparam BELOW_S0 = 2'b11;

    // Step 3: Registers for State and Previous Sensor
    reg [1:0] current_state;
    reg [2:0] previous_sensors;

    // Step 4: State Machine Implementation
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            // Step 6: Reset Logic
            // Reset to state equivalent to no sensors asserted
            current_state <= BELOW_S0;
            previous_sensors <= 3'b000;
            fr2 <= 1;
            fr1 <= 1;
            fr0 <= 1;
            dfr <= 1;
        end else begin
            // Update previous sensors
            previous_sensors <= s;

            // State transitions based on sensor inputs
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

            // Step 5: Flow Rate Control Logic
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
                    dfr <= (previous_sensors < s) ? 1 : 0;
                end
                BETWEEN_S1_S0: begin
                    fr2 <= 0;
                    fr1 <= 1;
                    fr0 <= 1;
                    dfr <= (previous_sensors < s) ? 1 : 0;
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