`timescale 1ns / 1ps

module can_bit_stuff (
    input  wire clk,
    input  wire rst_n,
    input  wire stuff_reset,
    input  wire stuff_en,

    input  wire tx_bit_in,
    input  wire tx_advance,
    output reg  tx_bit_out,
    output reg  stuff_inserted,
    output wire tx_stuff_req,

    input  wire rx_sample_pulse,
    input  wire rx_bit_in,
    output reg  rx_destuffed_valid,
    output reg  stuff_error,
    output wire rx_expect_stuff,
    output reg  rx_stuff_bit
);

    reg [2:0] tx_consec_cnt;
    reg       tx_prev_bit;
    reg [2:0] rx_consec_cnt;
    reg       rx_prev_bit;

    assign tx_stuff_req    = stuff_en && (tx_consec_cnt == 3'd5);
    assign rx_expect_stuff = stuff_en && (rx_consec_cnt == 3'd5);

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            tx_consec_cnt  <= 3'd0;
            tx_prev_bit    <= 1'b1;
            tx_bit_out     <= 1'b1;
            stuff_inserted <= 1'b0;
        end else if (stuff_reset) begin
            tx_consec_cnt  <= 3'd0;
            tx_prev_bit    <= 1'b1;
            tx_bit_out     <= 1'b1;
            stuff_inserted <= 1'b0;
        end else if (tx_advance) begin
            if (stuff_en && (tx_consec_cnt == 3'd5)) begin
                tx_bit_out     <= ~tx_prev_bit;
                tx_prev_bit    <= ~tx_prev_bit;
                tx_consec_cnt  <= 3'd1;
                stuff_inserted <= 1'b1;
            end else begin
                tx_bit_out     <= tx_bit_in;
                stuff_inserted <= 1'b0;
                if (stuff_en) begin
                    if ((tx_consec_cnt != 3'd0) && (tx_bit_in == tx_prev_bit)) begin
                        tx_consec_cnt <= tx_consec_cnt + 3'd1;
                    end else begin
                        tx_consec_cnt <= 3'd1;
                        tx_prev_bit   <= tx_bit_in;
                    end
                end else begin
                    tx_consec_cnt <= 3'd0;
                    tx_prev_bit   <= tx_bit_in;
                end
            end
        end
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            rx_consec_cnt      <= 3'd0;
            rx_prev_bit        <= 1'b1;
            rx_destuffed_valid <= 1'b0;
            stuff_error        <= 1'b0;
            rx_stuff_bit       <= 1'b0;
        end else if (stuff_reset) begin
            rx_consec_cnt      <= 3'd0;
            rx_prev_bit        <= 1'b1;
            rx_destuffed_valid <= 1'b0;
            stuff_error        <= 1'b0;
            rx_stuff_bit       <= 1'b0;
        end else begin
            if (tx_advance) begin
                rx_stuff_bit <= 1'b0;
            end

            if (rx_sample_pulse) begin
                stuff_error        <= 1'b0;
                rx_destuffed_valid <= 1'b0;

                if (stuff_en) begin
                    if (rx_consec_cnt == 3'd5) begin
                        if (rx_bit_in == rx_prev_bit) begin
                            stuff_error        <= 1'b1;
                            rx_destuffed_valid <= 1'b0;
                            rx_consec_cnt      <= 3'd0;
                            rx_stuff_bit       <= 1'b0;
                        end else begin
                            rx_destuffed_valid <= 1'b0;
                            rx_prev_bit        <= rx_bit_in;
                            rx_consec_cnt      <= 3'd1;
                            rx_stuff_bit       <= 1'b1;
                        end
                    end else begin
                        rx_destuffed_valid <= 1'b1;
                        rx_stuff_bit       <= 1'b0;
                        if ((rx_consec_cnt != 3'd0) && (rx_bit_in == rx_prev_bit)) begin
                            rx_consec_cnt <= rx_consec_cnt + 3'd1;
                        end else begin
                            rx_consec_cnt <= 3'd1;
                            rx_prev_bit   <= rx_bit_in;
                        end
                    end
                end else begin
                    rx_destuffed_valid <= 1'b1;
                    rx_stuff_bit       <= 1'b0;
                    rx_consec_cnt      <= 3'd0;
                    rx_prev_bit        <= rx_bit_in;
                end
            end else begin
                rx_destuffed_valid <= 1'b0;
                stuff_error        <= 1'b0;
            end
        end
    end

endmodule