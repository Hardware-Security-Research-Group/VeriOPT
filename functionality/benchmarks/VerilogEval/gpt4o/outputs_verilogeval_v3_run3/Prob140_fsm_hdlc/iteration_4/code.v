module TopModule (
    input clk,
    input reset,
    input in,
    output reg disc,
    output reg flag,
    output reg err
);

// Parameters for FSM states
parameter IDLE = 3'b000;
parameter ONE = 3'b001;
parameter TWO = 3'b010;
parameter THREE = 3'b011;
parameter FOUR = 3'b100;
parameter FIVE = 3'b101;
parameter SIX = 3'b110;
parameter SEVEN_OR_MORE = 3'b111;

// Registers for current state
reg [2:0] state;

// Counter to track consecutive '1's
reg [2:0] one_count;

// State Transition and Counter Logic
always @(posedge clk) begin
    if (reset) begin
        // Synchronous Reset
        state <= IDLE;
        one_count <= 3'b000; // Reset the counter
    end else begin
        case (state)
            IDLE: begin
                if (in) begin
                    state <= ONE;
                    one_count <= 3'b001; // Start counting '1's
                end else begin
                    one_count <= 3'b000;
                end
            end
            ONE: begin
                if (in) begin
                    state <= TWO;
                    one_count <= one_count + 1;
                end else begin
                    state <= IDLE;
                    one_count <= 3'b000;
                end
            end
            TWO: begin
                if (in) begin
                    state <= THREE;
                    one_count <= one_count + 1;
                end else begin
                    state <= IDLE;
                    one_count <= 3'b000;
                end
            end
            THREE: begin
                if (in) begin
                    state <= FOUR;
                    one_count <= one_count + 1;
                end else begin
                    state <= IDLE;
                    one_count <= 3'b000;
                end
            end
            FOUR: begin
                if (in) begin
                    state <= FIVE;
                    one_count <= one_count + 1;
                end else begin
                    state <= IDLE;
                    one_count <= 3'b000;
                end
            end
            FIVE: begin
                if (in) begin
                    state <= SIX;
                    one_count <= one_count + 1;
                end else begin
                    state <= IDLE;
                    one_count <= 3'b000;
                end
            end
            SIX: begin
                if (in) begin
                    state <= SEVEN_OR_MORE;
                    one_count <= one_count + 1; // Count reaches seven
                end else begin
                    state <= IDLE;
                    one_count <= 3'b000;
                end
            end
            SEVEN_OR_MORE: begin
                if (!in) begin
                    state <= IDLE;
                    one_count <= 3'b000;
                end
                // Stay in this state if continuous '1's are detected
            end
        endcase
    end
end

// Output Logic
always @(posedge clk) begin
    if (reset) begin
        disc <= 0;
        flag <= 0;
        err <= 0;
    end else begin
        case (state)
            FIVE: begin
                if (!in) disc <= 1;
                else disc <= 0;
            end
            SIX: begin
                if (!in) flag <= 1;
                else flag <= 0;
            end
            SEVEN_OR_MORE: begin
                err <= 1; // Ensure err is asserted when in SEVEN_OR_MORE state
            end
            default: begin
                disc <= 0;
                flag <= 0;
                err <= 0;
            end
        endcase
    end
end

endmodule