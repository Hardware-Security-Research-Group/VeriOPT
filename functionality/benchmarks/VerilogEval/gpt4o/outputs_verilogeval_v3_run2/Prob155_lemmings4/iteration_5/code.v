module TopModule (
    input clk,
    input areset,
    input bump_left,
    input bump_right,
    input ground,
    input dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);

    // Define state parameters
    parameter WALK_LEFT = 3'd0;
    parameter WALK_RIGHT = 3'd1;
    parameter FALL_LEFT = 3'd2;
    parameter FALL_RIGHT = 3'd3;
    parameter DIG_LEFT = 3'd4;
    parameter DIG_RIGHT = 3'd5;
    parameter SPLATTERED = 3'd6;

    // Declare state and counter registers
    reg [2:0] state;
    reg [4:0] fall_counter;

    // Implement asynchronous reset logic
    always @(posedge clk or posedge areset) begin
        if (areset) begin
            // On reset, initialize to WALK_LEFT and reset fall_counter
            state <= WALK_LEFT;
            fall_counter <= 5'd0;
        end else begin
            case (state)
                WALK_LEFT: begin
                    if (!ground) begin
                        // Transition to FALL_LEFT if ground is 0
                        state <= FALL_LEFT;
                        fall_counter <= 5'd0;
                    end else if (dig) begin
                        // Transition to DIG_LEFT if dig signal is 1 and ground is 1
                        state <= DIG_LEFT;
                    end else if (bump_left || bump_right) begin
                        // Correct handling of bump signals: Transition to WALK_RIGHT
                        state <= WALK_RIGHT;
                    end
                end
                WALK_RIGHT: begin
                    if (!ground) begin
                        // Transition to FALL_RIGHT if ground is 0
                        state <= FALL_RIGHT;
                        fall_counter <= 5'd0;
                    end else if (dig) begin
                        // Transition to DIG_RIGHT if dig signal is 1 and ground is 1
                        state <= DIG_RIGHT;
                    end else if (bump_left || bump_right) begin
                        // Correct handling of bump signals: Transition to WALK_LEFT
                        state <= WALK_LEFT;
                    end
                end
                FALL_LEFT: begin
                    if (ground) begin
                        if (fall_counter > 5'd20) begin
                            // Transition to SPLATTERED if fall_counter exceeds 20
                            state <= SPLATTERED;
                        end else begin
                            // Resume walking left when ground returns
                            state <= WALK_LEFT;
                        end
                    end else begin
                        // Increment fall_counter while falling
                        fall_counter <= fall_counter + 1;
                    end
                end
                FALL_RIGHT: begin
                    if (ground) begin
                        if (fall_counter > 5'd20) begin
                            // Transition to SPLATTERED if fall_counter exceeds 20
                            state <= SPLATTERED;
                        end else begin
                            // Resume walking right when ground returns
                            state <= WALK_RIGHT;
                        end
                    end else begin
                        // Increment fall_counter while falling
                        fall_counter <= fall_counter + 1;
                    end
                end
                DIG_LEFT: begin
                    if (!ground) begin
                        // Transition to FALL_LEFT if ground disappears
                        state <= FALL_LEFT;
                        fall_counter <= 5'd0;
                    end
                end
                DIG_RIGHT: begin
                    if (!ground) begin
                        // Transition to FALL_RIGHT if ground disappears
                        state <= FALL_RIGHT;
                        fall_counter <= 5'd0;
                    end
                end
                SPLATTERED: begin
                    // Remain in SPLATTERED state indefinitely
                    state <= SPLATTERED;
                end
            endcase
        end
    end

    // Output logic based on the state
    always @(*) begin
        // Default outputs
        walk_left = 1'b0;
        walk_right = 1'b0;
        aaah = 1'b0;
        digging = 1'b0;

        case (state)
            WALK_LEFT: walk_left = 1'b1;
            WALK_RIGHT: walk_right = 1'b1;
            FALL_LEFT, FALL_RIGHT: aaah = 1'b1;
            DIG_LEFT: digging = 1'b1;
            DIG_RIGHT: digging = 1'b1;
            SPLATTERED: begin
                // All outputs remain 0 in SPLATTERED state
            end
        endcase
    end

endmodule