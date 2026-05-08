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
reg [7:0] prev_edge; // register to store the previous value of the edge detection signal

// Step 3: Implement the positive edge detection logic
always @(posedge clk or negedge rst_n) begin
    if (~rst_n) begin
        // reset condition: set all registers to 0
        prev_in <= 8'b0;
        pedge_reg <= 8'b0;
        edge_detected <= 8'b0;
        prev_edge <= 8'b0;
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
        // set the output bit to 1 if an edge was detected in the previous cycle
        // and the previous edge detection signal was 0
        // FIX: only set pedge_reg to 1 when edge_detected is 1 and prev_edge is 0
        for (int i = 0; i < 8; i++) begin
            if (edge_detected[i] == 1 && prev_edge[i] == 0) begin
                pedge_reg[i] <= 1;
            end else begin
                pedge_reg[i] <= 0;
            end
        end
        // update the previous value of the edge detection signal
        // FIX: update prev_edge to the current value of edge_detected
        prev_edge <= edge_detected;
        // update the previous value of the input signal
        prev_in <= in;
    end
end

// Step 4: Update the previous value of the input signal
// (already done in the previous always block)

// Step 5: Assign the output signal
assign pedge = pedge_reg;

endmodule