// Step 1: Define the module interface
module TopModule(
    input [7:0] code, // input port code
    output [3:0] out, // output port out
    output valid // output port valid
);

// Step 2: Define the scancode mapping
wire [3:0] scancode_map [8'h00:8'hFF]; // scancode mapping
assign scancode_map[8'h45] = 4'd0; // scancode for key 0
assign scancode_map[8'h16] = 4'd1; // scancode for key 1
assign scancode_map[8'h1e] = 4'd2; // scancode for key 2
assign scancode_map[8'h26] = 4'd3; // scancode for key 3
assign scancode_map[8'h25] = 4'd4; // scancode for key 4
assign scancode_map[8'h2e] = 4'd5; // scancode for key 5
assign scancode_map[8'h36] = 4'd6; // scancode for key 6
assign scancode_map[8'h3d] = 4'd7; // scancode for key 7
assign scancode_map[8'h3e] = 4'd8; // scancode for key 8
assign scancode_map[8'h46] = 4'd9; // scancode for key 9

// Step 3: Implement the scancode recognition logic
reg [3:0] recognized_key; // recognized key value
reg recognized; // flag for recognized scancode
always @(*) begin
    // Step 3: Implement the scancode recognition logic
    recognized = 0; // initialize recognized flag
    recognized_key = 0; // initialize recognized key value
    if (scancode_map[code] != 0) begin // check if scancode is recognized
        recognized = 1; // set recognized flag to 1
        recognized_key = scancode_map[code]; // set recognized key value
    end
end

// Step 4: Implement the output logic
always @(*) begin
    // Step 4: Implement the output logic
    if (recognized) begin // if scancode is recognized
        out = recognized_key; // set out output to recognized key value
        valid = 1; // set valid output to 1
    end else begin
        out = 0; // set out output to 0
        valid = 0; // set valid output to 0
    end
end

// Step 5: Combine the logic into a single module
// All logic is combined above

endmodule