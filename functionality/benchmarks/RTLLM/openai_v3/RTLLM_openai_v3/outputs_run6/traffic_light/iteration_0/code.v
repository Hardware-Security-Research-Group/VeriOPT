`timescale 1ns/1ns

// Step 1: Module Declaration
module traffic_light (
    input rst_n,          // Reset signal (active low)
    input clk,            // Clock signal
    input pass_request,   // Request signal for allowing vehicles to pass
    output wire [7:0] clock, // 8-bit output representing the count value of the internal counter
    output reg red,       // Output signal for red light
    output reg yellow,    // Output signal for yellow light
    output reg green      // Output signal for green light
);

    // Step 2: Parameter Definitions
    parameter idle = 2'd0;
    parameter s1_red = 2'd1;
    parameter s2_yellow = 2'd2;
    parameter s3_green = 2'd3;

    // Step 3: Register and Wire Declarations
    reg [7:0] cnt;      // 8-bit register for internal counter
    reg [1:0] state;    // 2-bit register for current state
    reg p_red, p_yellow, p_green; // 1-bit registers for next signal values

    // Step 4: State Transition Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            // Reset logic
            state <= idle;
            p_red <= 1'b0;
            p_yellow <= 1'b0;
            p_green <= 1'b0;
        end else begin
            case (state)
                idle: begin
                    p_red <= 1'b0;
                    p_yellow <= 1'b0;
                    p_green <= 1'b0;
                    state <= s1_red; // Transition to s1_red
                end
                s1_red: begin
                    p_red <= 1'b1;
                    p_yellow <= 1'b0;
                    p_green <= 1'b0;
                    if (cnt == 3)
                        state <= s3_green; // Transition to s3_green
                    else
                        state <= s1_red;   // Remain in s1_red
                end
                s2_yellow: begin
                    p_red <= 1'b0;
                    p_yellow <= 1'b1;
                    p_green <= 1'b0;
                    if (cnt == 3)
                        state <= s1_red;   // Transition to s1_red
                    else
                        state <= s2_yellow; // Remain in s2_yellow
                end
                s3_green: begin
                    p_red <= 1'b0;
                    p_yellow <= 1'b0;
                    p_green <= 1'b1;
                    if (cnt == 3)
                        state <= s2_yellow; // Transition to s2_yellow
                    else
                        state <= s3_green; // Remain in s3_green
                end
            endcase
        end
    end

    // Step 5: Counter Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            cnt <= 7'd10; // Reset counter to 10
        else if (pass_request && p_green && (cnt > 10))
            cnt <= 7'd10; // Shorten green time if pass_request is active
        else if (!p_green && p_green)
            cnt <= 7'd60; // Set counter to 60 for green light
        else if (!p_yellow && p_yellow)
            cnt <= 7'd5;  // Set counter to 5 for yellow light
        else if (!p_red && p_red)
            cnt <= 7'd10; // Set counter to 10 for red light
        else
            cnt <= cnt - 1; // Decrement counter normally
    end

    // Step 6: Assign Statement
    assign clock = cnt; // Connect internal counter to output clock

    // Step 7: Output Signal Logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            red <= 1'b0;
            yellow <= 1'b0;
            green <= 1'b0;
        end else begin
            red <= p_red;
            yellow <= p_yellow;
            green <= p_green;
        end
    end

endmodule