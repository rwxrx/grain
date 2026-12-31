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
	addi	sp, sp, -80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	sw	s2, 64(sp)                      # 4-byte Folded Spill
	mv	s0, a2
	srli	a2, a1, 29
	bnez	a2, .LBB0_37
# %bb.1:                                # %entry
	mv	s1, a0
	srli	a2, a1, 30
	slli	a4, a1, 2
	add	a0, a0, a4
	sltu	a4, a0, a4
	add	a2, a2, a4
	bnez	a2, .LBB0_37
# %bb.2:                                # %dswok0
	bnez	s1, .LBB0_4
# %bb.3:                                # %dswok0
	bnez	a1, .LBB0_37
.LBB0_4:                                # %psok0
	srli	a2, a3, 29
	bnez	a2, .LBB0_37
# %bb.5:                                # %psok0
	srli	a4, a3, 30
	slli	a5, a3, 2
	add	a2, a5, s0
	sltu	a5, a2, a5
	add	a4, a4, a5
	bnez	a4, .LBB0_37
# %bb.6:                                # %dswok1
	bnez	s0, .LBB0_8
# %bb.7:                                # %dswok1
	bnez	a3, .LBB0_37
.LBB0_8:                                # %psok1
	beqz	a3, .LBB0_12
# %bb.9:                                # %psok1
	bgeu	s0, a0, .LBB0_12
# %bb.10:                               # %psok1
	bgeu	s1, a2, .LBB0_12
# %bb.11:                               # %psok1
	bnez	a1, .LBB0_37
.LBB0_12:                               # %djok0_1
	li	a2, 1024
	li	a0, 0
	bne	a1, a2, .LBB0_35
# %bb.13:                               # %djok0_1
	li	a1, 768
	bne	a3, a1, .LBB0_35
# %bb.14:                               # %arr_body_12.preheader.i
	mv	a0, sp
	li	a2, 64
	li	a1, 0
	mv	s2, sp
	call	memset
	li	a0, 0
	li	t0, 0
	li	a7, 0
	li	a1, 1024
	li	a2, 32
	li	a3, 764
	lui	a4, 648056
	addi	a4, a4, -1615
	li	a5, 1023
	li	a6, 3
.LBB0_15:                               # %bb_13.i
                                        # =>This Inner Loop Header: Depth=1
	lw	t1, 0(s1)
	beqz	t1, .LBB0_19
# %bb.16:                               # %bb_17.i
                                        #   in Loop: Header=BB0_15 Depth=1
	srli	t2, t1, 10
	mul	t2, t2, a4
	srli	t3, t2, 28
	slli	t3, t3, 2
	add	t2, s2, t3
	lw	t4, 0(t2)
	bne	t4, t1, .LBB0_21
# %bb.17:                               # %bb_19.i
                                        #   in Loop: Header=BB0_15 Depth=1
	addi	t1, t3, 1
	sll	t3, t1, t0
	addi	t2, t0, 6
	or	a7, t3, a7
	bltu	t2, a2, .LBB0_25
# %bb.18:                               # %bb_7.i85.i
                                        #   in Loop: Header=BB0_15 Depth=1
	slli	t2, a0, 2
	add	t2, t2, s0
	sw	a7, 0(t2)
	addi	a0, a0, 1
	neg	a7, t0
	addi	t0, t0, -26
	seqz	t2, t0
	srl	a7, t1, a7
	addi	t2, t2, -1
	and	a7, t2, a7
	j	.LBB0_31
.LBB0_19:                               # %bb_16.i
                                        #   in Loop: Header=BB0_15 Depth=1
	addi	t1, t0, 2
	bltu	t1, a2, .LBB0_24
# %bb.20:                               # %bb_7.i116.i
                                        #   in Loop: Header=BB0_15 Depth=1
	slli	t1, a0, 2
	add	t1, t1, s0
	sw	a7, 0(t1)
	addi	a0, a0, 1
	addi	t0, t0, -30
	li	a7, 0
	j	.LBB0_31
.LBB0_21:                               # %bb_20.i
                                        #   in Loop: Header=BB0_15 Depth=1
	xor	t4, t4, t1
	bltu	a5, t4, .LBB0_26
# %bb.22:                               # %bb_22.i
                                        #   in Loop: Header=BB0_15 Depth=1
	slli	t4, t1, 22
	srli	t4, t4, 16
	or	t4, t3, t4
	addi	t4, t4, 2
	sll	t5, t4, t0
	addi	t3, t0, 16
	or	a7, t5, a7
	bltu	t3, a2, .LBB0_30
# %bb.23:                               # %bb_7.i.i
                                        #   in Loop: Header=BB0_15 Depth=1
	slli	t3, a0, 2
	add	t3, t3, s0
	sw	a7, 0(t3)
	addi	a0, a0, 1
	addi	t3, t0, -16
	seqz	a7, t3
	neg	t0, t0
	srl	t0, t4, t0
	j	.LBB0_29
.LBB0_24:                               #   in Loop: Header=BB0_15 Depth=1
	mv	t0, t1
	j	.LBB0_31
.LBB0_25:                               #   in Loop: Header=BB0_15 Depth=1
	mv	t0, t2
	j	.LBB0_31
.LBB0_26:                               # %bb_23.i
                                        #   in Loop: Header=BB0_15 Depth=1
	sll	t4, a6, t0
	addi	t3, t0, 2
	or	a7, t4, a7
	bltu	t3, a2, .LBB0_28
# %bb.27:                               # %bb_7.i54.i
                                        #   in Loop: Header=BB0_15 Depth=1
	slli	t3, a0, 2
	add	t3, t3, s0
	sw	a7, 0(t3)
	addi	a0, a0, 1
	addi	t3, t0, -30
	seqz	a7, t3
	neg	t0, t0
	srl	t0, a6, t0
	addi	a7, a7, -1
	and	a7, a7, t0
.LBB0_28:                               # %bb_7.i23.i
                                        #   in Loop: Header=BB0_15 Depth=1
	sll	t0, t1, t3
	or	a7, t0, a7
	slli	t0, a0, 2
	add	t0, t0, s0
	sw	a7, 0(t0)
	addi	a0, a0, 1
	seqz	a7, t3
	neg	t0, t3
	srl	t0, t1, t0
.LBB0_29:                               # %bb_24.i
                                        #   in Loop: Header=BB0_15 Depth=1
	addi	a7, a7, -1
	and	a7, a7, t0
.LBB0_30:                               # %bb_24.i
                                        #   in Loop: Header=BB0_15 Depth=1
	sw	t1, 0(t2)
	mv	t0, t3
.LBB0_31:                               # %bb_26.i
                                        #   in Loop: Header=BB0_15 Depth=1
	bltu	a3, a0, .LBB0_36
# %bb.32:                               # %bb_11.i
                                        #   in Loop: Header=BB0_15 Depth=1
	addi	a1, a1, -1
	addi	s1, s1, 4
	bnez	a1, .LBB0_15
# %bb.33:                               # %bb_31.i
	beqz	t0, .LBB0_35
# %bb.34:                               # %bb_38.i
	slli	a1, a0, 2
	add	a1, a1, s0
	sw	a7, 0(a1)
	addi	a0, a0, 1
.LBB0_35:                               # %"blood$squeeze_squeeze.blood_pack$60d06a451b1091b7cdc5d3ff0e2da9ee.exit"
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB0_36:
	li	a0, 0
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB0_37:                               # %dswok0_trap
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
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	mv	s0, a1
	srli	a1, a1, 29
	bnez	a1, .LBB1_51
# %bb.1:                                # %entry
	mv	s1, a2
	mv	s2, a0
	srli	a1, s0, 30
	slli	a2, s0, 2
	add	a0, a0, a2
	sltu	a2, a0, a2
	add	a1, a1, a2
	bnez	a1, .LBB1_51
# %bb.2:                                # %dswok0
	bnez	s2, .LBB1_4
# %bb.3:                                # %dswok0
	bnez	s0, .LBB1_51
.LBB1_4:                                # %psok0
	srli	a1, a3, 29
	bnez	a1, .LBB1_51
# %bb.5:                                # %psok0
	srli	a2, a3, 30
	slli	a4, a3, 2
	add	a1, a4, s1
	sltu	a4, a1, a4
	add	a2, a2, a4
	bnez	a2, .LBB1_51
# %bb.6:                                # %dswok1
	bnez	s1, .LBB1_8
# %bb.7:                                # %dswok1
	bnez	a3, .LBB1_51
.LBB1_8:                                # %psok1
	beqz	a3, .LBB1_12
# %bb.9:                                # %psok1
	bgeu	s1, a0, .LBB1_12
# %bb.10:                               # %psok1
	bgeu	s2, a1, .LBB1_12
# %bb.11:                               # %psok1
	bnez	s0, .LBB1_51
.LBB1_12:                               # %djok0_1
	li	a1, 768
	li	a0, 0
	bltu	a1, s0, .LBB1_50
# %bb.13:                               # %djok0_1
	li	s3, 1024
	bne	a3, s3, .LBB1_50
# %bb.14:                               # %bb_10.i
	addi	a0, sp, 8
	li	a2, 64
	li	a1, 0
	addi	s4, sp, 8
	call	memset
	li	a0, 0
	li	t0, 0
	li	t2, 0
	li	a1, 2
	li	a2, 1
	li	a3, 4
	li	a4, 3
	li	a5, 10
	li	a6, 14
	lui	a7, 648056
	addi	a7, a7, -1615
	j	.LBB1_18
.LBB1_15:                               # %bb_31.i
                                        #   in Loop: Header=BB1_18 Depth=1
	srli	t3, t2, 10
	mul	t3, t3, a7
	addi	a0, a0, 1
	srli	t3, t3, 28
	slli	t3, t3, 2
	add	t3, t3, s4
.LBB1_16:                               # %bb_34.i
                                        #   in Loop: Header=BB1_18 Depth=1
	sw	t2, 0(t3)
.LBB1_17:                               # %bb_34.i
                                        #   in Loop: Header=BB1_18 Depth=1
	sw	t2, 0(s1)
	addi	s3, s3, -1
	addi	s1, s1, 4
	mv	t2, t1
	beqz	s3, .LBB1_49
.LBB1_18:                               # %bb_13.i
                                        # =>This Inner Loop Header: Depth=1
	bgeu	t0, a1, .LBB1_21
# %bb.19:                               # %bb_3.i.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	a0, s0, .LBB1_26
# %bb.20:                               # %bb_5.i.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	t1, a0, 2
	add	t1, t1, s2
	lw	t1, 0(t1)
	j	.LBB1_27
.LBB1_21:                               # %bb_2.i.i
                                        #   in Loop: Header=BB1_18 Depth=1
	srli	t1, t2, 2
	addi	t0, t0, -2
	andi	t2, t2, 3
	bge	a2, t2, .LBB1_28
.LBB1_22:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	bne	t2, a1, .LBB1_32
# %bb.23:                               # %bb_19.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bltu	a4, t0, .LBB1_34
# %bb.24:                               # %bb_3.i63.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	a0, s0, .LBB1_40
# %bb.25:                               # %bb_5.i81.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	t2, a0, 2
	add	t2, t2, s2
	lw	t2, 0(t2)
	j	.LBB1_41
.LBB1_26:                               #   in Loop: Header=BB1_18 Depth=1
	li	t1, 0
.LBB1_27:                               # %bb_7.i.i
                                        #   in Loop: Header=BB1_18 Depth=1
	addi	a0, a0, 1
	sll	t3, t1, t0
	or	t2, t3, t2
	sub	t3, a1, t0
	srl	t1, t1, t3
	addi	t0, t0, 30
	andi	t2, t2, 3
	blt	a2, t2, .LBB1_22
.LBB1_28:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	beqz	t2, .LBB1_17
# %bb.29:                               # %bb_16.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	t0, a3, .LBB1_37
# %bb.30:                               # %bb_3.i27.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	a0, s0, .LBB1_43
# %bb.31:                               # %bb_5.i45.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	t2, a0, 2
	add	t2, t2, s2
	lw	t2, 0(t2)
	j	.LBB1_44
.LBB1_32:                               # %bb_22.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	a0, s0, .LBB1_38
# %bb.33:                               # %bb_25.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	t2, a0, 2
	add	t2, t2, s2
	lw	t2, 0(t2)
	bnez	t0, .LBB1_39
	j	.LBB1_15
.LBB1_34:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit88.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	andi	t3, t1, 15
	srli	t2, t1, 4
	slli	t3, t3, 2
	add	t3, t3, s4
	lw	t1, 0(t3)
	addi	t5, t0, -4
	andi	t4, t1, -1024
	bgeu	t5, a5, .LBB1_42
# %bb.35:                               # %bb_3.i99.i
                                        #   in Loop: Header=BB1_18 Depth=1
	bgeu	a0, s0, .LBB1_46
# %bb.36:                               # %bb_5.i117.i
                                        #   in Loop: Header=BB1_18 Depth=1
	slli	t1, a0, 2
	add	t1, t1, s2
	lw	t1, 0(t1)
	j	.LBB1_47
.LBB1_37:                               # %bb_2.i19.i
                                        #   in Loop: Header=BB1_18 Depth=1
	srli	t3, t1, 4
	addi	t0, t0, -4
	j	.LBB1_45
.LBB1_38:                               #   in Loop: Header=BB1_18 Depth=1
	li	t2, 0
	beqz	t0, .LBB1_15
.LBB1_39:                               # %bb_30.i
                                        #   in Loop: Header=BB1_18 Depth=1
	sll	t3, t2, t0
	or	t3, t3, t1
	neg	t1, t0
	srl	t1, t2, t1
	mv	t2, t3
	j	.LBB1_15
.LBB1_40:                               #   in Loop: Header=BB1_18 Depth=1
	li	t2, 0
.LBB1_41:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit88.thread.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	addi	a0, a0, 1
	sll	t3, t2, t0
	or	t1, t3, t1
	andi	t1, t1, 15
	sub	t3, a3, t0
	srl	t2, t2, t3
	slli	t1, t1, 2
	add	t3, s4, t1
	lw	t1, 0(t3)
	addi	t5, t0, 28
	andi	t4, t1, -1024
.LBB1_42:                               # %bb_2.i91.i
                                        #   in Loop: Header=BB1_18 Depth=1
	srli	t1, t2, 10
	addi	t0, t5, -10
	j	.LBB1_48
.LBB1_43:                               #   in Loop: Header=BB1_18 Depth=1
	li	t2, 0
.LBB1_44:                               # %bb_7.i30.i
                                        #   in Loop: Header=BB1_18 Depth=1
	addi	a0, a0, 1
	sll	t3, t2, t0
	or	t1, t3, t1
	sub	t3, a3, t0
	srl	t3, t2, t3
	addi	t0, t0, 28
.LBB1_45:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit52.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	andi	t1, t1, 15
	slli	t1, t1, 2
	add	t1, t1, s4
	lw	t2, 0(t1)
	mv	t1, t3
	j	.LBB1_17
.LBB1_46:                               #   in Loop: Header=BB1_18 Depth=1
	li	t1, 0
.LBB1_47:                               # %bb_7.i102.i
                                        #   in Loop: Header=BB1_18 Depth=1
	addi	a0, a0, 1
	sll	t5, t1, t5
	or	t2, t5, t2
	sub	t5, a6, t0
	srl	t1, t1, t5
	addi	t0, t0, 18
.LBB1_48:                               # %"blood$squeeze_squeeze.take$0189551e6a8b1c49c5e2eda3a0700fbc.exit124.i"
                                        #   in Loop: Header=BB1_18 Depth=1
	andi	t2, t2, 1023
	or	t2, t2, t4
	j	.LBB1_16
.LBB1_49:                               # %bb_35.i
	sltu	a0, s0, a0
	xori	a0, a0, 1
.LBB1_50:                               # %"blood$squeeze_squeeze.blood_unpack$1c9899e18c896b96295394b7f0278363.exit"
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 72(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.LBB1_51:                               # %dswok0_trap
	lui	a0, 37481
	addi	a0, a0, 1863
	li	a1, -1
	call	__blood_trap_assertion_failed_id
.Lfunc_end1:
	.size	blood_unpack, .Lfunc_end1-blood_unpack
                                        # -- End function
	.option	pop
	.hidden	__blood_trap_assertion_failed_id
	.section	".note.GNU-stack","",@progbits
