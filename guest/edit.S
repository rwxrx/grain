	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_zmmul1p0_zaamo1p0_zalrsc1p0"
	.file	"blood"
	.text
	.p2align	2                               # -- Begin function blood$edit_edit.go_lines$977b791197eb7d65bd6eae4f8e8e4075
	.type	blood$edit_edit.go_lines$977b791197eb7d65bd6eae4f8e8e4075,@function
blood$edit_edit.go_lines$977b791197eb7d65bd6eae4f8e8e4075: # @"blood$edit_edit.go_lines$977b791197eb7d65bd6eae4f8e8e4075"
# %bb.0:                                # %entry_alloca
	lw	a7, 8(a3)
	lw	a5, 12(a3)
	seqz	t1, a5
	sltiu	a5, a7, 2
	and	a5, t1, a5
	bnez	a5, .LBB0_53
# %bb.1:                                # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit25"
	lw	a6, 0(a3)
	lw	t0, 4(a6)
	srai	a5, t0, 31
	and	a5, t0, a5
	blez	t0, .LBB0_7
# %bb.2:
	li	t2, 10
	li	t3, 2
	mv	t4, t0
.LBB0_3:                                # %bb_3.i
                                        # =>This Inner Loop Header: Depth=1
	mv	t5, t4
	addi	t4, t4, -1
	bgeu	t4, a1, .LBB0_52
# %bb.4:                                # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i"
                                        #   in Loop: Header=BB0_3 Depth=1
	add	t6, a0, t5
	lbu	t6, -1(t6)
	beq	t6, t2, .LBB0_6
# %bb.5:                                # %bb_1.i
                                        #   in Loop: Header=BB0_3 Depth=1
	bge	t5, t3, .LBB0_3
	j	.LBB0_7
.LBB0_6:
	mv	a5, t5
.LBB0_7:                                # %"blood$edit_edit.line_start$fb8ed8e8dcaaeb4a0899471be1580353.exit"
	sltiu	a7, a7, 6
	and	a7, t1, a7
	bnez	a7, .LBB0_53
# %bb.8:                                # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit19"
	lw	a7, 20(a6)
	bltz	a7, .LBB0_10
# %bb.9:                                # %bb_4
	bltz	a4, .LBB0_19
	j	.LBB0_28
.LBB0_10:                               # %bb_2
	li	a7, 0
	bge	a5, t0, .LBB0_17
# %bb.11:                               # %bb_3.i27.preheader
	sub	t0, t0, a5
	add	t1, a0, a5
	mv	t2, a5
.LBB0_12:                               # %bb_3.i27
                                        # =>This Inner Loop Header: Depth=1
	srai	t3, t2, 31
	beq	a2, t3, .LBB0_14
# %bb.13:                               # %bb_3.i27
                                        #   in Loop: Header=BB0_12 Depth=1
	sltu	t3, t3, a2
	j	.LBB0_15
.LBB0_14:                               #   in Loop: Header=BB0_12 Depth=1
	sltu	t3, t2, a1
.LBB0_15:                               # %bb_3.i27
                                        #   in Loop: Header=BB0_12 Depth=1
	beqz	t3, .LBB0_52
# %bb.16:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i30"
                                        #   in Loop: Header=BB0_12 Depth=1
	lbu	t3, 0(t1)
	addi	t3, t3, -9
	snez	t3, t3
	addi	t3, t3, -1
	andi	t3, t3, 3
	or	a7, a7, t3
	addi	t0, t0, -1
	addi	a7, a7, 1
	addi	t2, t2, 1
	addi	t1, t1, 1
	bnez	t0, .LBB0_12
.LBB0_17:                               # %"blood$edit_edit.column_of$b152618fd2b1219445ca50a4b7e50da7.exit"
	lw	t0, 8(a3)
	lw	t1, 12(a3)
	seqz	t1, t1
	sltiu	t0, t0, 6
	and	t0, t1, t0
	bnez	t0, .LBB0_54
# %bb.18:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit"
	lw	t0, 0(a3)
	sw	a7, 20(t0)
	bgez	a4, .LBB0_28
.LBB0_19:                               # %bb_4
	blez	a5, .LBB0_28
# %bb.20:
	li	a7, 2
	li	t0, 10
	li	t1, -1
	li	t2, 1
.LBB0_21:                               # %bb_9
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_22 Depth 2
	mv	t3, a4
	mv	t4, a5
	blt	a5, a7, .LBB0_27
.LBB0_22:                               # %bb_3.i39
                                        #   Parent Loop BB0_21 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addi	a4, t4, -2
	bgeu	a4, a1, .LBB0_52
# %bb.23:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i43"
                                        #   in Loop: Header=BB0_22 Depth=2
	add	a4, a0, t4
	lbu	a4, -2(a4)
	beq	a4, t0, .LBB0_25
# %bb.24:                               # %bb_1.i35
                                        #   in Loop: Header=BB0_22 Depth=2
	addi	t4, t4, -1
	blt	t2, t4, .LBB0_22
	j	.LBB0_27
.LBB0_25:                               # %"blood$edit_edit.line_start$fb8ed8e8dcaaeb4a0899471be1580353.exit47"
                                        #   in Loop: Header=BB0_21 Depth=1
	addi	a4, t3, 1
	addi	a5, t4, -1
	blt	t3, t1, .LBB0_21
# %bb.26:                               # %bb_12.preheader.loopexit
	addi	a5, t4, -1
	j	.LBB0_28
.LBB0_27:                               # %"blood$edit_edit.line_start$fb8ed8e8dcaaeb4a0899471be1580353.exit47.thread"
	li	a5, 0
	addi	a4, t3, 1
.LBB0_28:                               # %bb_12.preheader
	lw	a7, 0(a6)
	blez	a4, .LBB0_40
# %bb.29:
	li	t0, 10
	li	t1, 1
.LBB0_30:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit14"
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_32 Depth 2
	mv	t2, a4
	mv	a4, a5
	bge	a5, a7, .LBB0_38
# %bb.31:                               # %bb_3.i49.preheader
                                        #   in Loop: Header=BB0_30 Depth=1
	mv	a4, a5
.LBB0_32:                               # %bb_3.i49
                                        #   Parent Loop BB0_30 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srai	t3, a4, 31
	beq	a2, t3, .LBB0_34
# %bb.33:                               # %bb_3.i49
                                        #   in Loop: Header=BB0_32 Depth=2
	sltu	t3, t3, a2
	j	.LBB0_35
.LBB0_34:                               #   in Loop: Header=BB0_32 Depth=2
	sltu	t3, a4, a1
.LBB0_35:                               # %bb_3.i49
                                        #   in Loop: Header=BB0_32 Depth=2
	beqz	t3, .LBB0_52
# %bb.36:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i53"
                                        #   in Loop: Header=BB0_32 Depth=2
	add	t3, a0, a4
	lbu	t3, 0(t3)
	beq	t3, t0, .LBB0_38
# %bb.37:                               # %bb_5.i
                                        #   in Loop: Header=BB0_32 Depth=2
	addi	a4, a4, 1
	bne	a7, a4, .LBB0_32
	j	.LBB0_40
.LBB0_38:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit"
                                        #   in Loop: Header=BB0_30 Depth=1
	bge	a4, a7, .LBB0_40
# %bb.39:                               # %bb_19
                                        #   in Loop: Header=BB0_30 Depth=1
	addi	a5, a4, 1
	addi	a4, t2, -1
	blt	t1, t2, .LBB0_30
.LBB0_40:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit.i"
	bge	a5, a7, .LBB0_50
# %bb.41:                               # %bb_3.i57.preheader
	li	t0, 0
	lw	a4, 20(a6)
	li	a6, 10
.LBB0_42:                               # %bb_3.i57
                                        # =>This Inner Loop Header: Depth=1
	srai	t1, a5, 31
	beq	a2, t1, .LBB0_44
# %bb.43:                               # %bb_3.i57
                                        #   in Loop: Header=BB0_42 Depth=1
	sltu	t1, t1, a2
	j	.LBB0_45
.LBB0_44:                               #   in Loop: Header=BB0_42 Depth=1
	sltu	t1, a5, a1
.LBB0_45:                               # %bb_3.i57
                                        #   in Loop: Header=BB0_42 Depth=1
	beqz	t1, .LBB0_52
# %bb.46:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit25.i"
                                        #   in Loop: Header=BB0_42 Depth=1
	add	t1, a0, a5
	lbu	t1, 0(t1)
	beq	t1, a6, .LBB0_50
# %bb.47:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit18.i"
                                        #   in Loop: Header=BB0_42 Depth=1
	addi	t1, t1, -9
	snez	t1, t1
	addi	t1, t1, -1
	andi	t1, t1, 3
	or	t0, t0, t1
	addi	t0, t0, 1
	blt	a4, t0, .LBB0_50
# %bb.48:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i58"
                                        #   in Loop: Header=BB0_42 Depth=1
	addi	a5, a5, 1
	bne	a7, a5, .LBB0_42
# %bb.49:
	mv	a5, a7
.LBB0_50:                               # %bb_9.i
	lw	a0, 8(a3)
	lw	a1, 12(a3)
	seqz	a1, a1
	sltiu	a0, a0, 2
	and	a0, a1, a0
	bnez	a0, .LBB0_54
# %bb.51:                               # %"blood$edit_edit.land$7fceede2553c7a34a7dc755ca8d63b03.exit"
	lw	a0, 0(a3)
	sw	a5, 4(a0)
	ret
.LBB0_52:                               # %idx_trap_0.i.i
	lui	a0, 123623
	addi	a0, a0, -889
	li	a1, 1
	call	__blood_trap_bounds_check_id
.LBB0_53:                               # %idx_trap_0.i22
	lui	a0, 222223
	addi	a0, a0, 1548
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB0_54:                               # %idx_trap_1.i
	lui	a0, 90200
	addi	a0, a0, 1822
	li	a1, 0
	call	__blood_trap_bounds_check_id
.Lfunc_end0:
	.size	blood$edit_edit.go_lines$977b791197eb7d65bd6eae4f8e8e4075, .Lfunc_end0-blood$edit_edit.go_lines$977b791197eb7d65bd6eae4f8e8e4075
                                        # -- End function
	.p2align	2                               # -- Begin function blood$edit_edit.insert$0766582174979ced6ba633321ef1a0c7
	.type	blood$edit_edit.insert$0766582174979ced6ba633321ef1a0c7,@function
blood$edit_edit.insert$0766582174979ced6ba633321ef1a0c7: # @"blood$edit_edit.insert$0766582174979ced6ba633321ef1a0c7"
# %bb.0:                                # %entry_alloca
	lw	a3, 8(a1)
	lw	a4, 12(a1)
	or	a5, a3, a4
	beqz	a5, .LBB1_25
# %bb.1:                                # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit13"
	xori	a3, a3, 1
	or	a3, a3, a4
	beqz	a3, .LBB1_25
# %bb.2:                                # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit"
	lw	a3, 0(a1)
	lw	a4, 0(a3)
	lw	a5, 8(a0)
	bge	a4, a5, .LBB1_22
# %bb.3:                                # %bb_5.preheader
	lw	a3, 4(a3)
	lw	a6, 12(a0)
	bge	a3, a4, .LBB1_14
# %bb.4:                                # %bb_7.lr.ph
	lw	a7, 0(a0)
	add	a7, a7, a4
	mv	t1, a4
.LBB1_5:                                # %bb_7
                                        # =>This Inner Loop Header: Depth=1
	addi	t0, t1, -1
	srai	t2, t0, 31
	beq	a6, t2, .LBB1_7
# %bb.6:                                # %bb_7
                                        #   in Loop: Header=BB1_5 Depth=1
	sltu	t2, t2, a6
	j	.LBB1_8
.LBB1_7:                                #   in Loop: Header=BB1_5 Depth=1
	sltu	t2, t0, a5
.LBB1_8:                                # %bb_7
                                        #   in Loop: Header=BB1_5 Depth=1
	beqz	t2, .LBB1_23
# %bb.9:                                # %idx_ok_4
                                        #   in Loop: Header=BB1_5 Depth=1
	srai	t2, t1, 31
	beq	a6, t2, .LBB1_11
# %bb.10:                               # %idx_ok_4
                                        #   in Loop: Header=BB1_5 Depth=1
	sltu	t1, t2, a6
	j	.LBB1_12
.LBB1_11:                               #   in Loop: Header=BB1_5 Depth=1
	sltu	t1, t1, a5
.LBB1_12:                               # %idx_ok_4
                                        #   in Loop: Header=BB1_5 Depth=1
	beqz	t1, .LBB1_24
# %bb.13:                               # %idx_ok_6
                                        #   in Loop: Header=BB1_5 Depth=1
	lbu	t1, -1(a7)
	sb	t1, 0(a7)
	addi	a7, a7, -1
	mv	t1, t0
	blt	a3, t0, .LBB1_5
.LBB1_14:                               # %bb_9
	srai	a7, a3, 31
	beq	a6, a7, .LBB1_16
# %bb.15:                               # %bb_9
	sltu	a5, a7, a6
	j	.LBB1_17
.LBB1_16:
	sltu	a5, a3, a5
.LBB1_17:                               # %bb_9
	beqz	a5, .LBB1_27
# %bb.18:                               # %idx_ok_8
	lw	a6, 0(a0)
	lw	a0, 8(a1)
	lw	a5, 12(a1)
	add	a6, a6, a3
	or	a7, a0, a5
	sb	a2, 0(a6)
	beqz	a7, .LBB1_26
# %bb.19:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit"
	lw	a1, 0(a1)
	xori	a2, a0, 1
	addi	a4, a4, 1
	or	a2, a2, a5
	sw	a4, 0(a1)
	beqz	a2, .LBB1_26
# %bb.20:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit19"
	sltiu	a0, a0, 5
	seqz	a2, a5
	addi	a3, a3, 1
	and	a0, a2, a0
	sw	a3, 4(a1)
	bnez	a0, .LBB1_26
# %bb.21:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit26"
	li	a0, 1
	sw	a0, 16(a1)
.LBB1_22:                               # %common.ret
	ret
.LBB1_23:                               # %idx_trap_4
	lui	a0, 71167
	addi	a0, a0, 1735
	li	a1, 32
	call	__blood_trap_bounds_check_id
.LBB1_24:                               # %idx_trap_6
	lui	a0, 71167
	addi	a0, a0, 1735
	li	a1, 27
	call	__blood_trap_bounds_check_id
.LBB1_25:                               # %idx_trap_0.i10
	lui	a0, 222223
	addi	a0, a0, 1548
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB1_26:                               # %idx_trap_1.i
	lui	a0, 90200
	addi	a0, a0, 1822
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB1_27:                               # %idx_trap_8
	lui	a0, 71167
	addi	a0, a0, 1735
	li	a1, 46
	call	__blood_trap_bounds_check_id
.Lfunc_end1:
	.size	blood$edit_edit.insert$0766582174979ced6ba633321ef1a0c7, .Lfunc_end1-blood$edit_edit.insert$0766582174979ced6ba633321ef1a0c7
                                        # -- End function
	.p2align	2                               # -- Begin function blood$edit_edit.remove$09000aac989b9e4ec3ed1d4afd69bf72
	.type	blood$edit_edit.remove$09000aac989b9e4ec3ed1d4afd69bf72,@function
blood$edit_edit.remove$09000aac989b9e4ec3ed1d4afd69bf72: # @"blood$edit_edit.remove$09000aac989b9e4ec3ed1d4afd69bf72"
# %bb.0:                                # %entry_alloca
	lw	a3, 8(a1)
	lw	a4, 12(a1)
	or	a3, a3, a4
	beqz	a3, .LBB2_17
# %bb.1:                                # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit"
	lw	a3, 0(a1)
	lw	a3, 0(a3)
	slt	a4, a2, a3
	srli	a5, a2, 31
	xori	a4, a4, 1
	or	a4, a5, a4
	bnez	a4, .LBB2_14
# %bb.2:                                # %bb_11.preheader
	addi	a6, a2, 1
	bge	a6, a3, .LBB2_10
# %bb.3:                                # %bb_13.lr.ph
	lw	a7, 0(a0)
	lw	a4, 12(a0)
	lw	a0, 8(a0)
	not	a5, a2
	add	a5, a5, a3
	add	a6, a7, a6
	snez	a7, a4
	mv	t1, a2
.LBB2_4:                                # %bb_13
                                        # =>This Inner Loop Header: Depth=1
	addi	t0, t1, 1
	sltu	t2, t0, a0
	or	t2, t2, a7
	beqz	t2, .LBB2_15
# %bb.5:                                # %idx_ok_4
                                        #   in Loop: Header=BB2_4 Depth=1
	srai	t2, t1, 31
	beq	a4, t2, .LBB2_7
# %bb.6:                                # %idx_ok_4
                                        #   in Loop: Header=BB2_4 Depth=1
	sltu	t1, t2, a4
	j	.LBB2_8
.LBB2_7:                                #   in Loop: Header=BB2_4 Depth=1
	sltu	t1, t1, a0
.LBB2_8:                                # %idx_ok_4
                                        #   in Loop: Header=BB2_4 Depth=1
	beqz	t1, .LBB2_16
# %bb.9:                                # %idx_ok_6
                                        #   in Loop: Header=BB2_4 Depth=1
	lbu	t1, 0(a6)
	addi	a5, a5, -1
	sb	t1, -1(a6)
	addi	a6, a6, 1
	mv	t1, t0
	bnez	a5, .LBB2_4
.LBB2_10:                               # %bb_15
	lw	a4, 8(a1)
	lw	a5, 12(a1)
	or	a0, a4, a5
	beqz	a0, .LBB2_18
# %bb.11:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit"
	lw	a0, 0(a1)
	xori	a1, a4, 1
	addi	a3, a3, -1
	or	a1, a1, a5
	sw	a3, 0(a0)
	beqz	a1, .LBB2_19
# %bb.12:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit14"
	sltiu	a1, a4, 5
	seqz	a3, a5
	and	a1, a3, a1
	sw	a2, 4(a0)
	bnez	a1, .LBB2_18
# %bb.13:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit21"
	li	a1, 1
	sw	a1, 16(a0)
.LBB2_14:                               # %common.ret
	ret
.LBB2_15:                               # %idx_trap_4
	lui	a0, 348240
	addi	a0, a0, 1344
	li	a1, 32
	call	__blood_trap_bounds_check_id
.LBB2_16:                               # %idx_trap_6
	lui	a0, 348240
	addi	a0, a0, 1344
	li	a1, 27
	call	__blood_trap_bounds_check_id
.LBB2_17:                               # %idx_trap_0.i
	lui	a0, 222223
	addi	a0, a0, 1548
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB2_18:                               # %idx_trap_1.i
	lui	a0, 90200
	addi	a0, a0, 1822
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB2_19:                               # %idx_trap_1.i12
	lui	a0, 90200
	addi	a0, a0, 1822
	call	__blood_trap_bounds_check_id
.Lfunc_end2:
	.size	blood$edit_edit.remove$09000aac989b9e4ec3ed1d4afd69bf72, .Lfunc_end2-blood$edit_edit.remove$09000aac989b9e4ec3ed1d4afd69bf72
                                        # -- End function
	.globl	edit_draw                       # -- Begin function edit_draw
	.p2align	2
	.type	edit_draw,@function
edit_draw:                              # @edit_draw
# %bb.0:                                # %entry
	addi	sp, sp, -48
	sw	s0, 44(sp)                      # 4-byte Folded Spill
	sw	s1, 40(sp)                      # 4-byte Folded Spill
	sw	s2, 36(sp)                      # 4-byte Folded Spill
	sw	s3, 32(sp)                      # 4-byte Folded Spill
	sw	s4, 28(sp)                      # 4-byte Folded Spill
	sw	s5, 24(sp)                      # 4-byte Folded Spill
	sw	s6, 20(sp)                      # 4-byte Folded Spill
	sw	s7, 16(sp)                      # 4-byte Folded Spill
	sw	s8, 12(sp)                      # 4-byte Folded Spill
	sw	s9, 8(sp)                       # 4-byte Folded Spill
	bltz	a1, .LBB3_94
# %bb.1:                                # %entry
	add	a6, a0, a1
	sltu	a7, a6, a0
	bnez	a7, .LBB3_94
# %bb.2:                                # %dswok0
	seqz	a7, a1
	snez	t0, a0
	or	t0, t0, a7
	beqz	t0, .LBB3_94
# %bb.3:                                # %psok0
	srli	t0, a3, 29
	bnez	t0, .LBB3_94
# %bb.4:                                # %psok0
	slli	t1, a3, 2
	add	t0, t1, a2
	srli	t2, a3, 30
	sltu	t1, t0, t1
	add	t1, t2, t1
	bnez	t1, .LBB3_94
# %bb.5:                                # %dswok1
	seqz	t1, a3
	snez	t2, a2
	or	t2, t2, t1
	beqz	t2, .LBB3_94
# %bb.6:                                # %psok1
	bltz	a5, .LBB3_94
# %bb.7:                                # %psok1
	add	t2, a4, a5
	sltu	t3, t2, a4
	bnez	t3, .LBB3_94
# %bb.8:                                # %dswok2
	seqz	t3, a5
	snez	t4, a4
	or	t4, t4, t3
	beqz	t4, .LBB3_94
# %bb.9:                                # %psok2
	sltu	t4, a0, t0
	sltu	t5, a2, a6
	and	t4, t5, t4
	xori	t4, t4, 1
	or	t5, t1, a7
	or	t4, t5, t4
	beqz	t4, .LBB3_94
# %bb.10:                               # %djok0_1
	sltu	t4, a0, t2
	sltu	a6, a4, a6
	and	a6, a6, t4
	xori	a6, a6, 1
	or	a7, t3, a7
	or	a6, a7, a6
	beqz	a6, .LBB3_94
# %bb.11:                               # %djok0_2
	sltu	a6, a2, t2
	sltu	a7, a4, t0
	and	a6, a6, a7
	xori	a6, a6, 1
	or	a7, t3, t1
	or	a6, a7, a6
	beqz	a6, .LBB3_94
# %bb.12:                               # %djok1_2
	li	a6, 1462
	bltu	a5, a6, .LBB3_88
# %bb.13:                               # %bb_4.i
	beqz	a3, .LBB3_91
# %bb.14:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit.i"
	li	a6, 1
	beq	a3, a6, .LBB3_91
# %bb.15:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit86.i"
	lw	t1, 4(a2)
	lw	a7, 0(a2)
	srai	a6, t1, 31
	and	a6, t1, a6
	blez	t1, .LBB3_21
# %bb.16:
	li	t0, 10
	li	t2, 2
	mv	t3, t1
.LBB3_17:                               # %bb_3.i.i
                                        # =>This Inner Loop Header: Depth=1
	mv	t4, t3
	addi	t3, t3, -1
	bgeu	t3, a1, .LBB3_79
# %bb.18:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i.i"
                                        #   in Loop: Header=BB3_17 Depth=1
	add	t5, a0, t4
	lbu	t5, -1(t5)
	beq	t5, t0, .LBB3_20
# %bb.19:                               # %bb_1.i.i
                                        #   in Loop: Header=BB3_17 Depth=1
	bge	t4, t2, .LBB3_17
	j	.LBB3_21
.LBB3_20:
	mv	a6, t4
.LBB3_21:                               # %"blood$edit_edit.line_start$fb8ed8e8dcaaeb4a0899471be1580353.exit.i"
	li	t0, 2
	bgeu	t0, a3, .LBB3_91
# %bb.22:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit92.i"
	lw	t0, 8(a2)
	mv	t3, a6
	blt	a6, t0, .LBB3_24
# %bb.23:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit92.i"
	mv	t3, t0
.LBB3_24:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit92.i"
	mv	t2, a6
	blt	a7, t0, .LBB3_26
# %bb.25:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit92.i"
	mv	t2, t3
.LBB3_26:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit92.i"
	srai	t0, t2, 31
	and	t0, t2, t0
	blez	t2, .LBB3_31
# %bb.27:
	li	t3, 10
	li	t4, 2
.LBB3_28:                               # %bb_3.i136.i
                                        # =>This Inner Loop Header: Depth=1
	mv	t5, t2
	addi	t2, t2, -1
	bgeu	t2, a1, .LBB3_79
# %bb.29:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i140.i"
                                        #   in Loop: Header=BB3_28 Depth=1
	add	t6, a0, t5
	lbu	t6, -1(t6)
	beq	t6, t3, .LBB3_32
# %bb.30:                               # %bb_1.i132.i
                                        #   in Loop: Header=BB3_28 Depth=1
	bge	t5, t4, .LBB3_28
.LBB3_31:                               # %"blood$edit_edit.line_start$fb8ed8e8dcaaeb4a0899471be1580353.exit144.i"
	li	t2, 0
	blt	t0, a6, .LBB3_33
	j	.LBB3_45
.LBB3_32:
	mv	t0, t5
	li	t2, 0
	bge	t5, a6, .LBB3_45
.LBB3_33:                               # %bb_17.i.preheader
	sub	t3, a6, t0
	add	t4, a0, t0
	mv	t5, t0
.LBB3_34:                               # %bb_17.i
                                        # =>This Inner Loop Header: Depth=1
	srai	t6, t5, 31
	sltu	s0, t5, a1
	seqz	t6, t6
	and	t6, t6, s0
	beqz	t6, .LBB3_79
# %bb.35:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit76.i"
                                        #   in Loop: Header=BB3_34 Depth=1
	lbu	t6, 0(t4)
	addi	t6, t6, -10
	seqz	t6, t6
	addi	t3, t3, -1
	add	t2, t2, t6
	addi	t5, t5, 1
	addi	t4, t4, 1
	bnez	t3, .LBB3_34
# %bb.36:                               # %bb_24.preheader.i
	li	t3, 17
	blt	t2, t3, .LBB3_45
# %bb.37:
	li	t4, 10
	j	.LBB3_39
.LBB3_38:                               # %"blood$edit_edit.line_end$8f8ce482c9c3244c447414afa62fa744.exit.i"
                                        #   in Loop: Header=BB3_39 Depth=1
	addi	t0, t0, 1
	addi	t2, t5, -1
	bge	t3, t5, .LBB3_44
.LBB3_39:                               # %bb_26.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_40 Depth 2
	mv	t5, t2
	bge	t0, a7, .LBB3_38
.LBB3_40:                               # %bb_3.i146.i
                                        #   Parent Loop BB3_39 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srai	t2, t0, 31
	sltu	t6, t0, a1
	seqz	t2, t2
	and	t2, t2, t6
	beqz	t2, .LBB3_79
# %bb.41:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i149.i"
                                        #   in Loop: Header=BB3_40 Depth=2
	add	t2, a0, t0
	lbu	t2, 0(t2)
	beq	t2, t4, .LBB3_38
# %bb.42:                               # %bb_5.i.i
                                        #   in Loop: Header=BB3_40 Depth=2
	addi	t0, t0, 1
	bne	a7, t0, .LBB3_40
# %bb.43:                               #   in Loop: Header=BB3_39 Depth=1
	mv	t0, a7
	j	.LBB3_38
.LBB3_44:
	li	t2, 16
.LBB3_45:                               # %bb_28.i
	li	t3, 0
	bge	a6, t1, .LBB3_49
# %bb.46:                               # %bb_3.i153.i.preheader
	sub	t1, t1, a6
	add	t4, a0, a6
	mv	t5, a6
.LBB3_47:                               # %bb_3.i153.i
                                        # =>This Inner Loop Header: Depth=1
	srai	t6, t5, 31
	sltu	s0, t5, a1
	seqz	t6, t6
	and	t6, t6, s0
	beqz	t6, .LBB3_79
# %bb.48:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i157.i"
                                        #   in Loop: Header=BB3_47 Depth=1
	lbu	t6, 0(t4)
	addi	t6, t6, -9
	snez	t6, t6
	addi	t6, t6, -1
	andi	t6, t6, 3
	or	t3, t3, t6
	addi	t1, t1, -1
	addi	t3, t3, 1
	addi	t5, t5, 1
	addi	t4, t4, 1
	bnez	t1, .LBB3_47
.LBB3_49:                               # %"blood$edit_edit.column_of$b152618fd2b1219445ca50a4b7e50da7.exit.i"
	li	t1, 3
	beq	a3, t1, .LBB3_91
# %bb.50:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit105.i"
	lw	t1, 12(a2)
	addi	t4, t1, 41
	slt	t5, t3, t1
	slt	t4, t4, t3
	or	t4, t5, t4
	beqz	t4, .LBB3_52
# %bb.51:
	slti	t1, t3, 42
	addi	t4, t3, -30
	addi	t1, t1, -1
	and	t1, t1, t4
.LBB3_52:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit105.i"
	li	t4, 8
	sw	t0, 8(a2)
	sw	t1, 12(a2)
	bgeu	t4, a3, .LBB3_90
# %bb.53:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit112.i"
	sub	t3, t3, t1
	li	t4, 9
	sw	t3, 32(a2)
	beq	a3, t4, .LBB3_90
# %bb.54:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit119.i"
	sw	t2, 36(a2)
	addi	t2, a4, 1
	addi	t3, a4, 1463
	li	t4, 32
	li	t5, 15
.LBB3_55:                               # %bb_45.i
                                        # =>This Inner Loop Header: Depth=1
	sb	t4, -1(t2)
	sb	t5, 0(t2)
	addi	t2, t2, 2
	bne	t2, t3, .LBB3_55
# %bb.56:                               # %bb_48.preheader.i
	bge	t0, a7, .LBB3_80
# %bb.57:                               # %bb_52.i.preheader
	srai	t2, t0, 31
	beqz	t2, .LBB3_59
# %bb.58:                               # %bb_52.i.preheader
	li	t2, 1
	j	.LBB3_60
.LBB3_59:
	sltu	t2, t0, a1
	xori	t2, t2, 1
.LBB3_60:                               # %bb_52.i.preheader
	bnez	t2, .LBB3_79
# %bb.61:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit69.i.preheader"
	li	t3, 0
	li	t4, 0
	li	t5, 10
	li	t6, 17
	li	s0, 42
	li	s1, 9
	li	s2, 43
	li	s3, 94
.LBB3_62:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit69.i"
                                        # =>This Inner Loop Header: Depth=1
	add	s4, a0, t0
	lbu	s4, 0(s4)
	bne	s4, t5, .LBB3_64
# %bb.63:                               # %bb_55.i
                                        #   in Loop: Header=BB3_62 Depth=1
	li	t3, 0
	li	t4, 0
	addi	t2, t2, 1
	addi	t0, t0, 1
	blt	t0, a7, .LBB3_77
	j	.LBB3_80
.LBB3_64:                               # %bb_56.i
                                        #   in Loop: Header=BB3_62 Depth=1
	xori	s5, s4, 35
	or	s5, t3, s5
	seqz	s6, s5
	sub	s5, t3, t1
	or	t4, s6, t4
	bltu	s0, s5, .LBB3_76
# %bb.65:                               # %bb_56.i
                                        #   in Loop: Header=BB3_62 Depth=1
	beq	s4, s1, .LBB3_76
# %bb.66:                               # %bb_68.i
                                        #   in Loop: Header=BB3_62 Depth=1
	mul	s6, t2, s2
	add	s5, s6, s5
	slli	s5, s5, 1
	srai	s6, s5, 31
	sltu	s7, s5, a5
	seqz	s6, s6
	and	s7, s6, s7
	beqz	s7, .LBB3_92
# %bb.67:                               # %idx_ok_17.i
                                        #   in Loop: Header=BB3_62 Depth=1
	li	s7, 32
	beq	s4, s7, .LBB3_69
# %bb.68:                               # %idx_ok_17.i
                                        #   in Loop: Header=BB3_62 Depth=1
	li	s7, 63
.LBB3_69:                               # %idx_ok_17.i
                                        #   in Loop: Header=BB3_62 Depth=1
	addi	s9, s4, -33
	mv	s8, s4
	bltu	s9, s3, .LBB3_71
# %bb.70:                               # %idx_ok_17.i
                                        #   in Loop: Header=BB3_62 Depth=1
	mv	s8, s7
.LBB3_71:                               # %idx_ok_17.i
                                        #   in Loop: Header=BB3_62 Depth=1
	ori	s7, s5, 1
	sltu	s9, s7, a5
	and	s6, s6, s9
	add	s5, a4, s5
	sb	s8, 0(s5)
	beqz	s6, .LBB3_93
# %bb.72:                               # %idx_ok_19.i
                                        #   in Loop: Header=BB3_62 Depth=1
	andi	s5, t4, 1
	bnez	s5, .LBB3_74
# %bb.73:                               # %idx_ok_19.i
                                        #   in Loop: Header=BB3_62 Depth=1
	li	s5, 15
	j	.LBB3_75
.LBB3_74:                               #   in Loop: Header=BB3_62 Depth=1
	li	s5, 8
.LBB3_75:                               # %idx_ok_19.i
                                        #   in Loop: Header=BB3_62 Depth=1
	add	s7, a4, s7
	sb	s5, 0(s7)
.LBB3_76:                               # %bb_84.i
                                        #   in Loop: Header=BB3_62 Depth=1
	addi	s4, s4, -9
	snez	s4, s4
	addi	s4, s4, -1
	andi	s4, s4, 3
	or	t3, t3, s4
	addi	t3, t3, 1
	addi	t0, t0, 1
	bge	t0, a7, .LBB3_80
.LBB3_77:                               # %bb_85.i
                                        #   in Loop: Header=BB3_62 Depth=1
	bge	t2, t6, .LBB3_80
# %bb.78:                               # %bb_52.i
                                        #   in Loop: Header=BB3_62 Depth=1
	srai	s4, t0, 31
	sltu	s5, t0, a1
	seqz	s4, s4
	and	s4, s4, s5
	bnez	s4, .LBB3_62
.LBB3_79:                               # %idx_trap_0.i.i.i
	lui	a0, 123623
	addi	a0, a0, -889
	li	a1, 1
	call	__blood_trap_bounds_check_id
.LBB3_80:                               # %bb_87.preheader.i
	blez	a6, .LBB3_89
# %bb.81:                               # %bb_89.i.preheader
	addi	a6, a6, -1
	mv	a4, a1
	bltu	a1, a6, .LBB3_83
# %bb.82:                               # %bb_89.i.preheader
	mv	a4, a6
.LBB3_83:                               # %bb_89.i.preheader
	add	a4, a4, a0
	addi	a5, a4, 1
	li	a4, 1
.LBB3_84:                               # %bb_89.i
                                        # =>This Inner Loop Header: Depth=1
	beqz	a1, .LBB3_79
# %bb.85:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i"
                                        #   in Loop: Header=BB3_84 Depth=1
	lbu	a6, 0(a0)
	addi	a0, a0, 1
	addi	a6, a6, -10
	seqz	a6, a6
	add	a4, a4, a6
	addi	a1, a1, -1
	bne	a0, a5, .LBB3_84
# %bb.86:                               # %bb_95.i
	li	a0, 10
	bgeu	a0, a3, .LBB3_90
.LBB3_87:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit126.i"
	sw	a4, 40(a2)
.LBB3_88:                               # %"blood$edit_edit.edit_draw$38170caeff8942cb98dbe03add4088d4.exit"
	lw	s0, 44(sp)                      # 4-byte Folded Reload
	lw	s1, 40(sp)                      # 4-byte Folded Reload
	lw	s2, 36(sp)                      # 4-byte Folded Reload
	lw	s3, 32(sp)                      # 4-byte Folded Reload
	lw	s4, 28(sp)                      # 4-byte Folded Reload
	lw	s5, 24(sp)                      # 4-byte Folded Reload
	lw	s6, 20(sp)                      # 4-byte Folded Reload
	lw	s7, 16(sp)                      # 4-byte Folded Reload
	lw	s8, 12(sp)                      # 4-byte Folded Reload
	lw	s9, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB3_89:
	li	a4, 1
	li	a0, 10
	bltu	a0, a3, .LBB3_87
.LBB3_90:                               # %idx_trap_1.i109.i
	lui	a0, 90200
	addi	a0, a0, 1822
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB3_91:                               # %idx_trap_0.i78.i
	lui	a0, 222223
	addi	a0, a0, 1548
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB3_92:                               # %idx_trap_17.i
	lui	a0, 475459
	addi	a0, a0, -1213
	li	a1, 260
	call	__blood_trap_bounds_check_id
.LBB3_93:                               # %idx_trap_19.i
	lui	a0, 475459
	addi	a0, a0, -1213
	li	a1, 281
	call	__blood_trap_bounds_check_id
.LBB3_94:                               # %dswok0_trap
	lui	a0, 475459
	addi	a0, a0, -1213
	li	a1, -1
	call	__blood_trap_assertion_failed_id
.Lfunc_end3:
	.size	edit_draw, .Lfunc_end3-edit_draw
                                        # -- End function
	.globl	edit_key                        # -- Begin function edit_key
	.p2align	2
	.type	edit_key,@function
edit_key:                               # @edit_key
# %bb.0:                                # %entry
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	bltz	a1, .LBB4_71
# %bb.1:                                # %entry
	add	a5, a0, a1
	sltu	a6, a5, a0
	bnez	a6, .LBB4_71
# %bb.2:                                # %dswok0
	seqz	a6, a1
	snez	a7, a0
	or	a7, a7, a6
	beqz	a7, .LBB4_71
# %bb.3:                                # %psok0
	srli	a7, a3, 29
	sw	a0, 24(sp)
	sw	a1, 32(sp)
	sw	zero, 36(sp)
	bnez	a7, .LBB4_71
# %bb.4:                                # %psok0
	slli	t0, a3, 2
	add	a7, t0, a2
	srli	t1, a3, 30
	sltu	t0, a7, t0
	add	t0, t1, t0
	bnez	t0, .LBB4_71
# %bb.5:                                # %dswok1
	seqz	t0, a3
	snez	t1, a2
	or	t1, t1, t0
	beqz	t1, .LBB4_71
# %bb.6:                                # %psok1
	sltu	a7, a0, a7
	sltu	a5, a2, a5
	and	a5, a5, a7
	xori	a5, a5, 1
	or	a6, t0, a6
	or	a5, a6, a5
	sw	a2, 8(sp)
	sw	a3, 16(sp)
	sw	zero, 20(sp)
	beqz	a5, .LBB4_71
# %bb.7:                                # %djok0_1
	li	a5, 6
	bgeu	a5, a3, .LBB4_69
# %bb.8:                                # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit.i"
	lw	a6, 24(a2)
	li	a7, 2
	zext.b	a5, a4
	beq	a6, a7, .LBB4_12
# %bb.9:                                # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit.i"
	li	a0, 1
	bne	a6, a0, .LBB4_15
# %bb.10:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit.i"
	addi	a0, a5, -91
	addi	a1, a5, -79
	seqz	a0, a0
	seqz	a1, a1
	or	a0, a0, a1
	slli	a0, a0, 1
	li	a1, 7
	sw	a0, 24(a2)
	beq	a3, a1, .LBB4_70
# %bb.11:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit41.i"
	li	a0, 0
	sw	zero, 28(a2)
	j	.LBB4_40
.LBB4_12:                               # %bb_16.i
	addi	a6, a5, -48
	li	a7, 9
	bltu	a7, a6, .LBB4_19
# %bb.13:                               # %bb_21.i
	li	a0, 7
	beq	a3, a0, .LBB4_69
# %bb.14:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit48.i"
	li	a0, 0
	lw	a1, 28(a2)
	slli	a3, a1, 1
	slli	a1, a1, 3
	add	a1, a1, a3
	add	a1, a4, a1
	addi	a1, a1, 208
	zext.b	a1, a1
	sw	a1, 28(a2)
	j	.LBB4_40
.LBB4_15:                               # %bb_28.i
	li	a1, 19
	beq	a5, a1, .LBB4_40
# %bb.16:                               # %bb_28.i
	li	a0, 24
	beq	a5, a0, .LBB4_24
# %bb.17:                               # %bb_28.i
	li	a0, 27
	bne	a5, a0, .LBB4_25
# %bb.18:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit62.i"
	li	a0, 0
	li	a1, 1
	sw	a1, 24(a2)
	j	.LBB4_40
.LBB4_19:                               # %bb_23.i
	li	a4, 59
	beq	a5, a4, .LBB4_39
# %bb.20:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit47.i.i"
	li	a4, 7
	sw	zero, 24(a2)
	beq	a3, a4, .LBB4_69
# %bb.21:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit41.i.i"
	li	a3, 66
	beq	a5, a3, .LBB4_29
# %bb.22:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit41.i.i"
	li	a3, 65
	bne	a5, a3, .LBB4_30
# %bb.23:                               # %bb_2.i.i
	addi	a3, sp, 8
	li	a4, -1
	j	.LBB4_38
.LBB4_24:                               # %common.ret.fold.split.i
	li	a0, 2
	j	.LBB4_40
.LBB4_25:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit69.i"
	li	a0, -1
	li	a1, 127
	sw	a0, 20(a2)
	beq	a5, a1, .LBB4_28
# %bb.26:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit69.i"
	li	a0, 13
	beq	a5, a0, .LBB4_32
# %bb.27:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit69.i"
	li	a0, 8
	bne	a5, a0, .LBB4_33
.LBB4_28:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit34.i"
	lw	a2, 4(a2)
	addi	a2, a2, -1
	addi	a0, sp, 24
	addi	a1, sp, 8
	call	blood$edit_edit.remove$09000aac989b9e4ec3ed1d4afd69bf72
	j	.LBB4_39
.LBB4_29:                               # %bb_6.i.i
	addi	a3, sp, 8
	li	a4, 1
	j	.LBB4_38
.LBB4_30:                               # %bb_8.i.i
	lw	a3, 28(a2)
	xori	a6, a5, 126
	xori	a4, a3, 5
	or	a4, a6, a4
	bnez	a4, .LBB4_36
# %bb.31:                               # %bb_12.i.i
	addi	a3, sp, 8
	li	a4, -16
	j	.LBB4_38
.LBB4_32:                               # %bb_51.i
	addi	a0, sp, 24
	addi	a1, sp, 8
	li	a2, 10
	j	.LBB4_35
.LBB4_33:                               # %bb_52.i
	addi	a0, a5, -9
	sltiu	a1, a5, 32
	sltiu	a0, a0, 2
	xori	a1, a1, 1
	or	a0, a0, a1
	beqz	a0, .LBB4_40
# %bb.34:                               # %bb_62.i
	addi	a0, sp, 24
	addi	a1, sp, 8
	mv	a2, a5
.LBB4_35:                               # %"blood$edit_edit.edit_key$d2df4bb602d17e2239d9a461dd561a7f.exit"
	call	blood$edit_edit.insert$0766582174979ced6ba633321ef1a0c7
	j	.LBB4_39
.LBB4_36:                               # %bb_14.i.i
	xori	a4, a3, 6
	or	a4, a6, a4
	bnez	a4, .LBB4_41
# %bb.37:                               # %bb_18.i.i
	addi	a3, sp, 8
	li	a4, 16
.LBB4_38:                               # %"blood$edit_edit.edit_key$d2df4bb602d17e2239d9a461dd561a7f.exit"
	li	a2, 0
	call	blood$edit_edit.go_lines$977b791197eb7d65bd6eae4f8e8e4075
.LBB4_39:                               # %"blood$edit_edit.edit_key$d2df4bb602d17e2239d9a461dd561a7f.exit"
	li	a0, 0
.LBB4_40:                               # %"blood$edit_edit.edit_key$d2df4bb602d17e2239d9a461dd561a7f.exit"
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB4_41:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit.i.i"
	lw	a4, 4(a2)
	li	a7, -1
	li	t0, 67
	sw	a7, 20(a2)
	bne	a5, t0, .LBB4_44
# %bb.42:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit36.i.i"
	lw	a0, 0(a2)
	bge	a4, a0, .LBB4_39
# %bb.43:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit54.i.i"
	li	a0, 0
	addi	a4, a4, 1
	sw	a4, 4(a2)
	j	.LBB4_40
.LBB4_44:                               # %bb_26.i.i
	addi	a7, a5, -68
	snez	a7, a7
	slti	t0, a4, 1
	or	a7, a7, t0
	bnez	a7, .LBB4_46
# %bb.45:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit61.i.i"
	li	a0, 0
	addi	a4, a4, -1
	sw	a4, 4(a2)
	j	.LBB4_40
.LBB4_46:                               # %bb_32.i.i
	li	a7, 72
	bne	a5, a7, .LBB4_52
.LBB4_47:                               # %bb_52.i.i
	srai	a7, a4, 31
	and	a7, a4, a7
	blez	a4, .LBB4_57
# %bb.48:
	li	t0, 10
	li	t1, 2
	mv	t2, a4
.LBB4_49:                               # %bb_3.i.i.i
                                        # =>This Inner Loop Header: Depth=1
	mv	t3, t2
	addi	t2, t2, -1
	bgeu	t2, a1, .LBB4_72
# %bb.50:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i.i.i"
                                        #   in Loop: Header=BB4_49 Depth=1
	add	t4, a0, t3
	lbu	t4, -1(t4)
	beq	t4, t0, .LBB4_56
# %bb.51:                               # %bb_1.i.i.i
                                        #   in Loop: Header=BB4_49 Depth=1
	bge	t3, t1, .LBB4_49
	j	.LBB4_57
.LBB4_52:                               # %bb_36.i.i
	li	a7, 126
	bne	a5, a7, .LBB4_55
# %bb.53:                               # %bb_48.i.i
	li	a7, 7
	beq	a3, a7, .LBB4_47
# %bb.54:                               # %bb_48.i.i
	li	a7, 1
	beq	a3, a7, .LBB4_47
	j	.LBB4_59
.LBB4_55:                               # %bb_54.thread99.i.i
	li	a7, 70
	bne	a5, a7, .LBB4_39
	j	.LBB4_60
.LBB4_56:
	mv	a7, t3
.LBB4_57:                               # %bb_54.i.i
	li	t0, 70
	sw	a7, 4(a2)
	beq	a5, t0, .LBB4_60
# %bb.58:                               # %bb_58.i.i
	li	a7, 126
	bne	a5, a7, .LBB4_39
.LBB4_59:                               # %bb_70.i.i
	addi	a5, a3, -4
	andi	a5, a5, -5
	bnez	a5, .LBB4_67
.LBB4_60:                               # %"blood$edit_edit.get$5076aba03c1078a5c850518b59a55b9c.exit.i.i"
	lw	a7, 0(a2)
	mv	a5, a4
	bge	a4, a7, .LBB4_66
# %bb.61:                               # %bb_3.i78.i.i.preheader
	li	t0, 10
	mv	a5, a4
.LBB4_62:                               # %bb_3.i78.i.i
                                        # =>This Inner Loop Header: Depth=1
	srai	t1, a5, 31
	sltu	t2, a5, a1
	seqz	t1, t1
	and	t1, t1, t2
	beqz	t1, .LBB4_72
# %bb.63:                               # %"blood$edit_edit.at$e77c7c6999924dca25ab324f53d9cb9e.exit.i81.i.i"
                                        #   in Loop: Header=BB4_62 Depth=1
	add	t1, a0, a5
	lbu	t1, 0(t1)
	beq	t1, t0, .LBB4_66
# %bb.64:                               # %bb_5.i.i.i
                                        #   in Loop: Header=BB4_62 Depth=1
	addi	a5, a5, 1
	bne	a7, a5, .LBB4_62
# %bb.65:
	mv	a5, a7
.LBB4_66:                               # %"blood$edit_edit.set$faa29540b96426293985efebb2a83ba0.exit75.i.i"
	sw	a5, 4(a2)
.LBB4_67:                               # %bb_76.i.i
	xori	a0, a3, 3
	or	a0, a6, a0
	bnez	a0, .LBB4_39
# %bb.68:                               # %bb_80.i.i
	addi	a0, sp, 24
	addi	a1, sp, 8
	mv	a2, a4
	call	blood$edit_edit.remove$09000aac989b9e4ec3ed1d4afd69bf72
	j	.LBB4_39
.LBB4_69:                               # %idx_trap_0.i.i
	lui	a0, 222223
	addi	a0, a0, 1548
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB4_70:                               # %idx_trap_1.i38.i
	lui	a0, 90200
	addi	a0, a0, 1822
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB4_71:                               # %dswok0_trap
	lui	a0, 134738
	addi	a0, a0, 626
	li	a1, -1
	call	__blood_trap_assertion_failed_id
.LBB4_72:                               # %idx_trap_0.i.i.i.i
	lui	a0, 123623
	addi	a0, a0, -889
	li	a1, 1
	call	__blood_trap_bounds_check_id
.Lfunc_end4:
	.size	edit_key, .Lfunc_end4-edit_key
                                        # -- End function
	.hidden	__blood_trap_assertion_failed_id
	.hidden	__blood_trap_bounds_check_id
	.section	".note.GNU-stack","",@progbits
