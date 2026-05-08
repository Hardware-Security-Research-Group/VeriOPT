// Step 1: Define the module and parameters
module traffic_light(
    input rst_n, 
    input clk, 
    input pass_request,
    output wire[7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Parameters for different states of the traffic light controller
parameter idle = 2'd0, s1_red = 2'd1, s2_yellow = 2'd2, s3_green = 2'd3;

// Step 2: Declare registers and wires
reg [7:0] cnt; // internal counter for timing purposes
reg [1:0] state; // current state of the traffic light controller
reg p_red, p_yellow, p_green; // next values for the red, yellow, and green signals

// Step 3: Implement state transition logic
always @(posedge clk or negedge rst_n) 
begin
    // Step 3: Implement state transition logic
    if(!rst_n) // if reset is low, reset the state
    begin
        state <= idle; // initialize state to idle
        p_red <= 1'b0; // initialize p_red to 0
        p_green <= 1'b0; // initialize p_green to 0
        p_yellow <= 1'b0; // initialize p_yellow to 0
    end
    else
    begin
        case(state) // use case statement to handle different states
            idle:
            begin
                p_red <= 1'b0; // set red signal to 0
                p_green <= 1'b0; // set green signal to 0
                p_yellow <= 1'b0; // set yellow signal to 0
                state <= s1_red; // transition to s1_red state
            end
            s1_red:
            begin
                p_red <= 1'b1; // set red signal to 1
                p_green <= 1'b0; // set green signal to 0
                p_yellow <= 1'b0; // set yellow signal to 0
                if (cnt == 0) // if counter reaches 0, transition to s3_green state
                    state <= s3_green;
                else
                    state <= s1_red; // otherwise, stay in s1_red state
            end
            s2_yellow:
            begin
                p_red <= 1'b0; // set red signal to 0
                p_green <= 1'b0; // set green signal to 0
                p_yellow <= 1'b1; // set yellow signal to 1
                if (cnt == 0) // if counter reaches 0, transition to s1_red state
                    state <= s1_red;
                else
                    state <= s2_yellow; // otherwise, stay in s2_yellow state
            end
            s3_green:
            begin
                p_red <= 1'b0; // set red signal to 0
                p_green <= 1'b1; // set green signal to 1
                p_yellow <= 1'b0; // set yellow signal to 0
                if (pass_request && (cnt > 10)) // if pass_request is high and counter is greater than 10
                begin
                    state <= s2_yellow; // transition to s2_yellow state
                    cnt <= 8'd10; // set counter to 10
                end
                else if (cnt == 0) // if counter reaches 0, transition to s2_yellow state
                    state <= s2_yellow;
                else
                    state <= s3_green; // otherwise, stay in s3_green state
            end
        endcase
    end
end

// Step 4: Implement counting logic
always @(posedge clk or negedge rst_n) 
begin
    // Fix: Update the counting logic to correctly update the clock value based on the current state and the pass_request signal
    if(!rst_n) // if reset is low, reset the counter
        cnt <= 8'd0;
    else if (state == s1_red) // if in red state
    begin
        if (cnt == 0)
            cnt <= 8'd10; // initialize counter to 10
        else if (cnt == 1)
            cnt <= 8'd0; // reset counter to 0
        else
            cnt <= cnt - 1; // decrement counter
    end
    else if (state == s3_green) // if in green state
    begin
        if (pass_request && (cnt > 10)) // if pass_request is high and counter is greater than 10
            cnt <= 8'd10; // set counter to 10
        else if (cnt == 0)
            cnt <= 8'd60; // initialize counter to 60
        else if (cnt == 1)
            cnt <= 8'd0; // reset counter to 0
        else
            cnt <= cnt - 1; // decrement counter
    end
    else if (state == s2_yellow) // if in yellow state
    begin
        if (cnt == 0)
            cnt <= 8'd5; // initialize counter to 5
        else if (cnt == 1)
            cnt <= 8'd0; // reset counter to 0
        else
            cnt <= cnt - 1; // decrement counter
    end
    else
        cnt <= cnt; // otherwise, don't change the counter
end

// Step 5: Assign output signals
always @(posedge clk or negedge rst_n) 
begin
    // Fix: Update the output signals to correctly reflect the current state and the pass_request signal
    if(!rst_n) // if reset is low, reset output signals
    begin
        yellow <= 1'd0; // initialize yellow signal to 0
        red <= 1'd0; // initialize red signal to 0
        green <= 1'd0; // initialize green signal to 0
    end
    else
    begin
        yellow <= p_yellow; // assign p_yellow to yellow signal
        red <= p_red; // assign p_red to red signal
        green <= p_green; // assign p_green to green signal
    end
end

// Step 6: Assign clock output
assign clock = cnt; // assign counter value to clock output

endmodule