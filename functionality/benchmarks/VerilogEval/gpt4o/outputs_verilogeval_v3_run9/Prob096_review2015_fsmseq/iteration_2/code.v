module TopModule (
    input clk,
    input reset,
    input data,
    output reg start_shifting
);

    // Parameters for state encoding
    parameter IDLE  = 3'b000;
    parameter S1    = 3'b001;
    parameter S2    = 3'b010;
    parameter S3    = 3'b011;
    parameter FOUND = 3'b100;

    // State registers
    reg [2:0] state, next_state;

    // Step 4: State Transition Logic (Combinational Logic)
    always @(*) begin
        case (state)
            IDLE: begin
                if (data == 1)
                    next_state = S1;
                else
                    next_state = IDLE;
            end
            S1: begin
                if (data == 1)
                    next_state = S2;
                else
                    next_state = IDLE;
            end
            S2: begin
                if (data == 0)
                    next_state = S3;
                else
                    next_state = IDLE;
            end
            S3: begin
                if (data == 1)
                    next_state = FOUND;
                else
                    next_state = IDLE;
            end
            FOUND: begin
                next_state = FOUND; // Remain in FOUND state
            end
            default: begin
                next_state = IDLE;
            end
        endcase
    end

    // Step 5: State Register Update (Sequential Logic)
    // Fix: Ensure synchronous reset by removing posedge reset from sensitivity list
    always @(posedge clk) begin
        if (reset) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end

    // Step 6: Output Logic
    // Fix: Ensure start_shifting updates only on posedge clk
    always @(posedge clk) begin
        if (reset) begin
            start_shifting <= 0;
        end else if (state == FOUND) begin
            start_shifting <= 1;
        end
    end

endmodule