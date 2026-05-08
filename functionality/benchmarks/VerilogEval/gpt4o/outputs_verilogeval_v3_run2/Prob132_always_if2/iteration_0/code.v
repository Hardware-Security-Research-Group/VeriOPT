module TopModule (
    input      cpu_overheated,
    output reg shut_off_computer,
    input      arrived,
    input      gas_tank_empty,
    output reg keep_driving
);

    // Step 2: Handle logic for shut_off_computer
    always @(*) begin
        // If CPU is overheated, set shut_off_computer to 1
        if (cpu_overheated)
            shut_off_computer = 1;
        else
            shut_off_computer = 0; // Default state when condition is not met
    end

    // Step 3: Handle logic for keep_driving
    always @(*) begin
        // If not arrived and gas tank is not empty, keep driving
        if (~arrived)
            keep_driving = ~gas_tank_empty;
        else
            keep_driving = 0; // Default state when condition is not met
    end

endmodule