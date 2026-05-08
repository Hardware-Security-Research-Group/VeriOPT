module TopModule (
    input clk,
    input reset,
    input [7:0] in,
    output reg [23:0] out_bytes,
    output reg done
);

    // Step 2: Define State Machine States
    typedef enum reg [1:0] {
        IDLE  = 2'b00,
        BYTE1 = 2'b01,
        BYTE2 = 2'b10,
        BYTE3 = 2'b11
    } state_t;
    
    // Step 3: Declare Registers
    reg [1:0] state;
    reg [7:0] byte1, byte2, byte3;

    // Step 4: Implement the FSM Logic
    always @(posedge clk) begin
        // Step 5: Reset Logic
        if (reset) begin
            state    <= IDLE;
            done     <= 0;
            byte1    <= 8'd0;
            byte2    <= 8'd0;
            byte3    <= 8'd0;
            out_bytes <= 24'd0;
        end else begin
            case (state)
                // Step 6: State Transitions and Byte Storage
                IDLE: begin
                    done <= 0;
                    if (in[3] == 1) begin
                        state <= BYTE1;
                        byte1 <= in;
                    end
                end

                BYTE1: begin
                    state <= BYTE2;
                    byte2 <= in;
                end

                BYTE2: begin
                    state <= BYTE3;
                    byte3 <= in;
                end

                BYTE3: begin
                    state <= IDLE;
                    // Step 8: Handle `done` Signal
                    done <= 1;
                    // Step 7: Output Logic
                    out_bytes <= {byte1, byte2, byte3};
                end
            endcase
        end
    end

endmodule