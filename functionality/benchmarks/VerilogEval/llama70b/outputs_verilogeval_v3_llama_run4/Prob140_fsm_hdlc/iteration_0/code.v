module TopModule(
    input  clk,
    input  reset,
    input  in,
    output disc,
    output flag,
    output err
);

// Step 1: Define the module and parameters
parameter IDLE = 4'd0; // initial state
parameter ONE = 4'd1; // 1 bit of 1s
parameter TWO_TO_FIVE = 4'd2; // 2-5 bits of 1s
parameter SIX_OR_MORE = 4'd3; // 6 or more bits of 1s

// Step 2: Determine the state machine structure
reg [3:0] state;

// Step 3: Define the state transition logic
always @(posedge clk or posedge reset) begin
    if (reset) begin // Step 5: Handle the reset condition
        state <= IDLE;
    end else begin
        case (state)
            IDLE: begin
                if (in) begin
                    state <= ONE;
                end else begin
                    state <= IDLE;
                end
            end
            ONE: begin
                if (in) begin
                    state <= TWO_TO_FIVE;
                end else begin
                    state <= IDLE;
                end
            end
            TWO_TO_FIVE: begin
                if (in) begin
                    if (state == 4'd2) begin
                        state <= TWO_TO_FIVE + 1;
                    end else if (state == 4'd6) begin
                        state <= SIX_OR_MORE;
                    end else begin
                        state <= TWO_TO_FIVE + 1;
                    end
                end else begin
                    state <= IDLE;
                end
            end
            SIX_OR_MORE: begin
                if (in) begin
                    state <= SIX_OR_MORE;
                end else begin
                    state <= IDLE;
                end
            end
        endcase
    end
end

// Step 4: Implement the output logic
always @(posedge clk) begin
    case (state)
        TWO_TO_FIVE: begin
            if (state == 4'd6) begin
                disc <= 1'b1;
            end else begin
                disc <= 1'b0;
            end
        end
        SIX_OR_MORE: begin
            flag <= 1'b1;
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
        err <= 1'b1;
    end else begin
        err <= 1'b0;
    end
end

endmodule