module TopModule (
    input clk,
    input reset,
    output reg shift_ena
);

    // Parameters for state declaration
    parameter IDLE  = 1'b0;
    parameter SHIFT = 1'b1;

    // Register Declarations
    reg state; // Register to keep track of the current state
    reg [2:0] shift_counter; // 3-bit register to count the number of enabled shift cycles

    // Sequential Logic for FSM
    always @(posedge clk) begin
        if (reset) begin
            // Synchronous Reset Logic
            // Step 4a: When reset is asserted, initialize shift_ena to 1 and shift_counter to 0
            shift_ena <= 1'b1;
            shift_counter <= 3'd0;
            state <= SHIFT; // Transition to SHIFT state
        end else begin
            case (state)
                IDLE: begin
                    // Step 4d: In IDLE state, ensure shift_ena remains 0
                    shift_ena <= 1'b0;
                end

                SHIFT: begin
                    // Step 4b: In SHIFT state, increment the shift_counter each cycle
                    if (shift_counter < 3'd3) begin
                        shift_counter <= shift_counter + 1'd1;
                        shift_ena <= 1'b1; // Keep enabling shift
                    end else begin
                        // Step 4c: Once shift_counter reaches 4, set shift_ena to 0 and transition to IDLE
                        shift_ena <= 1'b0;
                        state <= IDLE;
                    end
                end
            endcase
        end
    end

endmodule