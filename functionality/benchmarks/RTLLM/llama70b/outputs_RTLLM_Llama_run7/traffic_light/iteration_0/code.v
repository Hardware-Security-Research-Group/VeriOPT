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

// Define parameters for different states
parameter idle = 2'd0;
parameter s1_red = 2'd1;
parameter s2_yellow = 2'd2;
parameter s3_green = 2'd3;

// Step 2: Declare registers and wires
reg [7:0] cnt; // 8-bit register for internal counter
reg [1:0] state; // 2-bit register for current state
reg p_red, p_yellow, p_green; // 1-bit registers for next values of red, yellow, and green signals

// Step 3: Implement state transition logic
always @(posedge clk or negedge rst_n) 
begin
    // Step 3: Reset state and signals on reset
    if (!rst_n) 
    begin
        state <= idle;
        p_red <= 1'b0;
        p_green <= 1'b0;
        p_yellow <= 1'b0;            
    end
    else 
    begin
        // Step 3: Handle different states
        case (state)
            idle: 
            begin
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                state <= s1_red;
            end
            s1_red: 
            begin
                p_red <= 1'b1;
                p_green <= 1'b0;
                p_yellow <= 1'b0;
                if (cnt == 3) 
                    state <= s3_green;
                else if (pass_request && (cnt > 10))
                    state <= s3_green; // added to handle pass_request signal
                else
                    state <= s1_red;
            end
            s2_yellow: 
            begin
                p_red <= 1'b0;
                p_green <= 1'b0;
                p_yellow <= 1'b1;
                if (cnt == 3) 
                    state <= s1_red;
                else
                    state <= s2_yellow;
            end
            s3_green: 
            begin
                p_red <= 1'b0;
                p_green <= 1'b1;
                p_yellow <= 1'b0;
                if (cnt == 3) 
                    state <= s2_yellow;
                else if (pass_request && (cnt > 10))
                    state <= s2_yellow; // added to handle pass_request signal
                else
                    state <= s3_green;
            end
        endcase
    end
end

// Step 4: Implement counting logic for internal counter
always @(posedge clk or negedge rst_n) 
begin
    // Step 4: Reset counter on reset
    if (!rst_n)
        cnt <= 8'd10;
    else 
    begin
        // Step 4: Adjust counter values based on conditions
        if (pass_request && green && (cnt > 10))
            cnt <= 8'd10;
        else if (!green && p_green)
            cnt <= 8'd60;
        else if (!yellow && p_yellow)
            cnt <= 8'd5;
        else if (!red && p_red)
            cnt <= 8'd10;
        else if (cnt == 0) // added to prevent counter from going below 0
            cnt <= 8'd0;
        else 
            cnt <= cnt - 1;
    end
end

// Step 5: Assign internal counter value to output clock
assign clock = cnt;

// Step 6: Handle output signals
always @(posedge clk or negedge rst_n) 
begin
    // Step 6: Reset output signals on reset
    if (!rst_n)
    begin
        yellow <= 1'd0;
        red <= 1'd0;
        green <= 1'd0;
    end
    else 
    begin
        // Step 6: Assign previous values to output signals
        yellow <= p_yellow;
        red <= p_red;
        green <= p_green;
    end        
end

endmodule