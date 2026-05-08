// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input  clk,
    input  x,
    input  [2:0] y,
    output Y0,
    output z
);

// Step 2: Determine the state encoding and next state logic
reg [2:0] Y; // present state
reg [2:0] next_Y; // next state

// Step 3: Implement the next state logic using a case statement or combinational logic
always @(*) begin
    case (Y)
        3'b000: begin
            if (!x) next_Y = 3'b000;
            else next_Y = 3'b001;
        end
        3'b001: begin
            if (!x) next_Y = 3'b001;
            else next_Y = 3'b100;
        end
        3'b010: begin
            if (!x) next_Y = 3'b010;
            else next_Y = 3'b001;
        end
        3'b011: begin
            if (!x) next_Y = 3'b001;
            else next_Y = 3'b010;
        end
        3'b100: begin
            if (!x) next_Y = 3'b011;
            else next_Y = 3'b100;
        end
        default: next_Y = 3'b000;
    endcase
end

// Step 4: Implement the output logic for Y0 and z
assign Y0 = next_Y[0]; // Y[0] of the next state signal
assign z = (Y == 3'b011 || Y == 3'b100); // output z

// Step 5: Implement the state register and clock logic
always @(posedge clk) begin
    Y <= next_Y; // update present state
end

// Step 6: Assign the output signals Y0 and z (already done in step 4)
endmodule