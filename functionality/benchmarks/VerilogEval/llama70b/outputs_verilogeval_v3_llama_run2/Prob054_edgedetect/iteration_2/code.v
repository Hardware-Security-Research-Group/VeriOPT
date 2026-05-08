module TopModule(
    input clk,
    input rst_n,
    input [7:0] in,
    output [7:0] pedge
);

// Step 1: Declare the module TopModule with the given interface
// (already done in the module declaration above)

// Step 2: Initialize the necessary registers and wires
reg [7:0] prev_in; // register to store the previous value of the input signal
reg [7:0] pedge_reg; // register to store the output signal
reg [7:0] edge_detected; // register to store the detected edges

// Step 3: Implement the positive edge detection logic
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // reset condition: set all registers to 0
        prev_in <= 8'b0;
        pedge_reg <= 8'b0;
        edge_detected <= 8'b0;
    end else begin
        // compare the current value of each bit with the previous value
        for (int i = 0; i < 8; i++) begin
            if (in[i] == 1 && prev_in[i] == 0) begin
                // if a 0 to 1 transition is detected, set the corresponding edge_detected bit to 1
                edge_detected[i] <= 1;
            end else begin
                // otherwise, set the corresponding edge_detected bit to 0
                edge_detected[i] <= 0;
            end
        end
        // update the previous value of the input signal
        prev_in <= in;
    end
end

// Step 4: Update the output signal
// FIX: only set pedge_reg to 1 when edge_detected is 1 and the previous input signal is 0
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // reset condition: set pedge_reg to 0
        pedge_reg <= 8'b0;
    end else begin
        // set the output bit to 1 if an edge was detected in the previous cycle
        // and the previous input signal was 0
        for (int i = 0; i < 8; i++) begin
            if (edge_detected[i] == 1 && prev_in[i] == 0) begin
                // FIX: set pedge_reg to 1 only when the previous input signal is 0
                pedge_reg[i] <= 1;
            end else begin
                pedge_reg[i] <= 0;
            end
        end
    end
end

// Step 5: Assign the output signal
assign pedge = pedge_reg;

endmodule