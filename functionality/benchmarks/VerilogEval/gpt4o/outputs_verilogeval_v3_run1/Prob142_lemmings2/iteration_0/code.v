module TopModule (
    input wire clk,
    input wire areset,
    input wire bump_left,
    input wire bump_right,
    input wire ground,
    output reg walk_left,
    output reg walk_right,
    output reg aaah
);

    // State Declaration
    parameter LEFT = 2'b00;
    parameter RIGHT = 2'b01;
    parameter FALLING_LEFT = 2'b10;
    parameter FALLING_RIGHT = 2'b11;

    // State Register
    reg [1:0] state;

    // State Transition Logic
    always_ff @(posedge clk or posedge areset) begin
        if (areset) begin
            // Reset logic: Set state to LEFT
            state <= LEFT;
        end else begin
            case (state)
                LEFT: begin
                    if (!ground)
                        state <= FALLING_LEFT; // Falling while walking left
                    else if (bump_left)
                        state <= RIGHT; // Bumped left, so walk right
                end
                RIGHT: begin
                    if (!ground)
                        state <= FALLING_RIGHT; // Falling while walking right
                    else if (bump_right)
                        state <= LEFT; // Bumped right, so walk left
                end
                FALLING_LEFT: begin
                    if (ground)
                        state <= LEFT; // Ground reappears, resume walking left
                end
                FALLING_RIGHT: begin
                    if (ground)
                        state <= RIGHT; // Ground reappears, resume walking right
                end
            endcase
        end
    end

    // Output Logic
    always_comb begin
        // Default outputs
        walk_left = 0;
        walk_right = 0;
        aaah = 0;

        case (state)
            LEFT: walk_left = 1;
            RIGHT: walk_right = 1;
            FALLING_LEFT, FALLING_RIGHT: aaah = 1;
        endcase
    end

endmodule