module TopModule(
    input  clk,
    input  areset,
    input  j,
    input  k,
    output reg out
);

// step2: Define the states of the Moore state machine as parameters: OFF and ON
parameter OFF = 1'b0;
parameter ON = 1'b1;

// step3: Define a register state to keep track of the current state
reg state;

// step4: Implement the state transition logic using an always block sensitive to the positive edge of the clock signal clk and the asynchronous reset signal areset
always @(posedge clk or posedge areset) begin
    // step4a: If areset is high, reset the state to OFF
    if (areset) begin
        state <= OFF;
    end
    // step4b: Otherwise, implement the state transitions according to the diagram
    else begin
        case (state)
            // step4b: If the current state is OFF and j is 0, stay in the OFF state
            OFF: begin
                if (j) begin
                    // step4b: If the current state is OFF and j is 1, transition to the ON state
                    state <= ON;
                end else begin
                    state <= OFF;
                end
            end
            // step4b: If the current state is ON and k is 0, stay in the ON state
            ON: begin
                if (k) begin
                    // step4b: If the current state is ON and k is 1, transition to the OFF state
                    state <= OFF;
                end else begin
                    state <= ON;
                end
            end
        endcase
    end
end

// step5: Implement the output logic using a continuous assignment
// step5a: If the current state is OFF, set the output out to 0
// step5b: If the current state is ON, set the output out to 1
always @(*) begin
    case (state)
        OFF: out = 1'b0;
        ON: out = 1'b1;
    endcase
end

endmodule