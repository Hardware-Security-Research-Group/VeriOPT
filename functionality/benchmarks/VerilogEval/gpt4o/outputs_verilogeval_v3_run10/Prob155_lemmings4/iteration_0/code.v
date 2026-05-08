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

// Step 2: Define parameters for states
parameter WL = 3'b000,  // Walking Left
          WR = 3'b001,  // Walking Right
          FL = 3'b010,  // Falling Left
          FR = 3'b011,  // Falling Right
          DL = 3'b100,  // Digging Left
          DR = 3'b101,  // Digging Right
          S  = 3'b110;  // Splattered

// Step 3: Declare state register and output registers
reg [2:0] state, next_state;
reg [4:0] fall_counter;

// Step 4: Implement state transition logic
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Step 7: Implement reset logic
        state <= WL;
        fall_counter <= 0;
    end else begin
        state <= next_state;
        // Step 6: Implement fall counter logic
        if (aaah) 
            fall_counter <= fall_counter + 1;
        else
            fall_counter <= 0;
    end
end

// Step 5: Implement output logic and next state logic
always @(*) begin
    // Default outputs
    walk_left = 0;
    walk_right = 0;
    aaah = 0;
    digging = 0;
    next_state = state;

    case (state)
        WL: begin
            walk_left = 1;
            if (!ground)
                next_state = FL;
            else if (dig)
                next_state = DL;
            else if (bump_left)
                next_state = WR;
        end

        WR: begin
            walk_right = 1;
            if (!ground)
                next_state = FR;
            else if (dig)
                next_state = DR;
            else if (bump_right)
                next_state = WL;
        end

        FL: begin
            aaah = 1;
            if (ground) begin
                if (fall_counter > 20)
                    next_state = S;
                else
                    next_state = WL; 
            end
        end

        FR: begin
            aaah = 1;
            if (ground) begin
                if (fall_counter > 20)
                    next_state = S;
                else
                    next_state = WR; 
            end
        end

        DL: begin
            digging = 1;
            walk_left = 1;
            if (!ground)
                next_state = FL;
        end

        DR: begin
            digging = 1;
            walk_right = 1;
            if (!ground)
                next_state = FR;
        end

        S: begin
            // All outputs are 0
        end

        default: begin
            next_state = WL;  // Default state
        end
    endcase
end

endmodule