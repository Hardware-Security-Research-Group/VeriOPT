module TopModule(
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

// Step 1: Define the states of the finite state machine
parameter WALK_LEFT = 2'd0;
parameter WALK_RIGHT = 2'd1;
parameter FALLING = 2'd2;
parameter DIGGING = 2'd3;
parameter SPLATTERED = 2'd4;

// Step 2: Determine the state transitions
reg [1:0] current_state;
reg [1:0] next_state;
reg [4:0] fall_counter;

// Step 3: Implement the state machine
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 6: Implement the reset logic
        current_state <= WALK_LEFT;
        fall_counter <= 5'd0;
    end else begin
        // Step 4: Implement the output logic
        case (current_state)
            WALK_LEFT: begin
                if (bump_left) begin
                    next_state <= WALK_RIGHT;
                end else if (bump_right) begin
                    next_state <= WALK_LEFT;
                end else if (dig && ground) begin
                    next_state <= DIGGING;
                end else if (!ground) begin
                    next_state <= FALLING;
                end else begin
                    next_state <= WALK_LEFT;
                end
            end
            WALK_RIGHT: begin
                if (bump_right) begin
                    next_state <= WALK_LEFT;
                end else if (bump_left) begin
                    next_state <= WALK_RIGHT;
                end else if (dig && ground) begin
                    next_state <= DIGGING;
                end else if (!ground) begin
                    next_state <= FALLING;
                end else begin
                    next_state <= WALK_RIGHT;
                end
            end
            FALLING: begin
                if (ground) begin
                    if (fall_counter > 5'd20) begin
                        next_state <= SPLATTERED;
                    end else begin
                        if (current_state == WALK_LEFT) begin
                            next_state <= WALK_LEFT;
                        end else begin
                            next_state <= WALK_RIGHT;
                        end
                    end
                end else begin
                    next_state <= FALLING;
                    fall_counter <= fall_counter + 1'd1;
                end
            end
            DIGGING: begin
                if (!ground) begin
                    next_state <= FALLING;
                end else begin
                    next_state <= DIGGING;
                end
            end
            SPLATTERED: begin
                next_state <= SPLATTERED;
            end
        endcase
        current_state <= next_state;
    end
end

// Step 5: Implement the splatter logic
always @(posedge clk) begin
    if (current_state == FALLING && ground && fall_counter > 5'd20) begin
        walk_left <= 1'd0;
        walk_right <= 1'd0;
        aaah <= 1'd0;
        digging <= 1'd0;
    end else begin
        case (current_state)
            WALK_LEFT: begin
                walk_left <= 1'd1;
                walk_right <= 1'd0;
                aaah <= 1'd0;
                digging <= 1'd0;
            end
            WALK_RIGHT: begin
                walk_left <= 1'd0;
                walk_right <= 1'd1;
                aaah <= 1'd0;
                digging <= 1'd0;
            end
            FALLING: begin
                walk_left <= 1'd0;
                walk_right <= 1'd0;
                aaah <= 1'd1;
                digging <= 1'd0;
            end
            DIGGING: begin
                walk_left <= 1'd0;
                walk_right <= 1'd0;
                aaah <= 1'd0;
                digging <= 1'd1;
            end
            SPLATTERED: begin
                walk_left <= 1'd0;
                walk_right <= 1'd0;
                aaah <= 1'd0;
                digging <= 1'd0;
            end
        endcase
    end
end

// Step 7: Combine the code
endmodule