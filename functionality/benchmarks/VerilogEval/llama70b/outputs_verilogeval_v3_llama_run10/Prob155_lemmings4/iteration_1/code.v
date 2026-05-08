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
        // Synchronize the areset signal with the clk signal
        state <= WALK_LEFT;
        fall_count <= 6'd0;
    end else begin
        case (state)
            WALK_LEFT: begin
                // Correctly implement the transitions from WALK_LEFT state
                if (!ground) begin
                    state <= FALLING;
                end else if (dig) begin
                    state <= DIGGING;
                end else if (bump_left) begin
                    state <= WALK_RIGHT;
                end
            end
            WALK_RIGHT: begin
                // Correctly implement the transitions from WALK_RIGHT state
                if (!ground) begin
                    state <= FALLING;
                end else if (dig) begin
                    state <= DIGGING;
                end else if (bump_right) begin
                    state <= WALK_LEFT;
                end
            end
            FALLING: begin
                // Correctly implement the transitions from FALLING state
                if (ground) begin
                    if (fall_count > 20) begin
                        state <= SPLATTERED;
                    end else begin
                        // Correctly implement the transition from FALLING to WALK_LEFT
                        state <= WALK_LEFT;
                    end
                end else begin
                    // Correctly implement the increment of fall_count
                    fall_count <= fall_count + 1;
                end
            end
            DIGGING: begin
                // Correctly implement the transitions from DIGGING state
                if (!ground) begin
                    state <= FALLING;
                end else begin
                    // Correctly implement the transition from DIGGING to WALK_LEFT
                    state <= WALK_LEFT;
                end
            end
            SPLATTERED: begin
                // Correctly implement the SPLATTERED state
                state <= SPLATTERED;
            end
        endcase
    end
end

// **Step 3: Implement the state machine**
always @(posedge clk) begin
    case (state)
        WALK_LEFT: begin
            // Correctly implement the output logic for WALK_LEFT state
            walk_left <= 1'b1;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
        WALK_RIGHT: begin
            // Correctly implement the output logic for WALK_RIGHT state
            walk_left <= 1'b0;
            walk_right <= 1'b1;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
        FALLING: begin
            // Correctly implement the output logic for FALLING state
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            // Synchronize the aaah output with the state machine
            aaah <= ground ? 1'b0 : 1'b1;
            digging <= 1'b0;
        end
        DIGGING: begin
            // Correctly implement the output logic for DIGGING state
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            // Synchronize the digging output with the state machine
            digging <= dig ? 1'b1 : 1'b0;
        end
        SPLATTERED: begin
            // Correctly implement the output logic for SPLATTERED state
            walk_left <= 1'b0;
            walk_right <= 1'b0;
            aaah <= 1'b0;
            digging <= 1'b0;
        end
    endcase
end

endmodule