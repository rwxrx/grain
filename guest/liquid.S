	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_zmmul1p0_zaamo1p0_zalrsc1p0"
	.file	"blood"
	.text
	.p2align	2                               # -- Begin function blood$liquid_liquid.throw$a3de8c1bee297405e751a4bb443d714e
	.type	blood$liquid_liquid.throw$a3de8c1bee297405e751a4bb443d714e,@function
blood$liquid_liquid.throw$a3de8c1bee297405e751a4bb443d714e: # @"blood$liquid_liquid.throw$a3de8c1bee297405e751a4bb443d714e"
# %bb.0:                                # %entry_alloca
	lw	a7, 8(a0)
	li	a6, 208
	bgeu	a6, a7, .LBB0_43
# %bb.1:                                # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit"
	lw	t0, 0(a0)
	lw	t1, 832(t0)
	beqz	t1, .LBB0_35
# %bb.2:                                # %bb_8
	li	a6, 214
	bltu	a7, a6, .LBB0_43
# %bb.3:                                # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.1"
	lw	a6, 852(t0)
	beqz	a6, .LBB0_25
# %bb.4:                                # %bb_8.1
	li	a6, 219
	bltu	a7, a6, .LBB0_43
# %bb.5:                                # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.2"
	lw	a6, 872(t0)
	beqz	a6, .LBB0_26
# %bb.6:                                # %bb_8.2
	li	a6, 224
	bltu	a7, a6, .LBB0_43
# %bb.7:                                # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.3"
	lw	a6, 892(t0)
	beqz	a6, .LBB0_27
# %bb.8:                                # %bb_8.3
	li	a6, 229
	bltu	a7, a6, .LBB0_43
# %bb.9:                                # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.4"
	lw	a6, 912(t0)
	beqz	a6, .LBB0_28
# %bb.10:                               # %bb_8.4
	li	a6, 234
	bltu	a7, a6, .LBB0_43
# %bb.11:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.5"
	lw	a6, 932(t0)
	beqz	a6, .LBB0_29
# %bb.12:                               # %bb_8.5
	li	a6, 239
	bltu	a7, a6, .LBB0_43
# %bb.13:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.6"
	lw	a6, 952(t0)
	beqz	a6, .LBB0_30
# %bb.14:                               # %bb_8.6
	li	a6, 244
	bltu	a7, a6, .LBB0_43
# %bb.15:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.7"
	lw	a6, 972(t0)
	beqz	a6, .LBB0_31
# %bb.16:                               # %bb_8.7
	li	a6, 249
	bltu	a7, a6, .LBB0_43
# %bb.17:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.8"
	lw	a6, 992(t0)
	beqz	a6, .LBB0_32
# %bb.18:                               # %bb_8.8
	li	a6, 254
	bltu	a7, a6, .LBB0_43
# %bb.19:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.9"
	lw	a6, 1012(t0)
	beqz	a6, .LBB0_33
# %bb.20:                               # %bb_8.9
	li	a6, 259
	bltu	a7, a6, .LBB0_43
# %bb.21:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.10"
	lw	a6, 1032(t0)
	beqz	a6, .LBB0_34
# %bb.22:                               # %bb_8.10
	li	a6, 264
	bltu	a7, a6, .LBB0_43
# %bb.23:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.11"
	lw	a6, 1052(t0)
	bnez	a6, .LBB0_41
# %bb.24:
	li	a6, 263
	j	.LBB0_35
.LBB0_25:
	li	a6, 213
	j	.LBB0_35
.LBB0_26:
	li	a6, 218
	j	.LBB0_35
.LBB0_27:
	li	a6, 223
	j	.LBB0_35
.LBB0_28:
	li	a6, 228
	j	.LBB0_35
.LBB0_29:
	li	a6, 233
	j	.LBB0_35
.LBB0_30:
	li	a6, 238
	j	.LBB0_35
.LBB0_31:
	li	a6, 243
	j	.LBB0_35
.LBB0_32:
	li	a6, 248
	j	.LBB0_35
.LBB0_33:
	li	a6, 253
	j	.LBB0_35
.LBB0_34:
	li	a6, 258
.LBB0_35:                               # %bb_6
	lw	a7, 8(a0)
	lw	t0, 12(a0)
	sltu	t1, a6, a7
	snez	t0, t0
	or	t1, t1, t0
	beqz	t1, .LBB0_42
# %bb.36:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit40"
	lw	a0, 0(a0)
	addi	t1, a6, 1
	slli	t2, a6, 2
	sltu	t3, t1, a7
	add	t2, a0, t2
	or	t3, t3, t0
	sw	a1, 0(t2)
	beqz	t3, .LBB0_42
# %bb.37:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit32"
	addi	a1, a6, 2
	slli	t1, t1, 2
	sltu	t2, a1, a7
	add	t1, a0, t1
	or	t2, t2, t0
	sw	a2, 0(t1)
	beqz	t2, .LBB0_42
# %bb.38:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit24"
	addi	a2, a6, 3
	slli	a1, a1, 2
	sltu	t1, a2, a7
	add	a1, a0, a1
	or	t1, t1, t0
	sw	a3, 0(a1)
	beqz	t1, .LBB0_42
# %bb.39:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit16"
	addi	a6, a6, 4
	slli	a2, a2, 2
	sltu	a1, a6, a7
	add	a2, a0, a2
	or	a1, a1, t0
	sw	a4, 0(a2)
	beqz	a1, .LBB0_44
# %bb.40:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit"
	slli	a6, a6, 2
	add	a0, a0, a6
	sw	a5, 0(a0)
.LBB0_41:                               # %common.ret
	ret
.LBB0_42:                               # %idx_trap_1.i37
	lui	a0, 38370
	addi	a0, a0, 1101
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB0_43:                               # %idx_trap_0.i
	lui	a0, 209351
	addi	a0, a0, 167
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB0_44:                               # %idx_trap_1.i
	lui	a0, 38370
	addi	a0, a0, 1101
	call	__blood_trap_bounds_check_id
.Lfunc_end0:
	.size	blood$liquid_liquid.throw$a3de8c1bee297405e751a4bb443d714e, .Lfunc_end0-blood$liquid_liquid.throw$a3de8c1bee297405e751a4bb443d714e
                                        # -- End function
	.globl	liquid_frame                    # -- Begin function liquid_frame
	.p2align	2
	.type	liquid_frame,@function
liquid_frame:                           # @liquid_frame
# %bb.0:                                # %entry
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	sw	s6, 64(sp)                      # 4-byte Folded Spill
	sw	s7, 60(sp)                      # 4-byte Folded Spill
	sw	s8, 56(sp)                      # 4-byte Folded Spill
	sw	s9, 52(sp)                      # 4-byte Folded Spill
	sw	s10, 48(sp)                     # 4-byte Folded Spill
	sw	s11, 44(sp)                     # 4-byte Folded Spill
	mv	s1, a2
	srli	a2, a1, 29
	bnez	a2, .LBB1_160
# %bb.1:                                # %entry
	mv	s0, a4
	mv	s2, a0
	slli	a2, a1, 2
	add	a0, a2, a0
	srli	a4, a1, 30
	sltu	a2, a0, a2
	add	a2, a4, a2
	bnez	a2, .LBB1_160
# %bb.2:                                # %dswok0
	seqz	a2, a1
	snez	a4, s2
	or	a4, a4, a2
	beqz	a4, .LBB1_160
# %bb.3:                                # %psok0
	sw	s2, 24(sp)
	sw	a1, 32(sp)
	sw	zero, 36(sp)
	bltz	a3, .LBB1_160
# %bb.4:                                # %psok0
	add	a4, s1, a3
	sltu	a7, a4, s1
	bnez	a7, .LBB1_160
# %bb.5:                                # %dswok1
	seqz	a7, a3
	snez	t0, s1
	or	t0, t0, a7
	beqz	t0, .LBB1_160
# %bb.6:                                # %psok1
	bltz	a5, .LBB1_160
# %bb.7:                                # %psok1
	add	t0, s0, a5
	sltu	t1, t0, s0
	bnez	t1, .LBB1_160
# %bb.8:                                # %dswok2
	seqz	t1, a5
	snez	t2, s0
	or	t2, t2, t1
	beqz	t2, .LBB1_160
# %bb.9:                                # %psok2
	sltu	t2, s2, a4
	sltu	t3, s1, a0
	and	t2, t2, t3
	xori	t2, t2, 1
	or	t3, a7, a2
	or	t2, t3, t2
	beqz	t2, .LBB1_160
# %bb.10:                               # %djok0_1
	sltu	t2, s2, t0
	sltu	a0, s0, a0
	and	a0, a0, t2
	xori	a0, a0, 1
	or	a2, t1, a2
	or	a0, a2, a0
	beqz	a0, .LBB1_160
# %bb.11:                               # %djok0_2
	sltu	a0, s1, t0
	sltu	a2, s0, a4
	and	a0, a2, a0
	xori	a0, a0, 1
	or	a2, t1, a7
	or	a0, a2, a0
	beqz	a0, .LBB1_160
# %bb.12:                               # %djok1_2
	xori	a0, a1, 288
	xori	a2, a3, 1548
	lui	a1, 1
	or	a0, a0, a2
	xor	a5, a5, a1
	or	a0, a0, a5
	bnez	a0, .LBB1_19
# %bb.13:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit79.i"
	lw	a0, 0(s2)
	addi	s9, a1, -1696
	addi	t5, s9, 1695
	bnez	a0, .LBB1_17
# %bb.14:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit.i"
	li	a1, 0
	ori	a2, a6, 1
	sw	a2, 4(s2)
	addi	a2, s2, 448
	lui	a3, 4
	addi	a3, a3, -384
	li	a4, 43
.LBB1_15:                               # %bb_18.i
                                        # =>This Inner Loop Header: Depth=1
	mul	a5, a0, a1
	and	a5, a5, t5
	sw	a3, -384(a2)
	add	a5, a5, s9
	addi	a1, a1, 1
	sw	a5, 0(a2)
	addi	a0, a0, 1741
	addi	a2, a2, 4
	bne	a1, a4, .LBB1_15
# %bb.16:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit517.loopexit.i"
	lw	a0, 0(s2)
.LBB1_17:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit101.i.i"
	addi	a1, a0, 1
	slli	a0, a1, 2
	lui	a2, 16
	add	a0, a0, a1
	andi	a0, a0, 1023
	li	a3, 512
	sw	a1, 0(s2)
	addi	t3, a2, -808
	bltu	a0, a3, .LBB1_21
# %bb.18:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit101.i.i"
	li	a1, 767
	sub	a0, a1, a0
	j	.LBB1_22
.LBB1_19:
	li	a0, 0
.LBB1_20:                               # %"blood$liquid_liquid.liquid_frame$ed3ded051ed8f65f07ae1a5b85085d1f.exit"
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 72(sp)                      # 4-byte Folded Reload
	lw	s5, 68(sp)                      # 4-byte Folded Reload
	lw	s6, 64(sp)                      # 4-byte Folded Reload
	lw	s7, 60(sp)                      # 4-byte Folded Reload
	lw	s8, 56(sp)                      # 4-byte Folded Reload
	lw	s9, 52(sp)                      # 4-byte Folded Reload
	lw	s10, 48(sp)                     # 4-byte Folded Reload
	lw	s11, 44(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.LBB1_21:
	add	a0, a0, t3
	addi	a0, a0, 552
.LBB1_22:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit101.i.i"
	slli	a1, a0, 1
	add	a0, a1, a0
	slli	a1, a0, 16
	addi	s7, s2, 448
	srli	a2, a1, 31
	addi	a1, s2, 256
	add	a0, a0, a2
	li	a2, -224
	slli	a0, a0, 16
	lui	a3, 629146
	srai	a0, a0, 17
	addi	a3, a3, -1639
	li	a4, -182
.LBB1_23:                               # %bb_11.i.i
                                        # =>This Inner Loop Header: Depth=1
	beqz	a2, .LBB1_53
# %bb.24:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit140.i.i"
                                        #   in Loop: Header=BB1_23 Depth=1
	lw	a5, -188(a1)
	lw	a6, -192(a1)
	sub	a5, a0, a5
	add	a5, a5, a6
	lw	a6, 0(a1)
	srai	a7, a5, 31
	srli	a7, a7, 30
	add	a5, a5, a7
	srai	a5, a5, 2
	add	a5, a5, a6
	mulh	a6, a5, a3
	srli	a7, a6, 31
	srai	a6, a6, 3
	add	a6, a6, a7
	add	a5, a6, a5
	addi	a2, a2, 1
	sw	a5, 0(a1)
	addi	a1, a1, 4
	bne	a2, a4, .LBB1_23
# %bb.25:                               # %bb_16.i.i.preheader
	li	a7, 0
	addi	a1, s2, 256
	li	a2, 64
	li	a4, 1
	li	a3, 106
	slli	a4, a4, 11
	li	a5, 107
	li	a6, 288
	j	.LBB1_27
.LBB1_26:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.i.i"
                                        #   in Loop: Header=BB1_27 Depth=1
	sw	a7, -192(a1)
	addi	a2, a2, 1
	addi	a1, a1, 4
	mv	a7, t0
	beq	a2, a5, .LBB1_35
.LBB1_27:                               # %bb_16.i.i
                                        # =>This Inner Loop Header: Depth=1
	bne	a2, a3, .LBB1_29
# %bb.28:                               #   in Loop: Header=BB1_27 Depth=1
	li	t0, 0
	j	.LBB1_31
.LBB1_29:                               # %bb_19.i.i
                                        #   in Loop: Header=BB1_27 Depth=1
	bgeu	a2, a6, .LBB1_53
# %bb.30:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit74.i.i"
                                        #   in Loop: Header=BB1_27 Depth=1
	lw	t0, 0(a1)
.LBB1_31:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.i.i"
                                        #   in Loop: Header=BB1_27 Depth=1
	lw	t1, -192(a1)
	sub	a7, a7, t0
	add	a7, a7, t1
	blt	a4, a7, .LBB1_33
# %bb.32:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.i.i"
                                        #   in Loop: Header=BB1_27 Depth=1
	mv	a7, a4
.LBB1_33:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.i.i"
                                        #   in Loop: Header=BB1_27 Depth=1
	lui	t1, 14
	blt	a7, t1, .LBB1_26
# %bb.34:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.i.i"
                                        #   in Loop: Header=BB1_27 Depth=1
	lui	a7, 14
	j	.LBB1_26
.LBB1_35:                               # %bb_11.1.i.i.preheader
	addi	a1, s2, 256
	li	a2, -224
	lui	a3, 629146
	addi	a3, a3, -1639
	li	a4, -182
.LBB1_36:                               # %bb_11.1.i.i
                                        # =>This Inner Loop Header: Depth=1
	beqz	a2, .LBB1_53
# %bb.37:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit140.1.i.i"
                                        #   in Loop: Header=BB1_36 Depth=1
	lw	a5, -188(a1)
	lw	a6, -192(a1)
	sub	a5, a0, a5
	add	a5, a5, a6
	lw	a6, 0(a1)
	srai	a7, a5, 31
	srli	a7, a7, 30
	add	a5, a5, a7
	srai	a5, a5, 2
	add	a5, a5, a6
	mulh	a6, a5, a3
	srli	a7, a6, 31
	srai	a6, a6, 3
	add	a6, a6, a7
	add	a5, a6, a5
	addi	a2, a2, 1
	sw	a5, 0(a1)
	addi	a1, a1, 4
	bne	a2, a4, .LBB1_36
# %bb.38:                               # %bb_16.1.i.i.preheader
	li	a0, 0
	li	a7, 0
	addi	a1, s2, 256
	li	a2, 64
	li	a4, 1
	li	a3, 106
	slli	a4, a4, 11
	li	a5, 107
	li	a6, 287
	j	.LBB1_40
.LBB1_39:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.1.i.i"
                                        #   in Loop: Header=BB1_40 Depth=1
	sw	a7, -192(a1)
	add	a0, a7, a0
	addi	a2, a2, 1
	addi	a1, a1, 4
	mv	a7, t0
	beq	a2, a5, .LBB1_48
.LBB1_40:                               # %bb_16.1.i.i
                                        # =>This Inner Loop Header: Depth=1
	bne	a2, a3, .LBB1_42
# %bb.41:                               #   in Loop: Header=BB1_40 Depth=1
	li	t0, 0
	j	.LBB1_44
.LBB1_42:                               # %bb_19.1.i.i
                                        #   in Loop: Header=BB1_40 Depth=1
	bltu	a6, a2, .LBB1_53
# %bb.43:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit74.1.i.i"
                                        #   in Loop: Header=BB1_40 Depth=1
	lw	t0, 0(a1)
.LBB1_44:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.1.i.i"
                                        #   in Loop: Header=BB1_40 Depth=1
	lw	t1, -192(a1)
	sub	a7, a7, t0
	add	a7, a7, t1
	blt	a4, a7, .LBB1_46
# %bb.45:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.1.i.i"
                                        #   in Loop: Header=BB1_40 Depth=1
	mv	a7, a4
.LBB1_46:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.1.i.i"
                                        #   in Loop: Header=BB1_40 Depth=1
	lui	t1, 14
	blt	a7, t1, .LBB1_39
# %bb.47:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit132.1.i.i"
                                        #   in Loop: Header=BB1_40 Depth=1
	lui	a7, 14
	j	.LBB1_39
.LBB1_48:                               # %bb_30.1.i.i
	li	a1, 0
	lw	a7, 64(s2)
	addi	a2, s2, 64
	lui	a4, 419430
	li	a3, 42
	addi	a4, a4, 1639
	li	a5, 43
	li	a6, 271
	j	.LBB1_51
.LBB1_49:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit47.i.i"
                                        #   in Loop: Header=BB1_51 Depth=1
	lw	t1, 4(a2)
.LBB1_50:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit124.i.i"
                                        #   in Loop: Header=BB1_51 Depth=1
	slli	t2, t0, 1
	add	a7, a7, t1
	sub	a7, a7, t2
	mulh	a7, a7, a4
	srli	t1, a7, 31
	srai	a7, a7, 1
	add	a7, a7, t1
	add	a7, a7, t0
	addi	a1, a1, 1
	sw	a7, 0(a2)
	addi	a2, a2, 4
	mv	a7, t0
	beq	a1, a5, .LBB1_54
.LBB1_51:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit54.i.i"
                                        # =>This Inner Loop Header: Depth=1
	lw	t0, 0(a2)
	mv	t1, t0
	beq	a1, a3, .LBB1_50
# %bb.52:                               # %bb_37.i.i
                                        #   in Loop: Header=BB1_51 Depth=1
	bltu	a1, a6, .LBB1_49
.LBB1_53:                               # %idx_trap_0.i92.i.i
	lui	a0, 209351
	addi	a0, a0, 167
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB1_54:                               # %bb_40.i.i
	lui	a1, 344
	bge	a1, a0, .LBB1_56
# %bb.55:
	li	a0, 1
	j	.LBB1_58
.LBB1_56:                               # %bb_44.i.i
	lui	a1, 147
	addi	a1, a1, -112
	bge	a0, a1, .LBB1_59
# %bb.57:
	li	a0, 0
.LBB1_58:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit40.sink.split.i.i"
	sw	a0, 8(s2)
	li	a1, 1
	beq	a0, a1, .LBB1_60
	j	.LBB1_63
.LBB1_59:                               # %"bb_44.i.i.blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit40.i.i_crit_edge"
	lw	a0, 8(s2)
	li	a1, 1
	bne	a0, a1, .LBB1_63
.LBB1_60:                               # %bb_54.i.i.preheader
	addi	a0, s2, 64
	li	a1, -272
	li	a2, -229
.LBB1_61:                               # %bb_54.i.i
                                        # =>This Inner Loop Header: Depth=1
	beqz	a1, .LBB1_159
# %bb.62:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit.i.i"
                                        #   in Loop: Header=BB1_61 Depth=1
	lw	a3, 0(a0)
	addi	a3, a3, -110
	addi	a1, a1, 1
	sw	a3, 0(a0)
	addi	a0, a0, 4
	bne	a1, a2, .LBB1_61
.LBB1_63:                               # %"blood$liquid_liquid.slosh$fbbbca7ed2bd6fb354f762d25a81e722.exit.i"
	lw	a0, 4(s2)
	slli	a1, a0, 13
	xor	a0, a1, a0
	srli	a1, a0, 17
	xor	a0, a1, a0
	slli	a1, a0, 5
	xor	a1, a1, a0
	lui	a0, 4877
	srli	a2, a1, 8
	addi	a0, a0, 401
	mulhu	a0, a2, a0
	li	a3, 215
	mul	a0, a0, a3
	lui	a3, 2
	sub	a2, a2, a0
	li	a0, 42
	addi	a3, a3, 808
	sw	a3, 16(sp)                      # 4-byte Folded Spill
	sw	a1, 4(s2)
	bltu	a0, a2, .LBB1_73
# %bb.64:                               # %bb_2.i529.i
	slli	a0, a2, 2
	add	a0, s2, a0
	lw	a3, 640(a0)
	bnez	a3, .LBB1_73
# %bb.65:                               # %bb_4.i.i
	beqz	a2, .LBB1_68
# %bb.66:                               # %bb_7.i.i
	lw	a3, 636(a0)
	li	a4, 42
	bne	a2, a4, .LBB1_69
# %bb.67:                               # %bb_13.i.i
	bnez	a3, .LBB1_73
	j	.LBB1_72
.LBB1_68:
	li	a2, 1
	j	.LBB1_70
.LBB1_69:
	seqz	a2, a3
.LBB1_70:                               # %bb_11.i534.i
	beqz	a2, .LBB1_73
# %bb.71:                               # %bb_11.i534.i
	lw	a2, 644(a0)
	bnez	a2, .LBB1_73
.LBB1_72:                               # %"blood$liquid_liquid.random$7f9bb9a5288b9481fa0b284d7a158937.exit104.i.i"
	slli	a2, a1, 13
	xor	a1, a2, a1
	srli	a2, a1, 17
	xor	a1, a2, a1
	slli	a2, a1, 5
	xor	a1, a2, a1
	lui	a2, 3050
	srli	a3, a1, 8
	addi	a2, a2, 1651
	mulhu	a2, a3, a2
	lui	a4, 5
	srli	a2, a2, 6
	addi	a4, a4, 1520
	mul	a2, a2, a4
	lw	a4, 16(sp)                      # 4-byte Folded Reload
	add	a3, a4, a3
	sub	a3, a3, a2
	addi	a2, a3, 1000
	sw	a1, 4(s2)
	sw	a2, 640(a0)
.LBB1_73:                               # %bb_23.i.i.preheader
	sw	t5, 20(sp)                      # 4-byte Folded Spill
	sw	t3, 12(sp)                      # 4-byte Folded Spill
	li	s6, 0
	li	s8, 0
	li	s3, 1
	slli	s3, s3, 11
	lui	a0, 174763
	li	a4, 128
	addi	s10, a0, -1365
	lui	s11, 1
	li	s5, 43
	j	.LBB1_77
.LBB1_74:                               # %bb_40.sink.split.i.i
                                        #   in Loop: Header=BB1_77 Depth=1
	sw	a0, 192(s7)
.LBB1_75:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit78.i.i"
                                        #   in Loop: Header=BB1_77 Depth=1
	mv	a0, s4
.LBB1_76:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit78.i.i"
                                        #   in Loop: Header=BB1_77 Depth=1
	sw	a0, 0(s7)
	addi	s8, s8, 1
	addi	s6, s6, 1741
	add	s3, s3, s11
	addi	s7, s7, 4
	beq	s8, s5, .LBB1_84
.LBB1_77:                               # %bb_23.i.i
                                        # =>This Inner Loop Header: Depth=1
	beq	s8, a4, .LBB1_53
# %bb.78:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit31.i.i"
                                        #   in Loop: Header=BB1_77 Depth=1
	lw	a1, 192(s7)
	lw	a0, 0(s7)
	blez	a1, .LBB1_81
# %bb.79:                               # %bb_26.i.i
                                        #   in Loop: Header=BB1_77 Depth=1
	sub	a2, a1, a0
	mulh	a2, a2, s10
	srli	a3, a2, 31
	srai	a2, a2, 2
	add	a2, a2, a3
	add	a0, a0, a2
	addi	s4, a0, 60
	blt	s4, a1, .LBB1_75
# %bb.80:                               # %bb_29.i.i
                                        #   in Loop: Header=BB1_77 Depth=1
	add	a0, s9, s4
	addi	a3, a0, -352
	addi	a0, sp, 24
	li	a1, 1
	li	a5, 200
	mv	a2, s3
	li	a4, 0
	call	blood$liquid_liquid.throw$a3de8c1bee297405e751a4bb443d714e
	li	a4, 128
	li	a0, -1
	j	.LBB1_74
.LBB1_81:                               # %bb_27.i.i
                                        #   in Loop: Header=BB1_77 Depth=1
	bgez	a1, .LBB1_76
# %bb.82:                               # %bb_33.i.i
                                        #   in Loop: Header=BB1_77 Depth=1
	mul	a1, s6, s8
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	and	s4, a1, a2
	addi	a0, a0, -420
	add	s4, s4, s9
	blt	s4, a0, .LBB1_76
# %bb.83:                               #   in Loop: Header=BB1_77 Depth=1
	li	a0, 0
	j	.LBB1_74
.LBB1_84:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.i547.i.preheader"
	addi	s7, s2, 832
	addi	s9, s2, 1072
	lui	s10, 1
	addi	s10, s10, -496
	li	s11, 43
	lui	a5, 18
	lui	a0, 1165
	li	a6, 1
	addi	s8, a0, 346
	j	.LBB1_87
.LBB1_85:                               # %bb_19.i574.i
                                        #   in Loop: Header=BB1_87 Depth=1
	sw	zero, 0(s7)
.LBB1_86:                               # %bb_32.i.i
                                        #   in Loop: Header=BB1_87 Depth=1
	addi	s7, s7, 20
	beq	s7, s9, .LBB1_96
.LBB1_87:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.i547.i"
                                        # =>This Inner Loop Header: Depth=1
	lw	a2, 0(s7)
	beqz	a2, .LBB1_86
# %bb.88:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit101.i.i"
                                        #   in Loop: Header=BB1_87 Depth=1
	lw	a0, 16(s7)
	addi	a0, a0, 330
	mv	a3, a0
	blt	a0, s10, .LBB1_90
# %bb.89:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit101.i.i"
                                        #   in Loop: Header=BB1_87 Depth=1
	mv	a3, s10
.LBB1_90:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit101.i.i"
                                        #   in Loop: Header=BB1_87 Depth=1
	lw	s3, 4(s7)
	lw	a1, 8(s7)
	lw	a4, 12(s7)
	add	s3, a4, s3
	add	a1, a1, a3
	srli	a4, s3, 12
	sw	s3, 4(s7)
	sw	a1, 8(s7)
	sw	a3, 16(s7)
	bgeu	a4, s11, .LBB1_85
# %bb.91:                               # %bb_20.i558.i
                                        #   in Loop: Header=BB1_87 Depth=1
	blez	a0, .LBB1_86
# %bb.92:                               # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit63.i.i"
                                        #   in Loop: Header=BB1_87 Depth=1
	srli	a0, s3, 10
	andi	a0, a0, -4
	add	a0, s2, a0
	lw	a3, 64(a0)
	sub	a3, a5, a3
	blt	a1, a3, .LBB1_86
# %bb.93:                               # %bb_24.i.i
                                        #   in Loop: Header=BB1_87 Depth=1
	sw	zero, 0(s7)
	lw	a1, 64(a0)
	bne	a2, a6, .LBB1_95
# %bb.94:                               # %"blood$liquid_liquid.random$7f9bb9a5288b9481fa0b284d7a158937.exit181.i.i"
                                        #   in Loop: Header=BB1_87 Depth=1
	lw	a2, 4(s2)
	slli	a3, a2, 13
	xor	a2, a3, a2
	srli	a3, a2, 17
	xor	a2, a3, a2
	slli	a3, a2, 5
	xor	a2, a3, a2
	slli	a3, a2, 13
	xor	a3, a3, a2
	srli	a4, a3, 17
	xor	a3, a4, a3
	slli	a4, a3, 5
	xor	a3, a4, a3
	slli	a4, a3, 13
	xor	a4, a4, a3
	srli	a5, a4, 17
	srli	a3, a3, 8
	xor	a4, a5, a4
	mulhu	a5, a3, s8
	slli	a6, a4, 5
	xor	a4, a6, a4
	srli	a2, a2, 8
	srli	a6, a4, 8
	mulhu	a7, a2, s8
	mulhu	t0, a6, s8
	li	t1, 900
	mul	a5, a5, t1
	mul	a7, a7, t1
	mul	t0, t0, t1
	sub	a3, a3, a5
	lw	a5, 16(sp)                      # 4-byte Folded Reload
	add	a5, a1, a5
	sw	a5, 64(a0)
	sw	a4, 4(s2)
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	sub	s4, a0, a1
	addi	s5, a3, 500
	sub	s6, a6, t0
	sub	a0, a7, a2
	addi	a4, a0, -500
	li	a0, -1700
	sub	a5, a0, s6
	addi	a0, sp, 24
	li	a1, 2
	mv	a2, s3
	mv	a3, s4
	call	blood$liquid_liquid.throw$a3de8c1bee297405e751a4bb443d714e
	addi	a0, s6, -2048
	addi	a5, a0, -552
	addi	a0, sp, 24
	li	a1, 2
	mv	a2, s3
	mv	a3, s4
	mv	a4, s5
	call	blood$liquid_liquid.throw$a3de8c1bee297405e751a4bb443d714e
	li	a6, 1
	lui	a5, 18
	j	.LBB1_86
.LBB1_95:                               # %"blood$liquid_liquid.set$43888c578c7a018648e259f60045e189.exit125.i.i"
                                        #   in Loop: Header=BB1_87 Depth=1
	addi	a1, a1, 1200
	sw	a1, 64(a0)
	j	.LBB1_86
.LBB1_96:                               # %bb_26.preheader.i.preheader
	li	a2, 0
	li	a0, 0
	addi	a3, s2, 1080
	li	a4, 9
	lui	a5, 1
	li	a6, 1
	li	t6, 43
	lui	s3, 838861
	addi	s3, s3, -819
	li	s6, 272
	li	s7, 1015
	li	s8, 10
	li	s4, 59
	li	s5, 9
	j	.LBB1_98
.LBB1_97:                               # %bb_105.i
                                        #   in Loop: Header=BB1_98 Depth=1
	lw	a7, 12(sp)                      # 4-byte Folded Reload
	mv	a2, a7
	li	a6, 1
	li	a1, 18
	beq	a7, a1, .LBB1_20
.LBB1_98:                               # %bb_26.preheader.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_110 Depth 2
                                        #       Child Loop BB1_155 Depth 3
	addi	a1, a5, -504
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	bne	a2, a6, .LBB1_102
# %bb.99:                               # %bb_26.preheader.i
                                        #   in Loop: Header=BB1_98 Depth=1
	bltu	a6, a2, .LBB1_103
.LBB1_100:                              # %bb_26.preheader.i
                                        #   in Loop: Header=BB1_98 Depth=1
	li	a1, 17
	beq	a2, a1, .LBB1_104
.LBB1_101:                              # %bb_26.preheader.i
                                        #   in Loop: Header=BB1_98 Depth=1
	li	t1, 1824
	li	a1, 15
	bltu	a2, a1, .LBB1_105
	j	.LBB1_106
.LBB1_102:                              # %bb_26.preheader.i
                                        #   in Loop: Header=BB1_98 Depth=1
	addi	a1, a5, -1016
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	bgeu	a6, a2, .LBB1_100
.LBB1_103:                              # %bb_26.preheader.i
                                        #   in Loop: Header=BB1_98 Depth=1
	addi	a1, a5, -248
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	li	a1, 17
	bne	a2, a1, .LBB1_101
.LBB1_104:                              #   in Loop: Header=BB1_98 Depth=1
	li	t1, 1568
	li	a1, 15
	bgeu	a2, a1, .LBB1_106
.LBB1_105:                              # %bb_26.preheader.i
                                        #   in Loop: Header=BB1_98 Depth=1
	addi	t1, a5, -2016
.LBB1_106:                              # %bb_26.preheader.i
                                        #   in Loop: Header=BB1_98 Depth=1
	li	a1, 13
	bgeu	a2, a1, .LBB1_108
# %bb.107:                              # %bb_26.preheader.i
                                        #   in Loop: Header=BB1_98 Depth=1
	addi	t1, a5, -1760
.LBB1_108:                              # %bb_26.preheader.i
                                        #   in Loop: Header=BB1_98 Depth=1
	li	s9, 0
	addi	a1, a2, 1
	mulhu	a6, a1, s3
	slli	t2, a2, 12
	mul	s11, a2, t6
	lui	s10, 1048559
	add	s10, t2, s10
	srli	t0, a6, 3
	andi	a6, a6, -8
	slli	t3, t0, 1
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	sub	a6, a1, a6
	ori	a1, t0, 48
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	sub	a6, a6, t3
	ori	t3, a6, 48
	li	ra, -2
	j	.LBB1_110
.LBB1_109:                              # %bb_57.bb_104_crit_edge.i
                                        #   in Loop: Header=BB1_110 Depth=2
	addi	t4, s9, 1
	mv	s9, t4
	beq	t4, t6, .LBB1_97
.LBB1_110:                              # %bb_28.i
                                        #   Parent Loop BB1_98 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB1_155 Depth 3
	bgeu	s9, s6, .LBB1_53
# %bb.111:                              # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit25.i.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	slli	a6, s9, 2
	add	a6, s2, a6
	lw	t4, 64(a6)
	add	t4, s10, t4
	addi	t5, a5, -1
	mv	t0, t1
	blt	t5, t4, .LBB1_114
# %bb.112:                              # %bb_16.i579.i
                                        #   in Loop: Header=BB1_110 Depth=2
	li	a1, 512
	blt	t4, a1, .LBB1_127
# %bb.113:                              # %bb_18.i.i
                                        #   in Loop: Header=BB1_110 Depth=2
	srli	a6, t4, 9
	addi	t0, a6, 1280
.LBB1_114:                              # %bb_50.i
                                        #   in Loop: Header=BB1_110 Depth=2
	add	a6, s9, s11
	slli	a6, a6, 1
	add	t4, s1, a6
	lbu	a6, 0(t4)
	zext.b	t5, t0
	bne	a6, t5, .LBB1_116
# %bb.115:                              # %bb_54.i
                                        #   in Loop: Header=BB1_110 Depth=2
	lbu	a6, 1(t4)
	srli	a7, t0, 8
	xor	a6, a7, a6
	snez	a6, a6
	bnez	a6, .LBB1_117
	j	.LBB1_109
.LBB1_116:                              #   in Loop: Header=BB1_110 Depth=2
	li	a6, 1
	beqz	a6, .LBB1_109
.LBB1_117:                              # %bb_57.i
                                        #   in Loop: Header=BB1_110 Depth=2
	srli	a6, a0, 2
	bgeu	a6, s7, .LBB1_109
# %bb.118:                              # %bb_60.i
                                        #   in Loop: Header=BB1_110 Depth=2
	srli	a6, t0, 8
	sb	t0, 0(t4)
	sb	a6, 1(t4)
	bne	ra, s9, .LBB1_131
# %bb.119:                              # %bb_60.bb_65_crit_edge.i
                                        #   in Loop: Header=BB1_110 Depth=2
	addi	t4, ra, 1
	beq	a6, s5, .LBB1_136
.LBB1_120:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit314.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	add	s9, s0, a0
	srli	a7, t0, 8
	li	a1, 27
	sb	a1, 0(s9)
	li	a1, 91
	sb	a1, 1(s9)
	li	a1, 48
	sb	a1, 2(s9)
	addi	s5, a0, 3
	li	a1, 11
	bltu	a7, a1, .LBB1_122
# %bb.121:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit342.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	add	s5, s0, s5
	li	a1, 55
	sb	a1, 4(s9)
	sb	s4, 0(s5)
	addi	s5, a0, 5
.LBB1_122:                              # %bb_72.i
                                        #   in Loop: Header=BB1_110 Depth=2
	beqz	a6, .LBB1_148
# %bb.123:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit398.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	addi	a0, a6, -1
	mulhu	a7, a0, s3
	addi	s9, t0, -1536
	add	ra, s0, s5
	sltiu	s9, s9, 1280
	addi	s9, s9, 51
	srli	a1, a7, 2
	andi	a7, a7, -4
	sb	s4, 0(ra)
	sb	s9, 1(ra)
	li	s9, 56
	sb	s9, 2(ra)
	sb	s4, 3(ra)
	add	a1, a7, a1
	sub	s9, a0, a1
	li	a0, 53
	sb	a0, 4(ra)
	sb	s4, 5(ra)
	addi	a0, s5, 6
	li	a1, 2
	bltu	s9, a1, .LBB1_125
# %bb.124:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit412.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	add	a1, s0, a0
	addi	a0, s5, 7
	li	a7, 49
	sb	a7, 0(a1)
.LBB1_125:                              # %bb_85.i
                                        #   in Loop: Header=BB1_110 Depth=2
	li	a1, 2
	bltu	s9, a1, .LBB1_144
# %bb.126:                              # %bb_85.i
                                        #   in Loop: Header=BB1_110 Depth=2
	li	s5, -48
	j	.LBB1_145
.LBB1_127:                              # %bb_20.i580.i
                                        #   in Loop: Header=BB1_110 Depth=2
	li	a1, 176
	bgeu	s9, a1, .LBB1_53
# %bb.128:                              # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.i583.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	lw	a6, 448(a6)
	sub	a6, a6, t2
	blt	a6, a5, .LBB1_142
# %bb.129:                              # %bb_22.i588.i
                                        #   in Loop: Header=BB1_110 Depth=2
	srli	a6, a6, 13
	beqz	a6, .LBB1_151
# %bb.130:                              # %bb_22.i588.i
                                        #   in Loop: Header=BB1_110 Depth=2
	addi	t0, a5, -2016
	bnez	a2, .LBB1_114
	j	.LBB1_152
.LBB1_131:                              # %bb_2.i221.i
                                        #   in Loop: Header=BB1_110 Depth=2
	add	a7, s0, a0
	li	a1, 27
	sb	a1, 0(a7)
	li	a1, 91
	sb	a1, 1(a7)
	addi	ra, a0, 2
	bltu	a2, a4, .LBB1_133
# %bb.132:                              # %bb_2.i191.i
                                        #   in Loop: Header=BB1_110 Depth=2
	add	a7, s0, ra
	addi	ra, a0, 3
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	sb	a0, 0(a7)
.LBB1_133:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit258.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	add	a0, s0, ra
	sb	t3, 0(a0)
	sb	s4, 1(a0)
	addi	a0, ra, 2
	addi	t4, s9, 1
	bltu	s9, a4, .LBB1_135
# %bb.134:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit171.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	mulhu	a7, t4, s3
	srli	a7, a7, 3
	ori	a7, a7, 48
	add	a0, s0, a0
	sb	a7, 0(a0)
	addi	a0, ra, 3
.LBB1_135:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit272.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	mulhu	a7, t4, s3
	andi	s9, a7, 248
	srli	a7, a7, 2
	andi	a7, a7, -2
	sub	s9, t4, s9
	sub	a7, s9, a7
	add	s9, s0, a0
	ori	a7, a7, 48
	sb	a7, 0(s9)
	li	a1, 72
	sb	a1, 1(s9)
	addi	a0, a0, 2
	bne	a6, s5, .LBB1_120
.LBB1_136:                              #   in Loop: Header=BB1_110 Depth=2
	mv	a6, s5
	add	s5, s0, a0
	bgeu	t5, s8, .LBB1_149
.LBB1_137:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit484.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	addi	a1, t5, -9
	seqz	a1, a1
	addi	a1, a1, 150
	li	a7, -30
	sb	a7, 0(s5)
	sb	a1, 1(s5)
	li	a1, 8
	bne	t5, a1, .LBB1_139
# %bb.138:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit484.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	li	t0, -86
	beq	t5, a4, .LBB1_140
	j	.LBB1_141
.LBB1_139:                              #   in Loop: Header=BB1_110 Depth=2
	ori	t0, t0, 128
	bne	t5, a4, .LBB1_141
.LBB1_140:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit484.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	li	t0, -113
.LBB1_141:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit484.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	sb	t0, 2(s5)
	addi	a0, a0, 3
	j	.LBB1_150
.LBB1_142:                              # %bb_34.i586.i
                                        #   in Loop: Header=BB1_110 Depth=2
	li	a1, 511
	bge	a1, a6, .LBB1_153
# %bb.143:                              # %bb_36.i587.i
                                        #   in Loop: Header=BB1_110 Depth=2
	srli	a6, a6, 9
	lw	a1, 16(sp)                      # 4-byte Folded Reload
	sub	t0, a1, a6
	j	.LBB1_114
.LBB1_144:                              #   in Loop: Header=BB1_110 Depth=2
	li	s5, 52
.LBB1_145:                              # %bb_85.i
                                        #   in Loop: Header=BB1_110 Depth=2
	slli	a1, s9, 2
	slli	s9, s9, 5
	add	a1, s9, a1
	add	s5, s5, a1
	bltu	s5, s8, .LBB1_147
# %bb.146:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	mulhu	a1, s5, s3
	srli	a1, a1, 3
	addi	a1, a1, 48
	add	a7, s0, a0
	sb	a1, 0(a7)
	addi	a0, a0, 1
.LBB1_147:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit127.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	mulhu	a1, s5, s3
	srli	a7, a1, 2
	andi	a1, a1, 248
	andi	a7, a7, -2
	add	a1, a1, a7
	sub	a1, s5, a1
	ori	a1, a1, 48
	add	a7, s0, a0
	sb	a1, 0(a7)
	addi	s5, a0, 1
.LBB1_148:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit426.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	add	a0, s0, s5
	li	a1, 109
	sb	a1, 0(a0)
	addi	a0, s5, 1
	add	s5, s0, a0
	bltu	t5, s8, .LBB1_137
.LBB1_149:                              # %"blood$liquid_liquid.say$55f51c961309c7eb7bb40c694277035f.exit454.i"
                                        #   in Loop: Header=BB1_110 Depth=2
	li	a1, 32
	sb	a1, 0(s5)
	addi	a0, a0, 1
.LBB1_150:                              # %bb_104.i
                                        #   in Loop: Header=BB1_110 Depth=2
	mv	ra, t4
	mv	s5, a6
	mv	s9, t4
	bne	t4, t6, .LBB1_110
	j	.LBB1_97
.LBB1_151:                              #   in Loop: Header=BB1_110 Depth=2
	addi	t0, a5, -1760
	bnez	a2, .LBB1_114
.LBB1_152:                              # %bb_22.i588.i
                                        #   in Loop: Header=BB1_110 Depth=2
	li	t0, 1824
	j	.LBB1_114
.LBB1_153:                              # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit67.i.preheader"
                                        #   in Loop: Header=BB1_110 Depth=2
	li	t0, 32
	addi	a6, s2, 840
	j	.LBB1_155
.LBB1_154:                              # %bb_48.i
                                        #   in Loop: Header=BB1_155 Depth=3
	addi	a6, a6, 20
	beq	a6, a3, .LBB1_114
.LBB1_155:                              # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit67.i"
                                        #   Parent Loop BB1_98 Depth=1
                                        #     Parent Loop BB1_110 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lw	t4, -8(a6)
	beqz	t4, .LBB1_154
# %bb.156:                              # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit60.i"
                                        #   in Loop: Header=BB1_155 Depth=3
	lw	t5, -4(a6)
	srai	a7, t5, 31
	srli	a7, a7, 20
	add	a7, t5, a7
	srai	a7, a7, 12
	bne	a7, s9, .LBB1_154
# %bb.157:                              # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit53.i"
                                        #   in Loop: Header=BB1_155 Depth=3
	lw	a7, 0(a6)
	srai	t5, a7, 31
	srli	t5, t5, 20
	add	a7, a7, t5
	srai	a7, a7, 12
	bne	a7, a2, .LBB1_154
# %bb.158:                              # %"blood$liquid_liquid.get$575186c7b600b0a780f079c7e5550632.exit.i"
                                        #   in Loop: Header=BB1_155 Depth=3
	addi	t4, t4, -1
	seqz	a7, t4
	addi	t0, a7, 1288
	j	.LBB1_154
.LBB1_159:                              # %idx_trap_0.i.i.i
	lui	a0, 209351
	addi	a0, a0, 167
	call	__blood_trap_bounds_check_id
.LBB1_160:                              # %dswok0_trap
	lui	a0, 130631
	addi	a0, a0, -1565
	li	a1, -1
	call	__blood_trap_assertion_failed_id
.Lfunc_end1:
	.size	liquid_frame, .Lfunc_end1-liquid_frame
                                        # -- End function
	.hidden	__blood_trap_assertion_failed_id
	.hidden	__blood_trap_bounds_check_id
	.section	".note.GNU-stack","",@progbits
