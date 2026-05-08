// Step 1: Define the module and its parameters
module traffic_light (
    input clk,
    input rst_n,
    input pass_request,
    output reg [7:0] clock, // Change clock to reg
    output reg red,
    output reg yellow,
    output reg green
);

// Define parameters for different states of the traffic light controller
parameter idle = 2'd0;
parameter s1_red = 2'd1;
parameter s2_yellow = 2'd2;
parameter s3_green = 2'd3;

// Step 2: Declare registers and wires
reg [7:0] cnt; // 8-bit register for internal counter
reg [1:0] state; // 2-bit register for current state
reg p_red, p_yellow, p_green; // 1-bit registers for next values of red, yellow, and green signals
reg [7:0] temp_cnt; // Temporary counter for counting logic

// Step 3: Implement the state transition logic
always @(posedge clk or negedge rst_n) begin
    // State transition logic
    if (!rst_n) begin
        // Reset state to idle and set next values of red, yellow, and green signals to 0
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        // Use case statement to handle different states
        case (state)
            idle: begin
                // Transition to s1_red state immediately
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Set red signal to 1 and wait for a count of 10 before transitioning to s3_green state
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 0) begin
                    state <= s3_green;
                end else begin
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Set yellow signal to 1 and wait for a count of 5 before transitioning to s1_red state
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 0) begin
                    state <= s1_red;
                end else begin
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Set green signal to 1 and wait for a count of 60 before transitioning to s2_yellow state
                // Check if pedestrian button is pressed and remaining green time is greater than 10 clocks
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                if (pass_request && temp_cnt > 10) begin
                    // Shorten remaining green time to 10 clocks
                    temp_cnt <= 10;
                end else if (temp_cnt == 0) begin
                    state <= s2_yellow;
                end else begin
                    state <= s3_green;
                end
            end
        endcase
    end
end

// Step 4: Implement the counting logic
always @(posedge clk or negedge rst_n) begin
    // Counting logic
    if (!rst_n) begin
        // Reset counter to 10
        cnt <= 10;
        temp_cnt <= 60; // Initialize temp_cnt to 60
    end else if (state == s1_red) begin
        // Set counter to 10 for red state
        if (cnt > 0) begin
            cnt <= cnt - 1;
        end else begin
            cnt <= 0;
        end
        temp_cnt <= 60; // Reset temp_cnt to 60 for red state
    end else if (state == s3_green) begin
        // Set counter to 60 for green state
        // Check if pedestrian button is pressed and remaining green time is greater than 10 clocks
        if (pass_request && temp_cnt > 10) begin
            // Shorten remaining green time to 10 clocks
            temp_cnt <= 10;
        end else if (temp_cnt > 0) begin
            temp_cnt <= temp_cnt - 1;
        end else begin
            temp_cnt <= 0;
        end
    end else if (state == s2_yellow) begin
        // Set counter to 5 for yellow state
        if (cnt > 0) begin
            cnt <= cnt - 1;
        end else begin
            cnt <= 0;
        end
        temp_cnt <= 5; // Reset temp_cnt to 5 for yellow state
    end
end

// Step 5: Assign the internal counter to the output clock
// No assign statement is needed here

// Step 6: Implement the output signals
always @(posedge clk or negedge rst_n) begin
    // Output signals
    if (!rst_n) begin
        // Reset output signals to 0
        red <= 1'b0;
        yellow <= 1'b0;
        green <= 1'b0;
        clock <= 0; // Reset clock output to 0
    end else begin
        // Assign previous values to output signals
        red <= p_red;
        yellow <= p_yellow;
        green <= p_green;
        // Assign internal counter to output clock
        if (pass_request && state == s3_green) begin
            clock <= 10; // Set clock to 10 when pass_request is asserted
        end else if (state == s1_red) begin
            clock <= cnt; // Assign cnt to clock
        end else if (state == s3_green) begin
            clock <= temp_cnt; // Assign temp_cnt to clock
        end else if (state == s2_yellow) begin
            clock <= cnt; // Assign cnt to clock
        end
    end
end

endmodule