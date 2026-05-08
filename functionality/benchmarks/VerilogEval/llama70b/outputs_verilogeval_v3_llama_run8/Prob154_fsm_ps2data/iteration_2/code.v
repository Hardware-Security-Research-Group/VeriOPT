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
    end else begin
        // Update the state register and out_bytes register
        state <= next_state;
        case (state)
            IDLE: begin
                // Check if in[3] is 1 before transitioning to BYTE_1
                if (in[3] == 1'b1) begin
                    byte_1_reg <= in;
                    next_state <= BYTE_1;
                end else begin
                    // Assign next_state to IDLE when input byte stream is not valid
                    next_state <= IDLE;
                end
            end
            BYTE_1: begin
                byte_2_reg <= in;
                next_state <= BYTE_2;
            end
            BYTE_2: begin
                byte_3_reg <= in;
                next_state <= BYTE_3;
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
// Assert done signal only when state is BYTE_3 and in[3] is 1
assign done = (state == BYTE_3) && (in[3] == 1'b1);

// Step 7: Connect the FSM and Datapath Logic
assign out_bytes = out_bytes_reg;

endmodule