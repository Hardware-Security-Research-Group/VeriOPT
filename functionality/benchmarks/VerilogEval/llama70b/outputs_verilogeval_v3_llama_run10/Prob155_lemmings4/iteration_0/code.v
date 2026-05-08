module TopModule(
    input  clk,
    input  areset,
    input  bump_left,
    input  bump_right,
    input  ground,
    input  dig,
    output reg walk_left,
    output reg walk_right,
    output reg aaah,
    output reg digging
);

// **Step 1: Define the states of the finite state machine**
parameter WALK_LEFT = 2'b00;
parameter WALK_RIGHT = 2'b01;
parameter FALLING = 2'b10;
parameter DIGGING = 2'b11;
parameter SPLATTERED = 2'b100;

reg [1:0] state;
reg [5:0] fall_count;

// **Step 2: Determine the state transitions**
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // **Step 5: Implement the reset logic**
        state <= WALK_LEFT;
        fall_count <= 6'd0;
    end else begin
        case (state)
            WALK_LEFT: begin
                if (!ground) begin
                    state <= FALLING;
                end else if (dig) begin
                    state <= DIGGING;
                end else if (bump_left) begin
                    state <= WALK_RIGHT;
                end
            end
            WALK_RIGHT: begin
                if (!ground) begin
                    state <= FALLING;
                end else if (dig) begin
                    state <= DIGGING;
                end else if (bump_right) begin
                    state <= WALK_LEFT;
                end
            end
            FALLING: begin
                if (ground) begin
                    if (fall_count > 20) begin
                        state <= SPLATTERED;
                    end else begin
                        if (state == FALLING) begin
                            state <= WALK_LEFT;
                        end else begin
                            state <= WALK_RIGHT;
                        end
                    end
                end else begin
                    fall_count <= fall_count + 1;
                end
            end
            DIGGING: begin
                if (!ground) begin
                    state <= FALLING;
                end else begin
                    state <= WALK_LEFT;
                end
            end
            SPLATTERED: begin
                state <= SPLATTERED;
            end
        endcase
    end
end

// **Step 3: Implement the state machine**
always @(posedge clk) begin
    case (state)
        WALK_LEFT: begin
            walk_left <= 1'b1;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
        WALK_RIGHT: begin
            walk_left <= 1'b0;
            walk_right <= 1'b1;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
        FALLING: begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b1;
            digging <= 1'b0;
        end
        DIGGING: begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b1;
        end
        SPLATTERED: begin
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
    endcase
end

// **Step 4: Implement the output logic**
// Implemented in the state machine above

// **Step 6: Implement the counter for falling**
// Implemented in the state machine above

endmodule