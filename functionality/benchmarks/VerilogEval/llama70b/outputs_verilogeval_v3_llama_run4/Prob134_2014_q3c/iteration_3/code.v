module TopModule(
    input  clk,
    input  rst_n, // reset signal
    input  x,
    input  [2:0] y,
    output Y0,
    output z
);

// Fix: Add a reset signal to the module
reg [2:0] present_state;
reg [2:0] next_state;
reg Y0_reg;
reg z_reg;

// Fix: Handle the reset condition in the always block
always @(posedge clk or negedge rst_n) begin
    // Fix: Reset the registers to their initial values when the reset signal is low
    if (!rst_n) begin
        present_state <= 3'b000;
        Y0_reg <= 1'b0;
        z_reg <= 1'b0;
    end else begin
        // Step 3: Implement the next state logic
        // Use a case statement to implement the next state logic
        case (present_state)
            3'b000: begin
                if (!x) next_state <= 3'b000;
                else next_state <= 3'b001;
            end
            3'b001: begin
                if (!x) next_state <= 3'b001;
                else next_state <= 3'b100;
            end
            3'b010: begin
                if (!x) next_state <= 3'b010;
                else next_state <= 3'b001;
            end
            3'b011: begin
                if (!x) next_state <= 3'b001;
                else next_state <= 3'b010;
            end
            3'b100: begin
                if (!x) next_state <= 3'b011;
                else next_state <= 3'b100;
            end
            default: next_state <= 3'b000;
        endcase
        present_state <= next_state;
        // Step 5: Implement the output logic
        // Use a case statement to implement the output logic
        case (present_state)
            3'b000: z_reg <= 1'b0;
            3'b001: z_reg <= 1'b0;
            3'b010: z_reg <= 1'b0;
            3'b011: z_reg <= 1'b1;
            3'b100: z_reg <= 1'b1;
            default: z_reg <= 1'b0;
        endcase
        Y0_reg <= present_state[0];
    end
end

// Fix: Assign the output Y0 correctly
assign Y0 = Y0_reg;
// Fix: Assign the output z correctly
assign z = z_reg;

// Fix: Initialize the registers with the correct initial values
initial begin
    present_state = 3'b000;
    Y0_reg = 1'b0;
    z_reg = 1'b0;
end

endmodule