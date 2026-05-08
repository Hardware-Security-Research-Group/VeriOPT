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

// Define parameters for states
parameter WL = 3'b000,  // Walking Left
          WR = 3'b001,  // Walking Right
          FL = 3'b010,  // Falling Left
          FR = 3'b011,  // Falling Right
          DL = 3'b100,  // Digging Left
          DR = 3'b101,  // Digging Right
          S  = 3'b110;  // Splattered

// Declare state register and output registers
reg [2:0] state, next_state;
reg [5:0] fall_counter;  // Increased to 6 bits for more cycles

// Implement state transition logic with asynchronous reset
always @(posedge clk or posedge areset) begin
    if (areset) begin
        // Fix: Reset logic - Initialize state and fall counter
        state <= WL;
        fall_counter <= 0;
    end else begin
        state <= next_state;
        
        // Fix: Fall counter logic - Increment only when in a falling state
        if (state == FL || state == FR) 
            fall_counter <= fall_counter + 1;
        else
            fall_counter <= 0;
    end
end

// Implement output logic and next state logic
always @(*) begin
    // Default outputs
    walk_left = 0;
    walk_right = 0;
    aaah = 0;
    digging = 0;
    next_state = state;  // Default next state is current state

    case (state)
        WL: begin
            walk_left = 1;  // Set walk_left output
            if (!ground)    // Fix: Prioritize falling
                next_state = FL;
            else if (dig)   // Fix: Prioritize digging over bump
                next_state = DL;
            else if (bump_left || bump_right)  // Fix: Change direction if any bump
                next_state = WR;
        end

        WR: begin
            walk_right = 1;  // Set walk_right output
            if (!ground)     // Fix: Prioritize falling
                next_state = FR;
            else if (dig)    // Fix: Prioritize digging over bump
                next_state = DR;
            else if (bump_right || bump_left) // Fix: Change direction if any bump
                next_state = WL;
        end

        FL: begin
            aaah = 1;  // Set aaah output for falling
            if (ground) begin
                if (fall_counter > 20)  // Fix: Check splatter condition
                    next_state = S;
                else
                    next_state = WL; // Resume walking left if not splattered
            end
        end

        FR: begin
            aaah = 1;  // Set aaah output for falling
            if (ground) begin
                if (fall_counter > 20)  // Fix: Check splatter condition
                    next_state = S;
                else
                    next_state = WR; // Resume walking right if not splattered
            end
        end

        DL: begin
            digging = 1;   // Set digging output
            walk_left = 1; // Maintain walk_left output
            if (!ground)   // Fix: If ground disappears, start falling
                next_state = FL;
        end

        DR: begin
            digging = 1;    // Set digging output
            walk_right = 1; // Maintain walk_right output
            if (!ground)    // Fix: If ground disappears, start falling
                next_state = FR;
        end

        S: begin
            // All outputs remain 0 in splattered state
        end

        default: begin
            next_state = WL;  // Default state is Walking Left
        end
    endcase
end

endmodule