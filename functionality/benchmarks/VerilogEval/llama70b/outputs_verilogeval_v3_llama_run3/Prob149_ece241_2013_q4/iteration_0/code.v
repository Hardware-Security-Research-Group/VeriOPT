// Step 1: Define the Module Interface
module TopModule(
    input clk, 
    input reset, 
    input [2:0] s, 
    output reg fr2, 
    output reg fr1, 
    output reg fr0, 
    output reg dfr
);

// Step 2: Determine the Water Level State
reg [2:0] current_state;
always @(posedge clk or posedge reset) begin
    // Step 5: Implement the State Machine
    if (reset) begin
        // Step 7: Implement the Reset Logic
        current_state <= 3'b000; // Reset to a state equivalent to a low water level
    end else begin
        if (s == 3'b111) begin
            // Above s[2]
            current_state <= 3'b111;
        end else if (s == 3'b110) begin
            // Between s[2] and s[1]
            current_state <= 3'b110;
        end else if (s == 3'b100) begin
            // Between s[1] and s[0]
            current_state <= 3'b100;
        end else if (s == 3'b001) begin
            // Below s[0]
            current_state <= 3'b001;
        end else begin
            current_state <= current_state; // No change
        end
    end
end

// Step 3: Determine the Nominal Flow Rate
reg [2:0] previous_state;
always @(posedge clk) begin
    // Store the previous state
    previous_state <= current_state;
end

always @(*) begin
    // Step 6: Implement the Output Logic
    case (current_state)
        3'b111: begin
            // Above s[2]
            fr2 = 1'b0;
            fr1 = 1'b0;
            fr0 = 1'b0;
            dfr = 1'b0;
        end
        3'b110: begin
            // Between s[2] and s[1]
            fr2 = 1'b0;
            fr1 = 1'b0;
            fr0 = 1'b1;
            if (previous_state < current_state) begin
                dfr = 1'b1;
            end else begin
                dfr = 1'b0;
            end
        end
        3'b100: begin
            // Between s[1] and s[0]
            fr2 = 1'b0;
            fr1 = 1'b1;
            fr0 = 1'b1;
            if (previous_state < current_state) begin
                dfr = 1'b1;
            end else begin
                dfr = 1'b0;
            end
        end
        default: begin
            // Below s[0]
            fr2 = 1'b1;
            fr1 = 1'b1;
            fr0 = 1'b1;
            if (previous_state < current_state) begin
                dfr = 1'b1;
            end else begin
                dfr = 1'b0;
            end
        end
    endcase
end

endmodule