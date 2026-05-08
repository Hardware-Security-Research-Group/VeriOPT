// Step 1: Define the module and its ports
// Fix: Changed the output port 'g' from 'wire' to 'reg' to allow assignment within the module
module TopModule(
    input clk, 
    input resetn, 
    input [2:0] r, 
    output reg [2:0] g // Fix: Changed 'wire' to 'reg'
);

// Step 2: Determine the state codes and their corresponding outputs
parameter A = 4'd0, B = 4'd1, C = 4'd2, D = 4'd3;

// Step 3: Implement the state table
reg [3:0] state, next_state;
always @(*) begin
    // Step 3: Implement the state table
    case (state)
        A: begin
            if (r[0] == 1'b1) begin
                next_state = B;
            end else if (r[1] == 1'b1) begin
                next_state = C;
            end else if (r[2] == 1'b1) begin
                next_state = D;
            end else begin
                next_state = A;
            end
        end
        B: begin
            if (r[0] == 1'b1) begin
                next_state = B;
            end else begin
                next_state = A;
            end
        end
        C: begin
            if (r[1] == 1'b1) begin
                next_state = C;
            end else begin
                next_state = A;
            end
        end
        D: begin
            next_state = A;
        end
        default: next_state = A;
    endcase
end

// Step 4: Implement the state flip-flops
always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        // Step 6: Handle the reset condition
        state <= A;
    end else begin
        state <= next_state;
    end
end

// Step 5: Implement the output logic
// Fix: Added comments to explain the purpose of the output logic
// The output logic assigns the grant signals based on the current state
always @(*) begin
    case (state)
        A: begin
            // In state A, no grants are assigned
            g <= 3'd0;
        end
        B: begin
            // In state B, grant is assigned to device 0
            g <= 3'b100;
        end
        C: begin
            // In state C, grant is assigned to device 1
            g <= 3'b010;
        end
        D: begin
            // In state D, grant is assigned to device 2
            g <= 3'b001;
        end
        default: g <= 3'd0;
    endcase
end

endmodule