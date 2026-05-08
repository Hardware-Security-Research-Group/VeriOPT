module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    // Step 2: Initialize Outputs
    // Both shut_off_computer and keep_driving are set to default values
    always @(*) begin
        // Step 3: Implement Logic for `shut_off_computer`
        // If cpu_overheated is true, set shut_off_computer to 1
        // Otherwise, set shut_off_computer to 0
        if (cpu_overheated)
            shut_off_computer = 1;
        else
            shut_off_computer = 0;
    end

    always @(*) begin
        // Step 4: Implement Logic for `keep_driving`
        // If arrived is false, set keep_driving to the negation of gas_tank_empty
        // Otherwise, set keep_driving to 0
        if (~arrived)
            keep_driving = ~gas_tank_empty;
        else
            keep_driving = 0;
    end

endmodule