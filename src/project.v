
/*
 * Copyright (c) 2026 Elias Salgado
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

// 12x12-bit unsigned multiplier (Wallace tree) for Tiny Tapeout.
//
// Write operation (ui_in = data, uio_in[0] = WR, uio_in[2:1] = ADDR):
//   ADDR 0 : A[7:0]  = ui_in
//   ADDR 1 : A[11:8] = ui_in[3:0],  B[3:0] = ui_in[7:4]
//   ADDR 2 : B[11:4] = ui_in
// Data is captured on the rising edge of WR (detected using clk).
// Read operation (uio_in[4:3] = RSEL, uo_out = product byte):
//   RSEL 0 : P[7:0]    RSEL 1 : P[15:8]    RSEL 2 : P[23:16]    RSEL 3 : 0
// Latency: the product is valid 2 clock cycles after the last write operation.

module tt_um_wallace_mult12 (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered
    input  wire       clk,
    input  wire       rst_n
);

    wire       wr    = uio_in[0];
    wire [1:0] waddr = uio_in[2:1];
    wire [1:0] rsel  = uio_in[4:3];

    reg         wr_d;
    reg  [11:0] a_reg, b_reg;
    reg  [23:0] p_reg;
    wire [23:0] prod;

    wire wr_pulse = wr & ~wr_d;

    always @(posedge clk) begin
        if (!rst_n) begin
            wr_d  <= 1'b0;
            a_reg <= 12'd0;
            b_reg <= 12'd0;
        end else begin
            wr_d <= wr;
            if (wr_pulse) begin
                case (waddr)
                    2'd0: a_reg[7:0] <= ui_in;
                    2'd1: begin
                        a_reg[11:8] <= ui_in[3:0];
                        b_reg[3:0]  <= ui_in[7:4];
                    end
                    2'd2: b_reg[11:4] <= ui_in;
                    default: ;
                endcase
            end
        end
    end

    wallace_mult12 mult (.a(a_reg), .b(b_reg), .p(prod));

    // Output register: no reset (updated every clock cycle with a_reg*b_reg)
    always @(posedge clk) p_reg <= prod;

    assign uo_out = (rsel == 2'd0) ? p_reg[7:0]   :
                    (rsel == 2'd1) ? p_reg[15:8]  :
                    (rsel == 2'd2) ? p_reg[23:16] : 8'h00;

    assign uio_out = 8'h00;
    assign uio_oe  = 8'h00;   // All bidirectional IOs are configured as inputs

    wire _unused = &{ena, uio_in[7:5], 1'b0};

endmodule
