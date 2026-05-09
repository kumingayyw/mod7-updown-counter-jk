`timescale 1ps/1ps

module tb_mod7_updown_jk;

    reg CP;
    reg CLR;
    reg SET;
    reg M;

    wire [2:0] count;
    wire [6:0] seg;

    mod7_updown_jk uut(
        .CP(CP),
        .CLR(CLR),
        .SET(SET),
        .M(M),
        .count(count),
        .seg(seg)
    );

    // 产生时钟信号，周期20ns
    initial begin
        CP = 1'b0;
        forever #10 CP = ~CP;
    end

    // 生成波形文件
    initial begin
    $dumpfile("wave.vcd");

    $dumpvars(0, CP);       // 时钟
    $dumpvars(0, CLR);      // 清零信号
    $dumpvars(0, SET);      // 置位信号
    $dumpvars(0, M);        // 加减控制信号
    $dumpvars(0, count);    // 计数状态
    $dumpvars(0, seg);      // 数码管
    $dumpvars(0, uut.Q2);      // 最高位 Q2
    $dumpvars(0, uut.Q1);      // 中间位 Q1
    $dumpvars(0, uut.Q0);      // 最低位 Q0
end

    // 打印仿真结果
    initial begin
        $monitor("time=%0t CLR=%b SET=%b M=%b count=%b seg=%b",
                 $time, CLR, SET, M, count, seg);
    end

    initial begin
        // 初始清零
        CLR = 1'b0;  // CLR低电平有效，清零
        SET = 1'b1;  // SET低电平有效，不使用时接1
        M = 1'b1;    // 先进行加法计数

        #25;
        CLR = 1'b1;  // 释放清零

        // M=1，加法计数
        M = 1'b1;
        #160;

        // M=0，减法计数
        M = 1'b0;
        #160;

        // 再切回M=1，加法计数
        M = 1'b1;
        #120;

        $finish;
    end

endmodule