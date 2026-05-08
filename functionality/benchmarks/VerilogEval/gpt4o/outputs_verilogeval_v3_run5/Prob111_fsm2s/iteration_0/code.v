module TopModule (
    input clk,
    input reset,
    input j,
    input k,
    output reg out
);

// Step 1: Define state parameters
parameter OFF = 1'b0;
parameter ON = 1'b1;

// Step 2: Declare state registers
reg current_state;
reg next_state;

// Step 3: Sequential logic for state transition
always @(posedge clk) begin
    if (reset) begin
        // Synchronous reset to state OFF
        current_state <= OFF;
    end else begin
        // Update current state with next state
        current_state <= next_state;
    end
end

// Step 4: Combinational logic for state transition
always @(*) begin
    case (current_state)
        OFF: begin
            // OFF (out=0) --j=0--> OFF
            // OFF (out=0) --j=1--> ON
            if (j == 1'b1) begin
                next_state = ON;
            end else begin
                next_state = OFF;
            end
        end
        ON: begin
            // ON (out=1) --k=0--> ON
            // ON (out=1) --k=1--> OFF
            if (k == 1'b1) begin
                next_state = OFF;
            end else begin
                next_state = ON;
            end
        end
        default: begin
            // Default case to handle unexpected states
            next_state = OFF;
        end
    endcase
end

// Step 5: Output logic
always @(*) begin
    case (current_state)
        OFF: out = 1'b0;
        ON: out = 1'b1;
        default: out = 1'b0;
    endcase
end

endmodule