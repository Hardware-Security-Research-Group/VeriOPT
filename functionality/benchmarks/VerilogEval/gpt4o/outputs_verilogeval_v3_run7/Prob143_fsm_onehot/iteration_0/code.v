module TopModule(
    input in,
    input [9:0] state,
    output reg [9:0] next_state,
    output reg out1,
    output reg out2
);

    // Step 2: Define State Parameters
    parameter S0 = 10'b0000000001;
    parameter S1 = 10'b0000000010;
    parameter S2 = 10'b0000000100;
    parameter S3 = 10'b0000001000;
    parameter S4 = 10'b0000010000;
    parameter S5 = 10'b0000100000;
    parameter S6 = 10'b0001000000;
    parameter S7 = 10'b0010000000;
    parameter S8 = 10'b0100000000;
    parameter S9 = 10'b1000000000;

    // Step 3: Initialize Outputs
    always @(*) begin
        out1 = 0;
        out2 = 0;
        next_state = 10'b0000000000; // Initialize next_state

        // Step 4: Implement State Transition Logic
        case (state)
            S0: begin
                if (in) begin
                    next_state = S1;
                end else begin
                    next_state = S0;
                end
            end
            S1: begin
                if (in) begin
                    next_state = S2;
                end else begin
                    next_state = S0;
                end
            end
            S2: begin
                if (in) begin
                    next_state = S3;
                end else begin
                    next_state = S0;
                end
            end
            S3: begin
                if (in) begin
                    next_state = S4;
                end else begin
                    next_state = S0;
                end
            end
            S4: begin
                if (in) begin
                    next_state = S5;
                end else begin
                    next_state = S0;
                end
            end
            S5: begin
                if (in) begin
                    next_state = S6;
                end else begin
                    next_state = S8;
                end
            end
            S6: begin
                if (in) begin
                    next_state = S7;
                end else begin
                    next_state = S9;
                end
            end
            S7: begin
                out2 = 1; // Output logic for S7
                if (in) begin
                    next_state = S7;
                end else begin
                    next_state = S0;
                end
            end
            S8: begin
                out1 = 1; // Output logic for S8
                if (in) begin
                    next_state = S1;
                end else begin
                    next_state = S0;
                end
            end
            S9: begin
                out1 = 1; // Output logic for S9
                out2 = 1; // Output logic for S9
                if (in) begin
                    next_state = S1;
                end else begin
                    next_state = S0;
                end
            end
            default: begin
                next_state = 10'b0000000000; // Default next_state
            end
        endcase
    end

endmodule