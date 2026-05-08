module pulse_detect(
    input clk,
    input rst_n,
    input data_in,
    output reg data_out
);

// Step 1: Declare the module pulse_detect with input and output ports
// The module has been declared with the specified input ports: clk, rst_n, and data_in
// The output port is: data_out

// Step 2: Declare a register state to keep track of the current state of the pulse detection process
parameter s0 = 2'b00; // initial state
parameter s1 = 2'b01; // pulse start
parameter s2 = 2'b10; // pulse middle
parameter s3 = 2'b11; // pulse end

reg [1:0] state; // current state
reg [1:0] next_state; // next state

// Step 3: Implement the logic for pulse detection and output generation
// Inside an always block, sensitive to the positive edge of clk and the negative edge of rst_n
always @(posedge clk or negedge rst_n) begin
    // Step 3: In the reset condition (~rst_n), set the state register to the initial state and set data_out to 0
    if (!rst_n) begin // reset condition
        state <= s0; // set initial state
        data_out <= 0; // set data_out to 0
    end else begin
        // Step 3: Continue the detection process for the remaining states
        // For each state, check the value of data_in and transition to the next state accordingly
        case (state)
            s0: begin
                // Step 3: If data_in is 0, stay in s0. If data_in is 1, transition to s1
                if (data_in == 1) begin
                    state <= s1; // transition to s1
                end else begin
                    state <= s0; // stay in s0
                end
            end
            s1: begin
                // Step 3: If data_in is 1, stay in s1. If data_in is 0, transition to s2
                if (data_in == 0) begin
                    state <= s2; // transition to s2
                end else begin
                    state <= s1; // stay in s1
                end
            end
            s2: begin
                // Step 3: If data_in is 1, transition to s1. If data_in is 0, transition to s3
                if (data_in == 1) begin
                    state <= s1; // transition to s1
                end else if (data_in == 0) begin
                    state <= s3; // transition to s3
                end
            end
            s3: begin
                // Step 3: If the current state satisfies the last state of a "pulse", set data_out to 1
                data_out <= 1; // set data_out to 1
                state <= s0; // transition to s0
            end
        endcase
    end
end

// Step 4: Implement the state machine logic
// This has been implemented in the previous always block

// Additional logic to ensure data_out is 0 when not in s3
always @(posedge clk) begin
    if (state != s3) begin
        data_out <= 0; // set data_out to 0 if not in s3
    end
end

endmodule