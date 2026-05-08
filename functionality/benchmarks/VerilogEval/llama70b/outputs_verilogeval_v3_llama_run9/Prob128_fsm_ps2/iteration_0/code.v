module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output reg done
);

// step2: Define the states of the FSM and the registers
parameter idle = 2'b00;
parameter byte1 = 2'b01;
parameter byte2 = 2'b10;
parameter byte3 = 2'b11;

reg [1:0] state; // current state of the FSM
reg [1:0] byte_count; // count the number of bytes received in a message

// step3: Implement the FSM logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // step4: Implement the reset logic
        state <= idle;
        byte_count <= 2'b00;
        done <= 1'b0;
    end else begin
        case (state)
            idle: begin
                // check if the input byte has in[3]=1
                if (in[3] == 1'b1) begin
                    state <= byte1;
                    byte_count <= 2'b01;
                end else begin
                    state <= idle;
                    byte_count <= 2'b00;
                end
            end
            byte1: begin
                // increment the byte count and transition to byte2 state
                state <= byte2;
                byte_count <= 2'b10;
            end
            byte2: begin
                // increment the byte count and transition to byte3 state
                state <= byte3;
                byte_count <= 2'b11;
            end
            byte3: begin
                // signal done and transition back to idle state
                done <= 1'b1;
                state <= idle;
                byte_count <= 2'b00;
            end
        endcase
    end
end

// step5: Implement the output logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        done <= 1'b0;
    end else if (state == byte3) begin
        // set the done signal to 1 when the FSM is in the byte3 state
        done <= 1'b1;
    end else begin
        done <= 1'b0;
    end
end

endmodule