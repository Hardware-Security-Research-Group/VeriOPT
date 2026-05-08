module traffic_light(
    input rst_n, 
    input clk, 
    input pass_request,
    output wire[7:0] clock,
    output reg red,
    output reg yellow,
    output reg green
);

// Step 1: Define Parameters and Registers
parameter idle = 2'd0;
parameter s1_red = 2'd1;
parameter s2_yellow = 2'd2;
parameter s3_green = 2'd3;

reg [7:0] cnt;
reg [1:0] state;
reg p_red, p_yellow, p_green;

// Step 2: Implement State Transition Logic
always @(posedge clk or negedge rst_n) begin
    // Implement state transition logic
    if (!rst_n) begin
        // Reset state to idle
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;
    end else begin
        // Handle different states
        case (state)
            idle: begin
                // Transition to s1_red state
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: begin
                // Set red signal to 1
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                // Transition to s3_green state if count reaches 3
                if (cnt == 3) begin
                    state <= s3_green;
                end else begin
                    state <= s1_red;
                end
            end
            s2_yellow: begin
                // Set yellow signal to 1
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                // Transition to s1_red state if count reaches 3
                if (cnt == 3) begin
                    state <= s1_red;
                end else begin
                    state <= s2_yellow;
                end
            end
            s3_green: begin
                // Set green signal to 1
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                // Transition to s2_yellow state if count reaches 3
                if (cnt == 3) begin
                    state <= s2_yellow;
                end else begin
                    state <= s3_green;
                end
            end
        endcase
    end
end

// Step 3: Implement Counting Logic
always @(posedge clk or negedge rst_n) begin
    // Implement counting logic
    if (!rst_n) begin
        // Reset counter to 10
        cnt <= 8'd10;
    end else if (pass_request && green && (cnt > 10)) begin
        // Shorten green time to 10 clocks if pedestrian button is pressed
        cnt <= 8'd10;
    end else if (!green && p_green) begin
        // Set counter to 60 if green signal is inactive and previous green signal was active
        cnt <= 8'd60;
    end else if (!yellow && p_yellow) begin
        // Set counter to 5 if yellow signal is inactive and previous yellow signal was active
        cnt <= 8'd5;
    end else if (!red && p_red) begin
        // Set counter to 10 if red signal is inactive and previous red signal was active
        cnt <= 8'd10;
    end else begin
        // Decrement counter normally
        cnt <= cnt - 1;
    end
end

// Step 4: Assign Output Clock
assign clock = cnt;

// Step 5: Implement Output Signal Logic
always @(posedge clk or negedge rst_n) begin
    // Implement output signal logic
    if (!rst_n) begin
        // Reset output signals to 0
        yellow <= 1'b0;
        red <= 1'b0;
        green <= 1'b0;
    end else begin
        // Assign previous values to output signals
        yellow <= p_yellow;
        red <= p_red;
        green <= p_green;
    end
end

endmodule