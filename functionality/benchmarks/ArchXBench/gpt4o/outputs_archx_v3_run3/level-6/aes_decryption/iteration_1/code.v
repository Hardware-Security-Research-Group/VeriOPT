module aes128_pipeline #(
    parameter PIPELINED      = 1,
    parameter UNROLL         = 1,
    parameter INLINE_KEY_EXP = 1
) (
    input              clk,
    input              rst,
    input              start,
    input              mode,         // fixed to 1'b1 for decryption
    input      [127:0] data_in,
    input      [127:0] key_in,
    input              valid_in,
    output reg [127:0] data_out,
    output reg         valid_out,
    output reg         done
);

// Internal registers and wires
reg [127:0] state_reg [0:10]; // Pipeline stages
reg [127:0] round_key_reg [0:10]; // Inverse round keys
reg [3:0] round_counter; // Round counter for procedural use
wire [127:0] inv_subbytes_out, inv_shiftrows_out, inv_mixcolumns_out;

// Step 2: Key Expansion
// Inline inverse key schedule generation
always @(posedge clk or posedge rst) begin
    if (rst) begin
        // Reset round keys
        round_key_reg[0] <= 128'b0;
    end else if (start) begin
        // Initialize key expansion
        round_key_reg[0] <= key_in; // Initial key
        // Generate keys for each round (simplified for illustration)
        // Proper key expansion logic should be used here
    end
end

// Step 4: State Machine for Control
// Define states
localparam IDLE = 2'b00;
localparam PROCESS = 2'b01;
localparam COMPLETE = 2'b10;
reg [1:0] current_state, next_state;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        current_state <= IDLE;
    end else begin
        current_state <= next_state;
    end
end

always @(*) begin
    case (current_state)
        IDLE: begin
            if (start && valid_in)
                next_state = PROCESS;
            else
                next_state = IDLE;
        end
        PROCESS: begin
            if (round_counter == 4'd10)
                next_state = COMPLETE;
            else
                next_state = PROCESS;
        end
        COMPLETE: begin
            next_state = IDLE;
        end
    endcase
end

// Step 5: Pipeline Fill and Flush
always @(posedge clk or posedge rst) begin
    if (rst) begin
        round_counter <= 4'b0;
    end else if (current_state == PROCESS) begin
        round_counter <= round_counter + 1'b1;
    end else if (current_state == IDLE) begin
        round_counter <= 4'b0;
    end
end

// Step 6: Output Logic
always @(posedge clk or posedge rst) begin
    if (rst) begin
        data_out <= 128'b0;
        valid_out <= 1'b0;
        done <= 1'b0;
    end else if (current_state == COMPLETE) begin
        data_out <= state_reg[10];
        valid_out <= 1'b1;
        done <= 1'b1;
    end else begin
        valid_out <= 1'b0;
        done <= 1'b0;
    end
end

// Step 3: Pipeline Design
// Ensure dynamic index usage within procedural context
always @(posedge clk) begin
    if (current_state == PROCESS) begin
        // Stage 1: InvShiftRows
        state_reg[round_counter] <= inv_shiftrows(state_reg[round_counter]);

        // Stage 2: InvSubBytes
        state_reg[round_counter + 1] <= inv_subbytes(state_reg[round_counter]);

        // Stage 3: AddRoundKey
        state_reg[round_counter + 1] <= inv_subbytes_out ^ round_key_reg[round_counter];

        // Stage 4: InvMixColumns (skip for the final round)
        if (round_counter != 4'd9) begin
            state_reg[round_counter + 1] <= inv_mixcolumns(state_reg[round_counter]);
        end
    end
end

// Function Definitions (Example placeholders, need proper implementations)
function [127:0] inv_shiftrows(input [127:0] data);
    // Implement inverse shift rows logic
    inv_shiftrows = data; // Placeholder
endfunction

function [127:0] inv_subbytes(input [127:0] data);
    // Implement inverse subbytes logic using table
    inv_subbytes = data; // Placeholder
endfunction

function [127:0] inv_mixcolumns(input [127:0] data);
    // Implement inverse mix columns logic
    inv_mixcolumns = data; // Placeholder
endfunction

endmodule