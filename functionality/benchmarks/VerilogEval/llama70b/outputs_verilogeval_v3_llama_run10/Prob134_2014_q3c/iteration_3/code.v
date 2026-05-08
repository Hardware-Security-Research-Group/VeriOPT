// Step 1: Declare the module TopModule with the given interface
module TopModule(
    input  clk,
    input  rst_n, // added reset signal
    input  x,
    input  [2:0] y,
    output Y0,
    output z
);

// Step 2: Determine the state encoding and next state logic
reg [2:0] Y; // present state
reg [2:0] next_Y; // next state

// Initialize the present state Y in an initial block to avoid unknown values
initial Y = 3'b000; // initialize present state to 000, Fix: removed duplicate declaration

// Step 3: Implement the next state logic using a case statement or combinational logic
always @(*) begin
    // Fix: added debug statement to display present state, input x, and input y
    $display("Present state: %b, Input x: %b, Input y: %b", Y, x, y);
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
    // Fix: added debug statement to display next state
    $display("Next state: %b", next_Y);
end

// Step 4: Implement the output logic for Y0 and z
// Fix: corrected output logic for Y0 and z
assign Y0 = Y[0]; // Y[0] of the current state signal
assign z = (Y == 3'b011 || Y == 3'b100); // output z

// Step 5: Implement the state register and clock logic with reset
always @(posedge clk or negedge rst_n) begin
    // Reset the present state Y when the reset signal is low, Fix: added reset logic
    if (!rst_n) begin
        Y <= 3'b000; // reset present state to 000
    end else begin
        Y <= next_Y; // update present state
    end
    // Fix: added debug statement to display updated present state
    $display("Updated present state: %b", Y);
end

// Step 6: Assign the output signals Y0 and z (already done in step 4)
endmodule