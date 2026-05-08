// Step 1: Declare the module and its ports
module TopModule(
    input clk,
    input reset,
    input data,
    output [3:0] count,
    output counting,
    output done,
    input ack
);

// Step 2: Define the state machine
parameter IDLE = 4'd0;
parameter SHIFTING = 4'd1;
parameter COUNTING = 4'd2;
parameter DONE_WAIT = 4'd3;

reg [3:0] state;
reg [3:0] next_state;

// Step 3: Implement the pattern detection
reg [3:0] pattern_detect;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        pattern_detect <= 4'd0; // Fix: reset pattern_detect when reset is asserted
    end else begin
        // Implement pattern detection logic
        if (data == 1'b1 && pattern_detect == 4'd0) begin
            pattern_detect <= 4'd1;
        end else if (data == 1'b1 && pattern_detect == 4'd1) begin
            pattern_detect <= 4'd2;
        end else if (data == 1'b0 && pattern_detect == 4'd2) begin
            pattern_detect <= 4'd3;
        end else if (data == 1'b1 && pattern_detect == 4'd3) begin
            pattern_detect <= 4'd4;
        end else begin
            pattern_detect <= 4'd0;
        end
    end
end

// Step 4: Implement the delay shifting
reg [3:0] delay;
reg [3:0] shift_count;
always @(posedge clk or posedge reset) begin
    if (reset) begin
        delay <= 4'd0; // Fix: reset delay when reset is asserted
        shift_count <= 4'd0; // Fix: reset shift_count when reset is asserted
    end else if (pattern_detect == 4'd4) begin
        // Implement delay shifting logic
        if (shift_count < 4'd4) begin
            delay[3-shift_count] <= data;
            shift_count <= shift_count + 1'b1;
        end
    end else begin
        shift_count <= 4'd0;
    end
end

// Step 5: Implement the counting logic
reg [11:0] counter;
reg [3:0] count_reg; // declare a reg to hold the count value
always @(posedge clk or posedge reset) begin
    if (reset) begin
        counter <= 12'd0; // Fix: reset counter when reset is asserted
        count_reg <= 4'd0; // reset count_reg when reset is asserted
    end else if (state == COUNTING) begin
        // Implement counting logic
        if (counter == (delay + 1'b1) * 1000 - 1) begin
            counter <= 12'd0;
            state <= DONE_WAIT; // update state to DONE_WAIT
        end else begin
            counter <= counter + 1'b1;
            count_reg <= delay - (counter / 1000); // update count_reg
        end
    end else if (state != COUNTING) begin
        counter <= 12'd0; // Fix: reset counter when state is not COUNTING
        count_reg <= 4'd0; // reset count_reg when state is not COUNTING
    end
end

// Step 6: Implement the state machine transitions
always @(*) begin
    case (state)
        IDLE: begin
            // Transition to SHIFTING when pattern is detected
            if (pattern_detect == 4'd4) begin
                next_state <= SHIFTING;
            end else begin
                next_state <= IDLE;
            end
        end
        SHIFTING: begin
            // Transition to COUNTING when delay is shifted
            if (shift_count == 4'd4) begin
                // Fix: check for invalid input values
                if (delay > 4'd15) begin
                    next_state <= IDLE; // reset to IDLE if delay is greater than 15
                end else begin
                    next_state <= COUNTING;
                end
            end else begin
                next_state <= SHIFTING;
            end
        end
        COUNTING: begin
            // Transition to DONE_WAIT when counter reaches 0
            if (counter == (delay + 1'b1) * 1000 - 1) begin
                next_state <= DONE_WAIT;
            end else begin
                next_state <= COUNTING;
            end
        end
        DONE_WAIT: begin
            // Transition to IDLE when ack is asserted
            if (ack) begin
                next_state <= IDLE;
            end else begin
                next_state <= DONE_WAIT;
            end
        end
    endcase
end

// Step 7: Implement the state machine update
always @(posedge clk or posedge reset) begin
    if (reset) begin
        state <= IDLE;
    end else begin
        state <= next_state;
    end
end

// Step 8: Implement the output logic
assign counting = (state == COUNTING);
assign done = (state == DONE_WAIT && ack);
assign count = count_reg; // assign the count_reg value to the count port

// Fix: use a more efficient data type for the counter register
// (not necessary in this case, as the counter is already 12 bits)

endmodule