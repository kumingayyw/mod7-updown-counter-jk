module mod7_updown_jk(
    input wire CP,          // 时钟信号，接到JK触发器CP端
    input wire CLR,         // 低电平有效清零
    input wire SET,         // 低电平有效置位，一般接1
    input wire M,           // M=1加法计数，M=0减法计数
    output wire [2:0] count,
    output wire [6:0] seg
);

    wire Q2, Q1, Q0;
    wire Q2N, Q1N, Q0N;

    wire J2, K2;
    wire J1, K1;
    wire J0, K0;

    assign count = {Q2, Q1, Q0};

    // ===============================
    // JK触发器驱动方程
    // ===============================

    assign J2 = (M & Q1 & Q0) | ((~M) & Q1N & Q0N);

    assign K2 = (M & Q1 & Q0N) | ((~M) & Q1N & Q0N);

    assign J1 = (M & Q0) | ((~M) & Q0N);

    assign K1 = ~(((~M) & Q0) | (M & Q0N & Q2N));

    assign J0 = (M & Q1N) | (Q1 & Q2N) | ((~M) & Q2);

    assign K0 = 1'b1;

    // ===============================
    // 三个下降沿触发JK触发器
    // ===============================

    jk_ff FF2(
        .CLR(CLR),
        .SET(SET),
        .CP(CP),
        .J(J2),
        .K(K2),
        .Q(Q2),
        .QN(Q2N)
    );

    jk_ff FF1(
        .CLR(CLR),
        .SET(SET),
        .CP(CP),
        .J(J1),
        .K(K1),
        .Q(Q1),
        .QN(Q1N)
    );

    jk_ff FF0(
        .CLR(CLR),
        .SET(SET),
        .CP(CP),
        .J(J0),
        .K(K0),
        .Q(Q0),
        .QN(Q0N)
    );

    // 七段数码管译码
    seven_seg_decoder U_SEG(
        .num(count),
        .seg(seg)
    );

endmodule