module mydesign (
    input CLK,
    input [3:0] SW,
    input [3:0] BT,
    input nRST,

    input [7:0] rx_data,
    input rx_data_valid,

    output reg [3:0] DISP3,
    output reg [3:0] DISP2,
    output reg [3:0] DISP1,
    output reg [3:0] DISP0,
    output [7:0] LED,
    output [5:0] BOARD_LED
);

    assign LED = 8'b00000000;
    assign BOARD_LED = 6'b111111;

    reg running;

    // 27 MHz clock divider for 1-second tick
    reg [24:0] second_counter;
    reg one_second_tick;

    always @(posedge CLK or negedge nRST) begin
        if (!nRST) begin
            second_counter <= 25'd0;
            one_second_tick <= 1'b0;
        end
        else begin
            if (second_counter == 27_000_000 - 1) begin
                second_counter <= 25'd0;
                one_second_tick <= 1'b1;
            end
            else begin
                second_counter <= second_counter + 1'b1;
                one_second_tick <= 1'b0;
            end
        end
    end

    always @(posedge CLK or negedge nRST) begin
        if (!nRST) begin

            DISP3 <= 4'd0;
            DISP2 <= 4'd0;
            DISP1 <= 4'd0;
            DISP0 <= 4'd0;

            running <= 1'b0;

        end
        else begin

            // BUTTON0 starts timer
            // Button is active-low, so pressed = 0
            if (!BT[0]) begin
                running <= 1'b1;
            end

            // UART digit input only when not running
            if (!running) begin

                if (rx_data_valid) begin

                    if (rx_data >= "0" && rx_data <= "9") begin

                        DISP3 <= DISP2;
                        DISP2 <= DISP1;
                        DISP1 <= DISP0;
                        DISP0 <= rx_data - "0";

                    end
                end
            end

            // countdown logic
            if (running && one_second_tick) begin

                // stop at 00:00
                if (DISP3 == 0 &&
                    DISP2 == 0 &&
                    DISP1 == 0 &&
                    DISP0 == 0) begin

                    running <= 1'b0;

                end

                else begin

                    // decrement seconds
                    if (DISP0 > 0) begin

                        DISP0 <= DISP0 - 1;

                    end
                    else begin

                        DISP0 <= 9;

                        if (DISP1 > 0) begin

                            DISP1 <= DISP1 - 1;

                        end
                        else begin

                            DISP1 <= 5;

                            if (DISP2 > 0) begin

                                DISP2 <= DISP2 - 1;

                            end
                            else begin

                                DISP2 <= 9;

                                if (DISP3 > 0) begin
                                    DISP3 <= DISP3 - 1;
                                end

                            end
                        end
                    end
                end
            end
        end
    end

endmodule