// Step 1: Define the module interface and parameters
module TopModule(
    input clk, 
    input reset, 
    input [7:0] in, 
    output reg [23:0] out_bytes, 
    output reg done
);

// Step 2: Determine the finite state machine (FSM) states
parameter IDLE = 2'd0;
parameter BYTE1 = 2'd1;
parameter BYTE2 = 2'd2;
parameter BYTE3 = 2'd3;

reg [1:0] state;
reg [1:0] next_state;

// Step 3: Implement the FSM logic
always @(posedge clk or posedge reset) begin
    // Step 5: Implement the reset logic
    if (reset) begin
        state <= IDLE;
        out_bytes <= 24'd0;
        done <= 1'b0;
    end else begin
        // Step 6: Implement the clock edge detection
        state <= next_state;
        if (next_state == BYTE3) begin
            // Step 7: Implement the output logic
            out_bytes <= {byte1, byte2, byte3};
            done <= 1'b1;
        end else begin
            out_bytes <= 24'd0;
            done <= 1'b0;
        end
    end
end

// Step 4: Implement the datapath logic
reg [7:0] byte1;
reg [7:0] byte2;
reg [7:0] byte3;

always @(*) begin
    next_state = state;
    case (state)
        IDLE: begin
            // Step 2: Determine the finite state machine (FSM) states
            if (in[3] == 1'b1) begin
                byte1 <= in;
                next_state = BYTE1;
            end
        end
        BYTE1: begin
            byte2 <= in;
            next_state = BYTE2;
        end
        BYTE2: begin
            byte3 <= in;
            next_state = BYTE3;
        end
        BYTE3: begin
            next_state = IDLE;
        end
    endcase
end

endmodule