// Step 1: Define the Module Interface
module TopModule(
    input clk,
    input reset,
    input [7:0] in,
    output [23:0] out_bytes,
    output done
);

// Step 2: Determine the Finite State Machine (FSM) States
parameter IDLE = 2'd0;
parameter BYTE_1 = 2'd1;
parameter BYTE_2 = 2'd2;
parameter BYTE_3 = 2'd3;

// Step 3: Implement the FSM Logic
reg [1:0] state;
reg [1:0] next_state;
reg [1:0] byte_count; // Fix: Added byte_count register to keep track of the number of bytes received

// Step 4: Implement the Datapath Logic
reg [23:0] out_bytes_reg;
reg [7:0] byte_1_reg;
reg [7:0] byte_2_reg;
reg [7:0] byte_3_reg;

// Step 5: Implement the Reset Logic
always @(posedge clk or posedge reset) begin
    if (reset) begin
        // Reset the state register and out_bytes register
        state <= IDLE;
        out_bytes_reg <= 24'd0;
        byte_1_reg <= 8'd0;
        byte_2_reg <= 8'd0;
        byte_3_reg <= 8'd0;
        byte_count <= 2'd0; // Fix: Reset byte_count to 0
    end else begin
        // Update the state register and out_bytes register
        state <= next_state;
        case (state)
            IDLE: begin
                // Check if in[3] is 1 before transitioning to BYTE_1
                if (in[3] == 1'b1) begin
                    byte_1_reg <= in;
                    next_state <= BYTE_1;
                    byte_count <= 2'd1; // Fix: Increment byte_count to 1
                end else begin
                    // Assign next_state to IDLE when input byte stream is not valid
                    next_state <= IDLE;
                end
            end
            BYTE_1: begin
                byte_2_reg <= in;
                next_state <= BYTE_2;
                byte_count <= 2'd2; // Fix: Increment byte_count to 2
            end
            BYTE_2: begin
                byte_3_reg <= in;
                next_state <= BYTE_3;
                byte_count <= 2'd3; // Fix: Increment byte_count to 3
            end
            BYTE_3: begin
                // Update out_bytes_reg only when in[3] is 1
                if (in[3] == 1'b1) begin
                    out_bytes_reg <= {byte_1_reg, byte_2_reg, byte_3_reg};
                end
                // Assign next_state to IDLE when input byte stream is not valid
                next_state <= IDLE;
            end
        endcase
    end
end

// Step 6: Implement the Done Signal Logic
// Fix: Assert done signal only when byte_count is 3
assign done = (byte_count == 2'd3);

// Step 7: Connect the FSM and Datapath Logic
assign out_bytes = out_bytes_reg;

endmodule