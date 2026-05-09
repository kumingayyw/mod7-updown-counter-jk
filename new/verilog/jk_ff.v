module jk_ff(
    input wire CLR,   // 低电平有效清零
    input wire SET,   // 低电平有效置位
    input wire CP,    // 时钟输入，下降沿触发
    input wire J,
    input wire K,
    output wire Q,
    output wire QN
);

    reg QF;

    assign Q  = QF;
    assign QN = ~QF;

    always @(negedge CP or negedge CLR or negedge SET) begin  //下降沿有效
        if (!CLR)
            QF <= 1'b0;
        else if (!SET)
            QF <= 1'b1;
        else
            QF <= (~QF & J) | (QF & (~K));  // JK触发器特性方程
    end

endmodule