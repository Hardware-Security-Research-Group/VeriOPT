module TopModule(
    input  clk,
    input  reset,
    input  in,
    output reg disc, // Fix: Changed output port type from wire to reg
    output reg flag, // Fix: Changed output port type from wire to reg
    output reg err  // Fix: Changed output port type from wire to reg
);

// Step 1: Define the module and parameters
parameter IDLE = 4'd0; // initial state
parameter ONE = 4'd1; // 1 bit of 1s
parameter TWO_TO_FIVE = 4'd2; // 2-5 bits of 1s
parameter SIX_OR_MORE = 4'd3; // 6 or more bits of 1s

// Step 2: Determine the state machine structure
reg [3:0] state;

// Step 3: Define the state transition logic
reg [2:0] consecutive_ones; // Register to keep track of consecutive 1s
always @(posedge clk or posedge reset) begin
    if (reset) begin // Step 5: Handle the reset condition
        state <= IDLE;
        consecutive_ones <= 3'd0;
    end else begin
        case (state)
            IDLE: begin
                if (in) begin
                    state <= ONE;
                    consecutive_ones <= 3'd1;
                end else begin
                    state <= IDLE;
                    consecutive_ones <= 3'd0;
                end
            end
            ONE: begin
                if (in) begin
                    state <= TWO_TO_FIVE;
                    consecutive_ones <= consecutive_ones + 1'd1;
                end else begin
                    state <= IDLE;
                    consecutive_ones <= 3'd0;
                end
            end
            TWO_TO_FIVE: begin
                if (in) begin
                    if (consecutive_ones == 3'd5) begin
                        state <= SIX_OR_MORE;
                        consecutive_ones <= consecutive_ones + 1'd1;
                    end else begin
                        consecutive_ones <= consecutive_ones + 1'd1;
                    end
                end else begin
                    if (consecutive_ones == 3'd5) begin
                        state <= IDLE;
                        disc <= 1'b1; // Set disc to 1 when 6 consecutive 1s are followed by a 0
                    end else begin
                        state <= IDLE;
                        consecutive_ones <= 3'd0;
                    end
                end
            end
            SIX_OR_MORE: begin
                if (in) begin
                    state <= SIX_OR_MORE;
                    consecutive_ones <= consecutive_ones + 1'd1;
                end else begin
                    state <= IDLE;
                    consecutive_ones <= 3'd0;
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(posedge clk) begin
    case (state)
        TWO_TO_FIVE: begin
            if (consecutive_ones == 3'd5) begin
                disc <= 1'b1; // Set disc to 1 when 6 consecutive 1s are detected
            end else begin
                disc <= 1'b0;
            end
        end
        SIX_OR_MORE: begin
            flag <= 1'b1; // Set flag to 1 when 7 or more consecutive 1s are detected
        end
        default: begin
            disc <= 1'b0;
            flag <= 1'b0;
        end
    endcase
end

// Step 6: Implement the error signal
always @(posedge clk) begin
    if (state == SIX_OR_MORE) begin
        if (consecutive_ones >= 3'd7) begin
            err <= 1'b1; // Set err to 1 when 7 or more consecutive 1s are detected
        end else begin
            err <= 1'b0;
        end
    end else begin
        err <= 1'b0;
    end
end

endmodule