// Step 1: Define the module and ports
module TopModule(
    input d,
    input done_counting,
    input ack,
    input [9:0] state,
    output reg B3_next,
    output reg S_next,
    output reg S1_next,
    output reg Count_next,
    output reg Wait_next,
    output reg done,
    output reg counting,
    output reg shift_ena
);

// Step 2: Define the states and one-hot encoding
parameter S = 10'b0000000001; // State S
parameter S1 = 10'b0000000010; // State S1
parameter S11 = 10'b0000000100; // State S11
parameter S110 = 10'b0000001000; // State S110
parameter B0 = 10'b0000010000; // State B0
parameter B1 = 10'b0000100000; // State B1
parameter B2 = 10'b0001000000; // State B2
parameter B3 = 10'b0010000000; // State B3
parameter Count = 10'b0100000000; // State Count
parameter Wait = 10'b1000000000; // State Wait

// Step 3: Determine next-state logic
// Next-state logic
always @(*) begin
    // Initialize next-state signals to 0
    B3_next = 0;
    S_next = 0;
    S1_next = 0;
    Count_next = 0;
    Wait_next = 0;
    
    // Determine next-state based on current state and inputs
    case (state)
        S: begin // State S
            // Step 3a: If d=1, go to state S1
            if (d == 1) S1_next = 1; 
            // Step 3b: If d=0, stay in state S
            else S_next = 1;
        end
        S1: begin // State S1
            // Step 3c: If d=1, stay in state S1
            if (d == 1) S1_next = 1; 
            // Step 3d: If d=0, go to state S
            else S_next = 1;
        end
        S11: begin // State S11
            // Step 3e: If d=0, go to state S1
            if (d == 0) S1_next = 1; 
            // Step 3f: If d=1, stay in state S11
            else S1_next = 1;
        end
        S110: begin // State S110
            // Step 3g: If d=0, go to state S
            if (d == 0) S_next = 1; 
            // Step 3h: If d=1, go to state B3
            else B3_next = 1;
        end
        B0: begin // State B0
            // Step 3i: Go to state B1
            Count_next = 1;
        end
        B1: begin // State B1
            // Step 3j: Go to state B2
            B3_next = 1;
        end
        B2: begin // State B2
            // Step 3k: Go to state B3
            Count_next = 1;
        end
        B3: begin // State B3
            // Step 3l: Go to state Count
            Count_next = 1;
        end
        Count: begin // State Count
            // Step 3m: If done_counting=1, go to state Wait
            if (done_counting == 1) Wait_next = 1; 
            // Step 3n: If done_counting=0, stay in state Count
            else Count_next = 1;
        end
        Wait: begin // State Wait
            // Step 3o: If ack=1, go to state S
            if (ack == 1) S_next = 1; 
            // Step 3p: If ack=0, stay in state Wait
            else Wait_next = 1;
        end
    endcase
end

// Step 4: Determine output logic
// Output logic
always @(*) begin
    // Initialize output signals to 0
    shift_ena = 0;
    counting = 0;
    done = 0;
    
    // Determine output signals based on current state
    case (state)
        B0, B1, B2, B3: begin // States B0, B1, B2, B3
            // Step 4a: Assert shift_ena
            shift_ena = 1;
        end
        Count: begin // State Count
            // Step 4b: Assert counting
            counting = 1;
        end
        Wait: begin // State Wait
            // Step 4c: Assert done
            done = 1;
        end
    endcase
end

// End of implementation
endmodule