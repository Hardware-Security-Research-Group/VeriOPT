module TopModule (
    input  wire clk,
    input  wire areset,
    input  wire bump_left,
    input  wire bump_right,
    output reg walk_left,
    output reg walk_right
);

// Step 2: Define state parameters
localparam WALK_LEFT  = 1'b0;
localparam WALK_RIGHT = 1'b1;

// Step 3: Declare a state register
reg current_state;

// Step 4 & 5: Asynchronous Reset Logic and State Transition Logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 4: Asynchronous reset to initialize state to WALK_LEFT
        current_state <= WALK_LEFT;
    end else begin
        // Step 5: State Transition Logic
        case (current_state)
            WALK_LEFT: begin
                if (bump_left) begin
                    current_state <= WALK_RIGHT; // Transition to WALK_RIGHT on bump_left
                end
            end
            WALK_RIGHT: begin
                if (bump_right) begin
                    current_state <= WALK_LEFT; // Transition to WALK_LEFT on bump_right
                end
            end
        endcase
    end
end

// Step 6: Output Logic
always @(*) begin
    case (current_state)
        WALK_LEFT: begin
            walk_left  = 1'b1;
            walk_right = 1'b0;
        end
        WALK_RIGHT: begin
            walk_left  = 1'b0;
            walk_right = 1'b1;
        end
    endcase
end

endmodule