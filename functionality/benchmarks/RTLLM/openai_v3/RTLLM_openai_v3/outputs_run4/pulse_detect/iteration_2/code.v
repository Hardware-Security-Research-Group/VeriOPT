`timescale 1ns/1ns

module pulse_detect (
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// State parameters
parameter s0 = 2'b00; // waiting for start of pulse
parameter s1 = 2'b01; // detected '0'
parameter s2 = 2'b10; // detected '01'
parameter s3 = 2'b11; // detected '010' - complete pulse

// State register
reg [1:0] state;

// State transition and output logic
always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        // Fix: Ensure reset condition sets state to s0 and data_out to 0
        state <= s0;
        data_out <= 0;
    end else begin
        case (state)
            s0: begin
                if (data_in == 0)
                    state <= s1;
                // Fix: Ensure data_out is set to 0 in state s0
                data_out <= 0;
            end
            s1: begin
                if (data_in == 1)
                    state <= s2;
                else
                    state <= s1; // stay in s1 if still '0'
                // Fix: Ensure data_out is set to 0 in state s1
                data_out <= 0;
            end
            s2: begin
                if (data_in == 0)
                    state <= s3;
                else
                    state <= s0; // reset to s0 if pattern breaks
                // Fix: Ensure data_out is set to 0 in state s2
                data_out <= 0;
            end
            s3: begin
                // Fix: Set data_out to 1 only for this state to indicate pulse detection
                data_out <= 1;
                // Fix: Immediately go back to s0 after outputting the pulse
                state <= s0;
            end
            default: begin
                // Fix: Default case to reset to initial state
                state <= s0;
                data_out <= 0;
            end
        endcase
    end
end

endmodule