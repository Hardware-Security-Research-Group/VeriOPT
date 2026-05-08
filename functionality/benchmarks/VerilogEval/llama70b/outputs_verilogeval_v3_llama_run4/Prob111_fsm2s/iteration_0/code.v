module TopModule(
    input clk,
    input reset,
    input j,
    input k,
    output out
);

// step2- Define the two states (OFF and ON) as parameters.
parameter OFF = 1'b0;
parameter ON = 1'b1;

// step3- Declare a register to hold the current state.
reg state;

// step1- Declare the module TopModule with the specified input and output ports.
// (Already done above)

// step4- Implement the state transition logic using a case statement to handle the different states and inputs.
// step5- In the reset condition (reset = 1), set the state to OFF.
// step6- For the OFF state, check the value of j and transition to the ON state if j = 1.
// step7- For the ON state, check the value of k and transition to the OFF state if k = 1.
always @(posedge clk) begin
    // step5- In the reset condition (reset = 1), set the state to OFF.
    if (reset) begin
        // step5- Set the state to OFF on reset.
        state <= OFF;
    end else begin
        // step4- Implement the state transition logic using a case statement.
        case (state)
            // step6- For the OFF state, check the value of j and transition to the ON state if j = 1.
            OFF: begin
                if (j) begin
                    // step6- Transition to the ON state if j = 1.
                    state <= ON;
                end else begin
                    // step6- Stay in the OFF state if j = 0.
                    state <= OFF;
                end
            end
            // step7- For the ON state, check the value of k and transition to the OFF state if k = 1.
            ON: begin
                if (k) begin
                    // step7- Transition to the OFF state if k = 1.
                    state <= OFF;
                end else begin
                    // step7- Stay in the ON state if k = 0.
                    state <= ON;
                end
            end
        endcase
    end
end

// step8- Assign the output out based on the current state (out = 1 if state is ON, out = 0 if state is OFF).
// step9- Use an always block to update the state on the positive edge of the clock signal.
// (Already done above)
// step10- Use an always block to assign the output out based on the current state.
assign out = (state == ON) ? 1'b1 : 1'b0;

endmodule