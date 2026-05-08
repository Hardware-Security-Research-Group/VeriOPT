module TopModule(
    input x,   // Input port x
    input y,   // Input port y
    output z   // Output port z
);

    // Step 2: Define the Output Logic
    // Creating a wire to hold the output logic
    wire z_logic;

    // Step 3: Logic Implementation
    // Logic for z as derived from the waveform:
    // z = 1 if (x == 0 && y == 0) || (x == 1 && y == 1)
    // z = 0 otherwise
    assign z_logic = ((x == 0 && y == 0) || (x == 1 && y == 1)) ? 1 : 0;

    // Step 4: Assign Output
    // Assign the logic result to the output z
    assign z = z_logic;

endmodule