	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0"
	.file	"blood"
	.option	push
	.option	arch, +zicsr, +zifencei
	.text
	.globl	blood_pack                      # -- Begin function blood_pack
	.p2align	1
	.type	blood_pack,@function
blood_pack:                             # @blood_pack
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
	mv	s0, a2
	srli	a2, a1, 29
	bnez	a2, .LBB0_50
# %bb.1:                                # %entry
	mv	s1, a0
	srli	a2, a1, 30
	slli	a4, a1, 2
	add	a0, a0, a4
	sltu	a4, a0, a4
	add	a2, a2, a4
	bnez	a2, .LBB0_50
# %bb.2:                                # %dswok0
	bnez	s1, .LBB0_4
# %bb.3:                                # %dswok0
	bnez	a1, .LBB0_50
.LBB0_4:                                # %psok0
	srli	a2, a3, 29
	bnez	a2, .LBB0_50
# %bb.5:                                # %psok0
	srli	a4, a3, 30
	slli	a5, a3, 2
	add	a2, a5, s0
	sltu	a5, a2, a5
	add	a4, a4, a5
	bnez	a4, .LBB0_50
# %bb.6:                                # %dswok1
	bnez	s0, .LBB0_8
# %bb.7:                                # %dswok1
	bnez	a3, .LBB0_50
.LBB0_8:                                # %psok1
	beqz	a3, .LBB0_12
# %bb.9:                                # %psok1
	bgeu	s0, a0, .LBB0_12
# %bb.10:                               # %psok1
	bgeu	s1, a2, .LBB0_12
# %bb.11:                               # %psok1
	bnez	a1, .LBB0_50
.LBB0_12:                               # %djok0_1
	li	a2, 1024
	li	a0, 0
	bne	a1, a2, .LBB0_48
# %bb.13:                               # %djok0_1
	li	s2, 768
	bne	a3, s2, .LBB0_48
# %bb.14:                               # %arr_body_13.preheader.i
	mv	a0, sp
	li	a2, 64
	li	a1, 0
	mv	s3, sp
	call	memset
	li	t2, 0
	li	t3, 0
	li	a0, 0
	li	t4, 0
	addi	a1, s1, 4
	li	a2, 1023
	li	a3, 32
	li	a4, 767
	li	a5, 1022
	li	a6, 764
	lui	a7, 648056
	addi	a7, a7, -1615
	li	t0, 3
	j	.LBB0_17
.LBB0_15:                               # %bb_7.i122.i
                                        #   in Loop: Header=BB0_17 Depth=1
	li	t2, 0
	addi	a0, a0, 1
	addi	t4, t4, -32
.LBB0_16:                               # %bb_35.i
                                        #   in Loop: Header=BB0_17 Depth=1
	mv	t3, t4
	mv	t4, t1
	bltu	a6, a0, .LBB0_47
.LBB0_17:                               # %bb_11.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_32 Depth 2
	bltu	a2, t4, .LBB0_45
# %bb.18:                               # %bb_13.i
                                        #   in Loop: Header=BB0_17 Depth=1
	slli	s5, t4, 2
	add	t1, s1, s5
	lw	t5, 0(t1)
	addi	t1, t4, 1
	beqz	t5, .LBB0_23
# %bb.19:                               # %bb_17.i
                                        #   in Loop: Header=BB0_17 Depth=1
	srli	t4, t5, 10
	mul	t4, t4, a7
	srli	t4, t4, 28
	slli	t4, t4, 2
	add	t6, s3, t4
	lw	s4, 0(t6)
	bne	s4, t5, .LBB0_25
# %bb.20:                               # %bb_28.i
                                        #   in Loop: Header=BB0_17 Depth=1
	addi	t5, t4, 1
	sll	t6, t5, t3
	addi	t4, t3, 6
	or	t2, t6, t2
	bltu	t4, a3, .LBB0_16
# %bb.21:                               # %bb_5.i101.i
                                        #   in Loop: Header=BB0_17 Depth=1
	bgeu	a0, s2, .LBB0_49
# %bb.22:                               # %bb_7.i91.i
                                        #   in Loop: Header=BB0_17 Depth=1
	slli	t4, a0, 2
	add	t4, t4, s0
	sw	t2, 0(t4)
	addi	a0, a0, 1
	addi	t4, t3, -26
	seqz	t2, t4
	neg	t3, t3
	srl	t3, t5, t3
	addi	t2, t2, -1
	and	t2, t2, t3
	j	.LBB0_16
.LBB0_23:                               # %bb_18.preheader.i
                                        #   in Loop: Header=BB0_17 Depth=1
	bne	t4, a2, .LBB0_29
# %bb.24:                               #   in Loop: Header=BB0_17 Depth=1
	li	t1, 1024
	li	t4, 2
	j	.LBB0_35
.LBB0_25:                               # %bb_29.i
                                        #   in Loop: Header=BB0_17 Depth=1
	xor	s4, s4, t5
	bltu	a2, s4, .LBB0_38
# %bb.26:                               # %bb_31.i
                                        #   in Loop: Header=BB0_17 Depth=1
	slli	s4, t5, 22
	srli	s4, s4, 16
	or	s4, t4, s4
	addi	s4, s4, 2
	sll	s5, s4, t3
	addi	t4, t3, 16
	or	t2, s5, t2
	bltu	t4, a3, .LBB0_44
# %bb.27:                               # %bb_5.i.i
                                        #   in Loop: Header=BB0_17 Depth=1
	bgeu	a0, s2, .LBB0_49
# %bb.28:                               # %bb_7.i.i
                                        #   in Loop: Header=BB0_17 Depth=1
	slli	t4, a0, 2
	add	t4, t4, s0
	sw	t2, 0(t4)
	addi	a0, a0, 1
	addi	t4, t3, -16
	seqz	t2, t4
	neg	t3, t3
	srl	t3, s4, t3
	j	.LBB0_43
.LBB0_29:                               # %bb_22.preheader.i
                                        #   in Loop: Header=BB0_17 Depth=1
	sub	s4, a5, t4
	li	t5, 14
	bltu	s4, t5, .LBB0_31
# %bb.30:                               # %bb_22.preheader.i
                                        #   in Loop: Header=BB0_17 Depth=1
	li	s4, 14
.LBB0_31:                               # %bb_22.preheader.i
                                        #   in Loop: Header=BB0_17 Depth=1
	add	t4, t4, s4
	addi	t5, t4, 2
	slli	t6, s4, 1
	addi	t6, t6, 4
	addi	s4, s4, 1
	add	s5, s5, a1
	li	t4, 2
.LBB0_32:                               # %bb_22.i
                                        #   Parent Loop BB0_17 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s6, 0(s5)
	bnez	s6, .LBB0_35
# %bb.33:                               # %bb_24.i
                                        #   in Loop: Header=BB0_32 Depth=2
	addi	t4, t4, 2
	addi	t1, t1, 1
	addi	s4, s4, -1
	addi	s5, s5, 4
	bnez	s4, .LBB0_32
# %bb.34:                               #   in Loop: Header=BB0_17 Depth=1
	mv	t4, t6
	mv	t1, t5
.LBB0_35:                               # %bb_26.i
                                        #   in Loop: Header=BB0_17 Depth=1
	add	t4, t4, t3
	bltu	t4, a3, .LBB0_16
# %bb.36:                               # %bb_2.i119.i
                                        #   in Loop: Header=BB0_17 Depth=1
	bltu	a4, a0, .LBB0_15
# %bb.37:                               # %bb_5.i132.i
                                        #   in Loop: Header=BB0_17 Depth=1
	slli	t3, a0, 2
	add	t3, t3, s0
	sw	t2, 0(t3)
	j	.LBB0_15
.LBB0_38:                               # %bb_32.i
                                        #   in Loop: Header=BB0_17 Depth=1
	sll	s4, t0, t3
	addi	t4, t3, 2
	or	t2, s4, t2
	bltu	t4, a3, .LBB0_41
# %bb.39:                               # %bb_5.i70.i
                                        #   in Loop: Header=BB0_17 Depth=1
	bgeu	a0, s2, .LBB0_49
# %bb.40:                               # %bb_7.i60.i
                                        #   in Loop: Header=BB0_17 Depth=1
	slli	t4, a0, 2
	add	t4, t4, s0
	sw	t2, 0(t4)
	addi	a0, a0, 1
	addi	t4, t3, -30
	seqz	t2, t4
	neg	t3, t3
	srl	t3, t0, t3
	addi	t2, t2, -1
	and	t2, t2, t3
.LBB0_41:                               # %"blood$squeeze_squeeze.add$4bb98db30c45a19388c39c9754273a0d.exit80.i"
                                        #   in Loop: Header=BB0_17 Depth=1
	bgeu	a0, s2, .LBB0_49
# %bb.42:                               # %bb_7.i29.i
                                        #   in Loop: Header=BB0_17 Depth=1
	sll	t3, t5, t4
	or	t2, t3, t2
	slli	t3, a0, 2
	add	t3, t3, s0
	sw	t2, 0(t3)
	addi	a0, a0, 1
	seqz	t2, t4
	neg	t3, t4
	srl	t3, t5, t3
.LBB0_43:                               # %bb_33.i
                                        #   in Loop: Header=BB0_17 Depth=1
	addi	t2, t2, -1
	and	t2, t2, t3
.LBB0_44:                               # %bb_33.i
                                        #   in Loop: Header=BB0_17 Depth=1
	sw	t5, 0(t6)
	j	.LBB0_16
.LBB0_45:                               # %bb_40.i
	beqz	t3, .LBB0_48
# %bb.46:                               # %bb_47.i
	slli	a1, a0, 2
	add	a1, a1, s0
	sw	t2, 0(a1)
	addi	a0, a0, 1
	j	.LBB0_48
.LBB0_47:
	li	a0, 0
.LBB0_48:                               # %"blood$squeeze_squeeze.blood_pack$60d06a451b1091b7cdc5d3ff0e2da9ee.exit"
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 72(sp)                      # 4-byte Folded Reload
	lw	s5, 68(sp)                      # 4-byte Folded Reload
	lw	s6, 64(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.LBB0_49:                               # %idx_trap_2.i106.i
	lui	a0, 338077
	addi	a0, a0, -773
	li	a1, 22
	call	__blood_trap_bounds_check_id
.LBB0_50:                               # %dswok0_trap
	lui	a0, 504621
	addi	a0, a0, 1039
	li	a1, -1
	call	__blood_trap_assertion_failed_id
.Lfunc_end0:
	.size	blood_pack, .Lfunc_end0-blood_pack
                                        # -- End function
	.option	pop
	.option	push
	.option	arch, +zicsr, +zifencei
	.globl	blood_unpack                    # -- Begin function blood_unpack
	.p2align	1
	.type	blood_unpack,@function
blood_unpack:                           # @blood_unpack
# %bb.0:                                # %entry
	addi	sp, sp, -128
	sw	ra, 124(sp)                     # 4-byte Folded Spill
	sw	s0, 120(sp)                     # 4-byte Folded Spill
	sw	s1, 116(sp)                     # 4-byte Folded Spill
	sw	s2, 112(sp)                     # 4-byte Folded Spill
	sw	s3, 108(sp)                     # 4-byte Folded Spill
	sw	s4, 104(sp)                     # 4-byte Folded Spill
	sw	s5, 100(sp)                     # 4-byte Folded Spill
	sw	s6, 96(sp)                      # 4-byte Folded Spill
	sw	s7, 92(sp)                      # 4-byte Folded Spill
	sw	s8, 88(sp)                      # 4-byte Folded Spill
	sw	s9, 84(sp)                      # 4-byte Folded Spill
	sw	s10, 80(sp)                     # 4-byte Folded Spill
	sw	s11, 76(sp)                     # 4-byte Folded Spill
	mv	s0, a1
	srli	a1, a1, 29
	bnez	a1, .LBB1_58
# %bb.1:                                # %entry
	mv	s1, a2
	mv	s2, a0
	srli	a1, s0, 30
	slli	a2, s0, 2
	add	a0, a0, a2
	sltu	a2, a0, a2
	add	a1, a1, a2
	bnez	a1, .LBB1_58
# %bb.2:                                # %dswok0
	bnez	s2, .LBB1_4
# %bb.3:                                # %dswok0
	bnez	s0, .LBB1_58
.LBB1_4:                                # %psok0
	srli	a1, a3, 29
	bnez	a1, .LBB1_58
# %bb.5:                                # %psok0
	srli	a2, a3, 30
	slli	a4, a3, 2
	add	a1, a4, s1
	sltu	a4, a1, a4
	add	a2, a2, a4
	bnez	a2, .LBB1_58
# %bb.6:                                # %dswok1
	bnez	s1, .LBB1_8
# %bb.7:                                # %dswok1
	bnez	a3, .LBB1_58
.LBB1_8:                                # %psok1
	beqz	a3, .LBB1_12
# %bb.9:                                # %psok1
	bgeu	s1, a0, .LBB1_12
# %bb.10:                               # %psok1
	bgeu	s2, a1, .LBB1_12
# %bb.11:                               # %psok1
	bnez	s0, .LBB1_58
.LBB1_12:                               # %djok0_1
	li	a1, 768
	li	a0, 0
	bltu	a1, s0, .LBB1_57
# %bb.13:                               # %djok0_1
	li	a1, 1024
	bne	a3, a1, .LBB1_57
# %bb.14:                               # %bb_10.i
	addi	a0, sp, 12
	li	a2, 64
	li	a1, 0
	addi	s4, sp, 12
	call	memset
	li	s9, 0
	li	s3, 0
	li	a0, 0
	li	s10, 0
	li	s5, 2
	li	s6, 1023
	li	s7, 1
	li	a7, 4
	lui	a1, 648056
	addi	a1, a1, -1615
	sw	a1, 8(sp)                       # 4-byte Folded Spill
	j	.LBB1_18
.LBB1_15:                               # %bb_46.i
                                        #   in Loop: Header=BB1_18 Depth=1
	srli	a4, a3, 10
	lw	a5, 8(sp)                       # 4-byte Folded Reload
	mul	a4, a4, a5
	addi	s3, s3, 1
	srli	a4, a4, 28
	slli	a4, a4, 2
	add	a4, a4, s4
.LBB1_16:                               # %bb_49.i
                                        #   in Loop: Header=BB1_18 Depth=1
	sw	a3, 0(a4)
.LBB1_17:                               # %bb_49.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	a4, a1, 2
	add	a4, a4, s1
	sw	a3, 0(a4)
	addi	s9, a1, 1
	mv	s10, a2
	bgeu	a1, s6, .LBB1_56
.LBB1_18:                               # %bb_13.i
                                        # =>This Inner Loop Header: Depth=1
	beqz	s10, .LBB1_20
# %bb.19:                               #   in Loop: Header=BB1_18 Depth=1
	mv	a1, s9
	j	.LBB1_25
.LBB1_20:                               # %bb_18.preheader.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bltu	a0, s5, .LBB1_24
# %bb.21:                               # %bb_22.preheader.i
                                        #   in Loop: Header=BB1_18 Depth=1
	sub	a1, s6, s9
	sltiu	a2, a1, 1024
	neg	a2, a2
	and	s11, a2, a1
	addi	s8, a0, -2
	srli	a0, s8, 1
	bltu	s11, a0, .LBB1_23
# %bb.22:                               # %bb_22.preheader.i
                                        #   in Loop: Header=BB1_18 Depth=1
	mv	s11, a0
.LBB1_23:                               # %bb_22.preheader.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	a0, s9, 2
	add	a0, a0, s1
	slli	a2, s11, 2
	addi	a2, a2, 4
	li	a1, 0
	call	memset
	add	s9, s9, s11
	addi	s9, s9, 1
	slli	s11, s11, 1
	sub	a0, s8, s11
	li	a7, 4
.LBB1_24:                               # %bb_24.i
                                        #   in Loop: Header=BB1_18 Depth=1
	mv	a1, s9
	bltu	s6, s9, .LBB1_56
.LBB1_25:                               # %bb_29.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	a0, s5, .LBB1_28
# %bb.26:                               # %bb_3.i.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	s3, s0, .LBB1_33
# %bb.27:                               # %bb_5.i.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	a2, s3, 2
	add	a2, a2, s2
	lw	a2, 0(a2)
	j	.LBB1_34
.LBB1_28:                               # %bb_2.i.i
                                        #   in Loop: Header=BB1_18 Depth=1
	srli	a2, s10, 2
	addi	a0, a0, -2
	andi	a3, s10, 3
	bge	s7, a3, .LBB1_35
.LBB1_29:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	bne	a3, s5, .LBB1_39
# %bb.30:                               # %bb_34.i
                                        #   in Loop: Header=BB1_18 Depth=1
	li	a3, 3
	bltu	a3, a0, .LBB1_41
# %bb.31:                               # %bb_3.i68.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	s3, s0, .LBB1_47
# %bb.32:                               # %bb_5.i86.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	a3, s3, 2
	add	a3, a3, s2
	lw	a3, 0(a3)
	j	.LBB1_48
.LBB1_33:                               #   in Loop: Header=BB1_18 Depth=1
	li	a2, 0
.LBB1_34:                               # %bb_7.i.i
                                        #   in Loop: Header=BB1_18 Depth=1
	addi	s3, s3, 1
	sll	a3, a2, a0
	or	s10, a3, s10
	sub	a3, s5, a0
	srl	a2, a2, a3
	addi	a0, a0, 30
	andi	a3, s10, 3
	blt	s7, a3, .LBB1_29
.LBB1_35:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	beqz	a3, .LBB1_17
# %bb.36:                               # %bb_31.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	a0, a7, .LBB1_44
# %bb.37:                               # %bb_3.i32.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	s3, s0, .LBB1_50
# %bb.38:                               # %bb_5.i50.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	a3, s3, 2
	add	a3, a3, s2
	lw	a3, 0(a3)
	j	.LBB1_51
.LBB1_39:                               # %bb_37.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	s3, s0, .LBB1_45
# %bb.40:                               # %bb_40.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	a3, s3, 2
	add	a3, a3, s2
	lw	a3, 0(a3)
	bnez	a0, .LBB1_46
	j	.LBB1_15
.LBB1_41:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit93.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	andi	a4, a2, 15
	srli	a3, a2, 4
	slli	a4, a4, 2
	add	a4, a4, s4
	lw	a2, 0(a4)
	addi	a6, a0, -4
	andi	a5, a2, -1024
	li	a2, 10
	bgeu	a6, a2, .LBB1_49
# %bb.42:                               # %bb_3.i104.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	s3, s0, .LBB1_53
# %bb.43:                               # %bb_5.i122.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	a2, s3, 2
	add	a2, a2, s2
	lw	a2, 0(a2)
	j	.LBB1_54
.LBB1_44:                               # %bb_2.i24.i
                                        #   in Loop: Header=BB1_18 Depth=1
	srli	a4, a2, 4
	addi	a0, a0, -4
	j	.LBB1_52
.LBB1_45:                               #   in Loop: Header=BB1_18 Depth=1
	li	a3, 0
	beqz	a0, .LBB1_15
.LBB1_46:                               # %bb_45.i
                                        #   in Loop: Header=BB1_18 Depth=1
	sll	a4, a3, a0
	or	a4, a4, a2
	neg	a2, a0
	srl	a2, a3, a2
	mv	a3, a4
	j	.LBB1_15
.LBB1_47:                               #   in Loop: Header=BB1_18 Depth=1
	li	a3, 0
.LBB1_48:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit93.thread.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	addi	s3, s3, 1
	sll	a4, a3, a0
	or	a2, a2, a4
	andi	a2, a2, 15
	sub	a4, a7, a0
	srl	a3, a3, a4
	slli	a2, a2, 2
	add	a4, s4, a2
	lw	a2, 0(a4)
	addi	a6, a0, 28
	andi	a5, a2, -1024
.LBB1_49:                               # %bb_2.i96.i
                                        #   in Loop: Header=BB1_18 Depth=1
	srli	a2, a3, 10
	addi	a0, a6, -10
	j	.LBB1_55
.LBB1_50:                               #   in Loop: Header=BB1_18 Depth=1
	li	a3, 0
.LBB1_51:                               # %bb_7.i35.i
                                        #   in Loop: Header=BB1_18 Depth=1
	addi	s3, s3, 1
	sll	a4, a3, a0
	or	a2, a2, a4
	sub	a4, a7, a0
	srl	a4, a3, a4
	addi	a0, a0, 28
.LBB1_52:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit57.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	andi	a2, a2, 15
	slli	a2, a2, 2
	add	a2, a2, s4
	lw	a3, 0(a2)
	mv	a2, a4
	j	.LBB1_17
.LBB1_53:                               #   in Loop: Header=BB1_18 Depth=1
	li	a2, 0
.LBB1_54:                               # %bb_7.i107.i
                                        #   in Loop: Header=BB1_18 Depth=1
	addi	s3, s3, 1
	sll	a6, a2, a6
	or	a3, a6, a3
	li	a6, 14
	sub	a6, a6, a0
	srl	a2, a2, a6
	addi	a0, a0, 18
.LBB1_55:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit129.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	andi	a3, a3, 1023
	or	a3, a3, a5
	j	.LBB1_16
.LBB1_56:                               # %bb_50.i
	sltu	a0, s0, s3
	xori	a0, a0, 1
.LBB1_57:                               # %"blood$squeeze_squeeze.blood_unpack$1c9899e18c896b96295394b7f0278363.exit"
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	lw	s0, 120(sp)                     # 4-byte Folded Reload
	lw	s1, 116(sp)                     # 4-byte Folded Reload
	lw	s2, 112(sp)                     # 4-byte Folded Reload
	lw	s3, 108(sp)                     # 4-byte Folded Reload
	lw	s4, 104(sp)                     # 4-byte Folded Reload
	lw	s5, 100(sp)                     # 4-byte Folded Reload
	lw	s6, 96(sp)                      # 4-byte Folded Reload
	lw	s7, 92(sp)                      # 4-byte Folded Reload
	lw	s8, 88(sp)                      # 4-byte Folded Reload
	lw	s9, 84(sp)                      # 4-byte Folded Reload
	lw	s10, 80(sp)                     # 4-byte Folded Reload
	lw	s11, 76(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 128
	ret
.LBB1_58:                               # %dswok0_trap
	lui	a0, 37481
	addi	a0, a0, 1863
	li	a1, -1
	call	__blood_trap_assertion_failed_id
.Lfunc_end1:
	.size	blood_unpack, .Lfunc_end1-blood_unpack
                                        # -- End function
	.option	pop
	.hidden	__blood_trap_assertion_failed_id
	.hidden	__blood_trap_bounds_check_id
	.section	".note.GNU-stack","",@progbits
