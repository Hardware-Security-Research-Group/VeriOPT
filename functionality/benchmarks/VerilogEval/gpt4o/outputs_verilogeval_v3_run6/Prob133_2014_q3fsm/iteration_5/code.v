module TopModule (
    input clk,
    input reset,
    input s,
    input w,
    output reg z
);

// Parameter declarations for FSM states
parameter A = 1'b0, B = 1'b1;

// Register declarations
reg state;               // Current state of the FSM
reg [1:0] w_count;       // Counter for the number of '1's in input w
reg [1:0] cycle_count;   // Counter for the number of cycles in state B
reg set_z;               // Register to control the setting of z

// State transition and output logic
always @(posedge clk) begin
    if (reset) begin
        // Reset Logic: Initialize all registers
        state <= A;
        w_count <= 2'b00;
        cycle_count <= 2'b00;
        z <= 1'b0;
        set_z <= 1'b0;
    end else begin
        case (state)
            A: begin
                // State Transition Logic for State A
                if (s == 1'b1) begin
                    // Transition to state B when s = 1
                    state <= B;
                    // Reset counters for the new sequence
                    cycle_count <= 2'b00;
                    w_count <= 2'b00;
                    set_z <= 1'b0;
                end
                // Stay in state A if s == 0
            end
            B: begin
                // State Transition Logic for State B
                cycle_count <= cycle_count + 1'b1;
                if (w == 1'b1) begin
                    w_count <= w_count + 1'b1;
                end

                if (cycle_count == 2'b10) begin
                    // Fix: Ensure evaluation occurs after third cycle
                    // End of the three-cycle window
                    if (w_count == 2'b10) begin
                        set_z <= 1'b1; // Set z in the next cycle if there are exactly two '1's
                    end else begin
                        set_z <= 1'b0; // Otherwise, z should remain 0
                    end
                    // Reset counts for the next cycle window
                    cycle_count <= 2'b00;
                    w_count <= 2'b00;
                end else begin
                    set_z <= 1'b0; // Reset set_z to ensure z is set only for one cycle
                end
            end
        endcase
    end
end

// Separate always block for setting z to ensure it is synchronized
always @(posedge clk) begin
    if (reset) begin
        z <= 1'b0;
    end else begin
        z <= set_z;
    end
end

endmodule