	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_zmmul1p0_zaamo1p0_zalrsc1p0"
	.file	"llvm-link"
	.text
	.p2align	6                               # -- Begin function blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	.type	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1,@function
blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1: # @"blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1"
# %bb.0:                                # %entry_alloca
	li	a5, 42
	bltu	a5, a1, .LBB0_5
# %bb.1:                                # %entry_alloca
	li	a5, 17
	bgeu	a2, a5, .LBB0_5
# %bb.2:                                # %bb_14
	li	a5, 43
	mul	a5, a2, a5
	lw	a2, 8(a0)
	lw	a6, 12(a0)
	add	a1, a5, a1
	slli	a1, a1, 1
	sltu	a7, a1, a2
	snez	a5, a6
	or	a6, a7, a5
	beqz	a6, .LBB0_6
# %bb.3:                                # %idx_ok_3
	lw	a0, 0(a0)
	ori	a6, a1, 1
	sltu	a2, a6, a2
	add	a1, a0, a1
	or	a2, a2, a5
	sb	a3, 0(a1)
	beqz	a2, .LBB0_7
# %bb.4:                                # %idx_ok_5
	add	a0, a0, a6
	sb	a4, 0(a0)
.LBB0_5:                                # %common.ret
	ret
.LBB0_6:                                # %idx_trap_3
	lui	a0, 283484
	addi	a0, a0, -1614
	li	a1, 29
	call	__blood_trap_bounds_check_id
.LBB0_7:                                # %idx_trap_5
	lui	a0, 283484
	addi	a0, a0, -1614
	li	a1, 36
	call	__blood_trap_bounds_check_id
.Lfunc_end0:
	.size	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1, .Lfunc_end0-blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
                                        # -- End function
	.globl	play_step                       # -- Begin function play_step
	.p2align	2
	.type	play_step,@function
play_step:                              # @play_step
# %bb.0:                                # %entry
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	sw	s2, 96(sp)                      # 4-byte Folded Spill
	sw	s3, 92(sp)                      # 4-byte Folded Spill
	sw	s4, 88(sp)                      # 4-byte Folded Spill
	sw	s5, 84(sp)                      # 4-byte Folded Spill
	sw	s6, 80(sp)                      # 4-byte Folded Spill
	sw	s7, 76(sp)                      # 4-byte Folded Spill
	sw	s8, 72(sp)                      # 4-byte Folded Spill
	sw	s9, 68(sp)                      # 4-byte Folded Spill
	sw	s10, 64(sp)                     # 4-byte Folded Spill
	sw	s11, 60(sp)                     # 4-byte Folded Spill
	mv	s11, a1
	srli	a1, a2, 29
	beqz	a1, .LBB1_1
	j	.LBB1_254
.LBB1_1:                                # %entry
	mv	s2, a6
	mv	s9, a2
	slli	a2, a2, 2
	add	a1, a2, s11
	srli	a6, s9, 30
	sltu	a2, a1, a2
	add	a2, a6, a2
	beqz	a2, .LBB1_2
	j	.LBB1_254
.LBB1_2:                                # %dswok1
	bnez	s11, .LBB1_4
# %bb.3:                                # %dswok1
	beqz	s9, .LBB1_4
	j	.LBB1_254
.LBB1_4:                                # %psok1
	sw	s11, 40(sp)
	sw	s9, 48(sp)
	sw	zero, 52(sp)
	bgez	a4, .LBB1_5
	j	.LBB1_254
.LBB1_5:                                # %psok1
	add	a2, a3, a4
	sltu	a6, a2, a3
	beqz	a6, .LBB1_6
	j	.LBB1_254
.LBB1_6:                                # %dswok2
	bnez	a3, .LBB1_8
# %bb.7:                                # %dswok2
	beqz	a4, .LBB1_8
	j	.LBB1_254
.LBB1_8:                                # %psok2
	sw	a3, 24(sp)
	sw	a4, 32(sp)
	sw	zero, 36(sp)
	beqz	a4, .LBB1_12
# %bb.9:                                # %psok2
	bgeu	s11, a2, .LBB1_12
# %bb.10:                               # %psok2
	bgeu	a3, a1, .LBB1_12
# %bb.11:                               # %psok2
	beqz	s9, .LBB1_12
	j	.LBB1_254
.LBB1_12:                               # %djok0_1
	li	a1, 512
	li	s3, 1
	bgeu	s9, a1, .LBB1_13
	j	.LBB1_248
.LBB1_13:                               # %djok0_1
	li	a1, 1462
	bgeu	a4, a1, .LBB1_14
	j	.LBB1_248
.LBB1_14:                               # %bb_13.i.preheader
	addi	a1, a3, 1
	addi	a2, a3, 1463
	li	a3, 32
	li	a4, 15
.LBB1_15:                               # %bb_13.i
                                        # =>This Inner Loop Header: Depth=1
	sb	a3, -1(a1)
	sb	a4, 0(a1)
	addi	a1, a1, 2
	bne	a1, a2, .LBB1_15
# %bb.16:                               # %bb_15.i
	lw	a1, 0(s11)
	li	a2, 2
	andi	s8, a5, 7
	sw	s11, 20(sp)                     # 4-byte Folded Spill
	beq	a0, a2, .LBB1_28
# %bb.17:                               # %bb_15.i
	li	a2, 1
	beq	a0, a2, .LBB1_24
# %bb.18:                               # %bb_15.i
	bnez	a0, .LBB1_93
# %bb.19:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit.i.i"
	bnez	a1, .LBB1_21
# %bb.20:                               # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit136.i.3.i"
	li	a0, 1
	li	a1, 4
	li	a2, 356
	sw	a0, 0(s11)
	sw	a1, 8(s11)
	sw	a1, 12(s11)
	sw	a2, 64(s11)
	li	a0, 355
	li	a1, 354
	li	a2, 353
	sw	a0, 68(s11)
	sw	a1, 72(s11)
	sw	a2, 76(s11)
	addi	a0, sp, 40
	mv	a1, s2
	call	blood$play_play.snake_food$b1a62246709b641b7e7724fb01b17790
.LBB1_21:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit59.i.i"
	lw	a0, 8(s11)
	li	a1, 5
	bne	s8, a1, .LBB1_126
# %bb.22:                               # %bb_11.i.i
	addi	a0, a0, -1
	li	a1, 3
	bltu	a1, a0, .LBB1_125
# %bb.23:                               # %switch.lookup
.Lpcrel_hi0:
	auipc	a1, %pcrel_hi(.Lswitch.table.play_step)
	addi	a1, a1, %pcrel_lo(.Lpcrel_hi0)
	add	a0, a1, a0
	lbu	a0, 0(a0)
	j	.LBB1_126
.LBB1_24:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit.i17.i"
	bnez	a1, .LBB1_26
# %bb.25:                               # %bb_2.i38.i
	li	a0, 1
	li	a1, 10
	sw	a0, 0(s11)
	sw	a1, 16(s11)
.LBB1_26:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit67.i.i"
	lw	a0, 8(s11)
	lw	a1, 20(s11)
	andi	a5, a5, 3
	xori	a2, a5, 1
	addi	a1, a1, 1
	or	a2, a2, a0
	mv	s0, a1
	sw	a1, 20(s11)
	bnez	a2, .LBB1_96
# %bb.27:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit67.i.i"
	li	a1, 28
	j	.LBB1_97
.LBB1_28:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit.i52.i"
	bnez	a1, .LBB1_30
# %bb.29:                               # %bb_2.i72.i
	li	a0, 1
	sw	a0, 0(s11)
	addi	a0, sp, 40
	mv	a1, s2
	call	blood$play_play.new_tile$4b66a3e5ed9d12b82331896da77522d7
	slli	a0, s2, 2
	add	a0, a0, s2
	addi	a1, a0, 1
	addi	a0, sp, 40
	call	blood$play_play.new_tile$4b66a3e5ed9d12b82331896da77522d7
.LBB1_30:                               # %bb_4.i55.i
	addi	a1, s8, -1
	li	a0, 3
	bltu	a0, a1, .LBB1_66
# %bb.31:                               # %bb_8.i70.i
	li	t5, 0
	li	a1, 0
	li	a2, 4
	li	a3, 2
	li	a4, 1
	li	a5, 3
.LBB1_32:                               # %bb_5.preheader.i.i.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_33 Depth 2
	li	a6, 0
	li	t6, 0
	li	a7, 0
	slli	t0, a1, 2
	addi	t1, a1, 12
	addi	t2, t0, 3
	addi	t3, t0, 4
	mv	t4, a5
.LBB1_33:                               # %bb_7.i.i.i
                                        #   Parent Loop BB1_32 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	beq	s8, a0, .LBB1_38
# %bb.34:                               # %bb_7.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	beq	s8, a3, .LBB1_37
# %bb.35:                               # %bb_7.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	bne	s8, a4, .LBB1_39
# %bb.36:                               # %bb_2.i.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	slli	s0, a6, 2
	add	s0, s0, a1
	j	.LBB1_40
.LBB1_37:                               # %bb_5.i.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	slli	s0, a6, 2
	sub	s0, t1, s0
	j	.LBB1_40
.LBB1_38:                               # %bb_8.i.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	add	s0, a6, t0
	j	.LBB1_40
.LBB1_39:                               # %bb_9.i.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	mv	s0, t4
.LBB1_40:                               # %"blood$play_play.tile$047a40d290fce3af191244f1813e4111.exit.i.i.i"
                                        #   in Loop: Header=BB1_33 Depth=2
	addi	s0, s0, 16
	srai	s1, s0, 31
	sltu	s3, s0, s9
	seqz	s1, s1
	and	s1, s1, s3
	bnez	s1, .LBB1_41
	j	.LBB1_249
.LBB1_41:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit29.i.i.i"
                                        #   in Loop: Header=BB1_33 Depth=2
	slli	s0, s0, 2
	add	s0, s11, s0
	lw	s3, 0(s0)
	beqz	s3, .LBB1_47
# %bb.42:                               # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit53.i.i.i"
                                        #   in Loop: Header=BB1_33 Depth=2
	sw	zero, 0(s0)
	bne	s3, t6, .LBB1_48
# %bb.43:                               # %bb_13.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	addi	t5, a7, -1
	beq	s8, a0, .LBB1_54
# %bb.44:                               # %bb_13.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	beq	s8, a3, .LBB1_52
# %bb.45:                               # %bb_13.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	bne	s8, a4, .LBB1_56
# %bb.46:                               # %bb_2.i62.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	slli	t5, t5, 2
	add	t5, t5, a1
	j	.LBB1_57
.LBB1_47:                               #   in Loop: Header=BB1_33 Depth=2
	mv	s3, t6
	j	.LBB1_62
.LBB1_48:                               # %bb_14.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	beq	s8, a0, .LBB1_55
# %bb.49:                               # %bb_14.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	beq	s8, a3, .LBB1_53
# %bb.50:                               # %bb_14.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	bne	s8, a4, .LBB1_59
# %bb.51:                               # %bb_2.i78.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	slli	t6, a7, 2
	add	t6, t6, a1
	j	.LBB1_60
.LBB1_52:                               # %bb_5.i59.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	slli	t5, t5, 2
	sub	t5, t1, t5
	j	.LBB1_57
.LBB1_53:                               # %bb_5.i75.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	slli	t6, a7, 2
	sub	t6, t1, t6
	j	.LBB1_60
.LBB1_54:                               # %bb_8.i54.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	add	t5, t5, t0
	j	.LBB1_57
.LBB1_55:                               # %bb_8.i70.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	add	t6, a7, t0
	j	.LBB1_60
.LBB1_56:                               # %bb_9.i65.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	sub	t5, t3, a7
.LBB1_57:                               # %"blood$play_play.tile$047a40d290fce3af191244f1813e4111.exit69.i.i.i"
                                        #   in Loop: Header=BB1_33 Depth=2
	addi	t5, t5, 16
	srai	s0, t5, 31
	sltu	s1, t5, s9
	seqz	s0, s0
	and	s0, s0, s1
	bnez	s0, .LBB1_58
	j	.LBB1_250
.LBB1_58:                               # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit37.i.i.i"
                                        #   in Loop: Header=BB1_33 Depth=2
	li	s3, 0
	slli	t5, t5, 2
	addi	s0, t6, 1
	add	t5, s11, t5
	sw	s0, 0(t5)
	lw	t5, 4(s11)
	sll	t6, a3, t6
	add	t5, t5, t6
	sw	t5, 4(s11)
	li	t5, 1
	j	.LBB1_62
.LBB1_59:                               # %bb_9.i81.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	sub	t6, t2, a7
.LBB1_60:                               # %"blood$play_play.tile$047a40d290fce3af191244f1813e4111.exit85.i.i.i"
                                        #   in Loop: Header=BB1_33 Depth=2
	addi	t6, t6, 16
	srai	s0, t6, 31
	sltu	s1, t6, s9
	seqz	s0, s0
	and	s0, s0, s1
	bnez	s0, .LBB1_61
	j	.LBB1_250
.LBB1_61:                               # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit45.i.i.i"
                                        #   in Loop: Header=BB1_33 Depth=2
	slli	t6, t6, 2
	xor	s0, a6, a7
	add	t6, s11, t6
	sw	s3, 0(t6)
	snez	t6, s0
	or	t5, t6, t5
	addi	a7, a7, 1
.LBB1_62:                               # %bb_20.i.i.i
                                        #   in Loop: Header=BB1_33 Depth=2
	addi	a6, a6, 1
	addi	t4, t4, -1
	mv	t6, s3
	bne	a6, a2, .LBB1_33
# %bb.63:                               # %bb_21.i.i.i
                                        #   in Loop: Header=BB1_32 Depth=1
	addi	a1, a1, 1
	addi	a5, a5, 4
	bne	a1, a2, .LBB1_32
# %bb.64:                               # %"blood$play_play.slide$6f9aaacd619cc90dd47d104371e58f28.exit.i.i"
	andi	a0, t5, 1
	beqz	a0, .LBB1_66
# %bb.65:                               # %bb_10.i.i
	addi	a0, sp, 40
	mv	a1, s2
	call	blood$play_play.new_tile$4b66a3e5ed9d12b82331896da77522d7
.LBB1_66:                               # %bb_12.i.i
	mv	a0, s9
	li	s9, 0
	li	s10, 0
	addi	a1, a0, -16
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	sltu	a0, a0, a1
	addi	a0, a0, -1
	sw	a1, 4(sp)                       # 4-byte Folded Spill
	and	a0, a0, a1
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	lui	a0, 2
	addi	a0, a0, 1807
	sw	a0, 12(sp)                      # 4-byte Folded Spill
.LBB1_67:                               # %bb_15.i.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_74 Depth 2
                                        #     Child Loop BB1_76 Depth 2
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	bne	s10, a0, .LBB1_68
	j	.LBB1_249
.LBB1_68:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit38.i.i"
                                        #   in Loop: Header=BB1_67 Depth=1
	slli	a0, s10, 2
	add	a0, s11, a0
	lw	s11, 64(a0)
	bnez	s11, .LBB1_70
# %bb.69:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit38.i.i"
                                        #   in Loop: Header=BB1_67 Depth=1
	li	s2, 8
	j	.LBB1_71
.LBB1_70:                               #   in Loop: Header=BB1_67 Depth=1
	addi	s2, s11, 17
.LBB1_71:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit38.i.i"
                                        #   in Loop: Header=BB1_67 Depth=1
	li	a0, 31
	bge	a0, s2, .LBB1_73
# %bb.72:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit38.i.i"
                                        #   in Loop: Header=BB1_67 Depth=1
	li	s2, 15
.LBB1_73:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit38.i.i"
                                        #   in Loop: Header=BB1_67 Depth=1
	andi	s5, s10, -4
	andi	a0, s9, 3
	slli	a1, a0, 1
	slli	a0, a0, 3
	addi	s8, s5, 4
	or	a0, a0, a1
	addi	s5, s5, 1
	addi	s0, a0, 11
	addi	s6, a0, 2
	andi	a0, s10, 3
	slli	a1, a0, 1
	slli	a0, a0, 3
	or	s1, a0, a1
	andi	s3, s10, 12
	addi	s4, s1, 1
	addi	s7, s3, 4
.LBB1_74:                               # %bb_27.i.i
                                        #   Parent Loop BB1_67 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addi	a0, sp, 24
	li	a3, 45
	mv	a1, s6
	mv	a2, s3
	mv	a4, s2
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	a0, sp, 24
	li	a3, 45
	mv	a1, s6
	mv	a2, s7
	mv	a4, s2
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	s6, s6, 1
	bne	s6, s0, .LBB1_74
# %bb.75:                               # %bb_30.preheader.i.i
                                        #   in Loop: Header=BB1_67 Depth=1
	addi	s6, s1, 11
.LBB1_76:                               # %bb_32.i.i
                                        #   Parent Loop BB1_67 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addi	a0, sp, 24
	li	a3, 124
	li	a4, 8
	mv	a1, s4
	mv	a2, s5
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	a0, sp, 24
	li	a3, 124
	li	a4, 8
	mv	a1, s6
	mv	a2, s5
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	s5, s5, 1
	bne	s5, s8, .LBB1_76
# %bb.77:                               # %bb_34.i.i
                                        #   in Loop: Header=BB1_67 Depth=1
	blez	s11, .LBB1_82
# %bb.78:                               # %bb_36.i69.i
                                        #   in Loop: Header=BB1_67 Depth=1
	li	a0, 1
	sll	a3, a0, s11
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	bge	a0, a3, .LBB1_80
# %bb.79:                               # %bb_36.i69.i
                                        #   in Loop: Header=BB1_67 Depth=1
	li	a1, 7
	j	.LBB1_81
.LBB1_80:                               #   in Loop: Header=BB1_67 Depth=1
	slti	a0, a3, 100
	xori	a1, a0, 1
	addi	a1, a1, 5
.LBB1_81:                               # %bb_36.i69.i
                                        #   in Loop: Header=BB1_67 Depth=1
	add	a1, a1, s4
	addi	a2, s3, 2
	addi	a0, sp, 24
	mv	a4, s2
	call	blood$play_play.number$ca9aa05f159214d3e35f1f7e8e1bb1dd
.LBB1_82:                               # %bb_46.i68.i
                                        #   in Loop: Header=BB1_67 Depth=1
	addi	s10, s10, 1
	addi	s9, s9, 1
	lw	s11, 20(sp)                     # 4-byte Folded Reload
	li	a0, 16
	bne	s10, a0, .LBB1_67
# %bb.83:                               # %bb_47.i.i
	li	a0, 0
	addi	a1, s11, 64
	li	a2, 3
	li	a3, 11
	li	a4, 16
	lw	a7, 8(sp)                       # 4-byte Folded Reload
	lw	t0, 4(sp)                       # 4-byte Folded Reload
.LBB1_84:                               # %bb_3.i.i.i
                                        # =>This Inner Loop Header: Depth=1
	beq	t0, a0, .LBB1_249
# %bb.85:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit22.i.i.i"
                                        #   in Loop: Header=BB1_84 Depth=1
	lw	a5, 0(a1)
	beqz	a5, .LBB1_95
# %bb.86:                               # %bb_8.i.i.i
                                        #   in Loop: Header=BB1_84 Depth=1
	andi	a6, a0, 3
	beq	a6, a2, .LBB1_89
# %bb.87:                               # %bb_10.i40.i.i
                                        #   in Loop: Header=BB1_84 Depth=1
	addi	a6, a0, 17
	bgeu	a6, a7, .LBB1_249
# %bb.88:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit15.i.i.i"
                                        #   in Loop: Header=BB1_84 Depth=1
	lw	a6, 4(a1)
	beq	a6, a5, .LBB1_95
.LBB1_89:                               # %bb_14.i42.i.i
                                        #   in Loop: Header=BB1_84 Depth=1
	bltu	a3, a0, .LBB1_91
# %bb.90:                               # %bb_16.i.i.i
                                        #   in Loop: Header=BB1_84 Depth=1
	lw	a6, 16(a1)
	beq	a6, a5, .LBB1_95
.LBB1_91:                               # %bb_20.i43.i.i
                                        #   in Loop: Header=BB1_84 Depth=1
	addi	a0, a0, 1
	addi	a1, a1, 4
	bne	a0, a4, .LBB1_84
# %bb.92:
	li	s3, 1
	j	.LBB1_248
.LBB1_93:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit.i85.i"
	beqz	a1, .LBB1_107
# %bb.94:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit.i85.i.blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit87.i.i_crit_edge"
	lw	s3, 16(s11)
	lw	s4, 20(s11)
	j	.LBB1_108
.LBB1_95:
	li	s3, 0
	j	.LBB1_248
.LBB1_96:
	lw	a1, 12(s11)
.LBB1_97:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit67.i.i"
	add	a6, a1, a0
	addi	a1, a1, -4
	slti	a2, a6, 1
	addi	a0, s9, -17
	addi	a2, a2, -1
	and	a1, a2, a1
	and	a7, a2, a6
	li	a3, 41
	sw	a7, 8(s11)
	sw	a1, 12(s11)
	mv	a2, a0
	bltu	a0, a3, .LBB1_99
# %bb.98:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit67.i.i"
	li	a2, 41
.LBB1_99:                               # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit67.i.i"
	lw	a1, 84(s11)
	slli	a2, a2, 2
	add	a3, a2, s11
	addi	a2, s11, 68
	addi	a3, a3, 72
.LBB1_100:                              # %bb_23.i26.i
                                        # =>This Inner Loop Header: Depth=1
	beqz	a0, .LBB1_249
# %bb.101:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit73.i.i"
                                        #   in Loop: Header=BB1_100 Depth=1
	lw	a4, 0(a2)
	sw	a4, -4(a2)
	addi	a2, a2, 4
	addi	a0, a0, -1
	bne	a2, a3, .LBB1_100
# %bb.102:                              # %bb_25.i28.i
	blez	a1, .LBB1_105
# %bb.103:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit79.i.i"
	lw	a0, 84(s11)
	bnez	a0, .LBB1_105
# %bb.104:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit85.i.i"
	lw	a0, 4(s11)
	addi	a0, a0, 1
	sw	a0, 4(s11)
.LBB1_105:                              # %bb_31.i.i
	lw	a1, 16(s11)
	addi	a1, a1, -1
	sw	a6, 16(sp)                      # 4-byte Folded Spill
	sw	a7, 12(sp)                      # 4-byte Folded Spill
	blez	a1, .LBB1_112
# %bb.106:
	li	a0, 0
	j	.LBB1_231
.LBB1_107:                              # %bb_2.i133.i
	lui	a0, 648056
	addi	a0, a0, -1615
	mul	a0, s2, a0
	lui	a1, 885554
	lui	a2, 149797
	lui	a3, 78744
	addi	a1, a1, -1992
	addi	a2, a2, -1755
	addi	a3, a3, -1217
	add	a1, a0, a1
	add	a0, a0, a3
	srli	a1, a1, 12
	srli	a0, a0, 12
	mulhu	a3, a1, a2
	mulhu	a2, a0, a2
	li	a4, 1
	add	a1, a1, a3
	slli	a3, a3, 3
	add	a0, a0, a2
	slli	a2, a2, 3
	sub	a1, a1, a3
	li	s3, 3
	sub	a0, a0, a2
	li	s4, -1
	sw	a0, 28(s11)
	sw	a4, 0(s11)
	sw	a1, 8(s11)
	sw	s3, 16(s11)
	sw	s4, 20(s11)
.LBB1_108:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit87.i.i"
	lw	s5, 12(s11)
	li	a0, 1
	beq	s8, a0, .LBB1_141
# %bb.109:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit87.i.i"
	li	a0, 4
	beq	s8, a0, .LBB1_116
# %bb.110:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit87.i.i"
	li	a0, 3
	bne	s8, a0, .LBB1_143
# %bb.111:                              # %bb_10.thread.i.i
	addi	s6, s3, -1
	j	.LBB1_117
.LBB1_112:                              # %bb_33.i.i
	lui	a0, 648056
	addi	a0, a0, -1615
	mul	a2, s2, a0
	lui	a0, 483532
	addi	a0, a0, 1550
	add	a0, a2, a0
	lui	a3, 349525
	srli	a0, a0, 12
	addi	a3, a3, 1366
	mulhu	a4, a0, a3
	slli	a5, a4, 1
	sub	a0, a0, a4
	sub	a0, a0, a5
	addi	a0, a0, 1
	bnez	a1, .LBB1_114
# %bb.113:                              # %bb_36.i.i
	lui	a1, 725299
	addi	a1, a1, -1771
	add	a1, a2, a1
	lui	a2, 699051
	srli	a1, a1, 12
	addi	a2, a2, -1365
	mul	a1, a1, a2
	bltu	a1, a3, .LBB1_229
.LBB1_114:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit97.i.i"
	lw	a1, 4(s11)
	li	a2, 44
	bge	a2, a1, .LBB1_202
# %bb.115:
	li	a1, 20
	j	.LBB1_203
.LBB1_116:                              # %bb_12.i131.i
	addi	s6, s3, 1
.LBB1_117:                              # %bb_10.thread.i.i
	mv	a0, s11
	mv	a1, s9
	li	a2, 0
	mv	a3, s5
	mv	a4, s6
	mv	a5, s4
	call	blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d
	andi	a0, a0, 1
	bnez	a0, .LBB1_119
# %bb.118:                              # %bb_10.thread.i.i
	mv	s6, s3
.LBB1_119:                              # %bb_10.thread.i.i
	mv	s3, s6
.LBB1_120:                              # %bb_51.thread.i.i
	lw	a0, 32(s11)
	lui	a1, 629146
	addi	a1, a1, -1639
	mulh	a0, a0, a1
	lw	a2, 24(s11)
	srli	a1, a0, 31
	srai	a0, a0, 1
	add	a1, a0, a1
	li	a3, -9
	addi	a0, a2, 1
	blt	a3, a1, .LBB1_122
# %bb.121:                              # %bb_51.thread.i.i
	li	a1, -9
.LBB1_122:                              # %bb_51.thread.i.i
	addi	a1, a1, 11
	addi	s8, s8, -2
	slt	a1, a0, a1
	seqz	a2, s8
	xori	a1, a1, 1
	or	a1, a2, a1
	addi	a2, a1, -1
	and	a0, a2, a0
	sw	s5, 12(s11)
	sw	s3, 16(s11)
	sw	s4, 20(s11)
	sw	a0, 24(s11)
	beqz	a1, .LBB1_124
# %bb.123:                              # %bb_51.thread.i.i.bb_57.i.i_crit_edge
	addi	s4, s4, 1
	j	.LBB1_146
.LBB1_124:
	li	s3, 0
	j	.LBB1_211
.LBB1_125:
	li	a0, 1
.LBB1_126:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	addi	a1, s8, -1
	addi	a2, a0, -2
	seqz	a1, a1
	snez	a2, a2
	and	a1, a1, a2
	beqz	a1, .LBB1_128
# %bb.127:
	li	a0, 1
.LBB1_128:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	addi	a1, s8, -2
	addi	a2, a0, -1
	seqz	a1, a1
	snez	a2, a2
	and	a1, a1, a2
	li	a3, 2
	li	a2, 2
	bnez	a1, .LBB1_130
# %bb.129:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	mv	a2, a0
.LBB1_130:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	addi	a0, s8, -3
	addi	a1, a2, -4
	seqz	a0, a0
	snez	a1, a1
	and	a0, a0, a1
	beqz	a0, .LBB1_132
# %bb.131:
	li	a2, 3
.LBB1_132:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	addi	s8, s8, -4
	addi	a0, a2, -3
	seqz	a1, s8
	snez	a0, a0
	and	a0, a1, a0
	beqz	a0, .LBB1_134
# %bb.133:
	li	a2, 4
.LBB1_134:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	lw	a1, 64(s11)
	lui	a0, 195084
	addi	a0, a0, -381
	mulh	a0, a1, a0
	srli	a4, a0, 31
	srai	a0, a0, 3
	add	a0, a0, a4
	li	a4, 43
	mul	a4, a0, a4
	sw	a2, 8(s11)
	sub	a1, a1, a4
	blt	a3, a2, .LBB1_138
# %bb.135:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	li	a3, 1
	beq	a2, a3, .LBB1_171
# %bb.136:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	li	a3, 2
	bne	a2, a3, .LBB1_174
# %bb.137:                              # %bb_55.i.i
	lui	a2, 493448
	addi	a0, a0, 1
	j	.LBB1_172
.LBB1_138:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	li	a3, 3
	beq	a2, a3, .LBB1_173
# %bb.139:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit65.i.i"
	li	a3, 4
	bne	a2, a3, .LBB1_174
# %bb.140:                              # %bb_63.i.i
	addi	a1, a1, 1
	slli	a2, a1, 24
	srai	a2, a2, 24
	slli	a3, a2, 1
	slli	a2, a2, 2
	add	a2, a2, a3
	srli	a3, a2, 31
	srli	a2, a2, 8
	add	a2, a2, a3
	li	a3, 43
	mul	a2, a2, a3
	sub	a1, a1, a2
	slli	a1, a1, 24
	srai	a1, a1, 24
	j	.LBB1_174
.LBB1_141:                              # %bb_18.i.i
	addi	a0, s5, 1
	andi	s6, a0, 3
	mv	a0, s11
	mv	a1, s9
	li	a2, 0
	mv	a3, s6
	mv	a4, s3
	mv	a5, s4
	call	blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d
	andi	a0, a0, 1
	beqz	a0, .LBB1_205
# %bb.142:
	mv	s5, s6
	j	.LBB1_120
.LBB1_143:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit99.i.i"
	li	a0, 5
	bne	s8, a0, .LBB1_120
.LBB1_144:                              # %bb_46.i128.i
                                        # =>This Inner Loop Header: Depth=1
	addi	s4, s4, 1
	mv	a0, s11
	mv	a1, s9
	li	a2, 0
	mv	a3, s5
	mv	a4, s3
	mv	a5, s4
	call	blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d
	andi	a0, a0, 1
	bnez	a0, .LBB1_144
# %bb.145:                              # %bb_51.thread.i.thread.i
	addi	a0, s4, -1
	sw	s5, 12(s11)
	sw	s3, 16(s11)
	sw	a0, 20(s11)
	sw	zero, 24(s11)
.LBB1_146:                              # %bb_57.i.i
	mv	a0, s11
	mv	a1, s9
	li	a2, 0
	mv	a3, s5
	mv	a4, s3
	mv	a5, s4
	call	blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d
	andi	a0, a0, 1
	beqz	a0, .LBB1_148
# %bb.147:                              # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit215.i.i"
	li	s3, 0
	sw	s4, 20(s11)
	j	.LBB1_211
.LBB1_148:                              # %bb_61.i.i
	lw	a0, 8(s11)
	lw	a1, 12(s11)
	call	blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165
	li	a1, 0
	li	a2, 15
	li	a3, 16
.LBB1_149:                              # %bb_3.i.i111.i
                                        # =>This Inner Loop Header: Depth=1
	lw	a4, 20(s11)
	srli	a5, a1, 2
	add	a4, a4, a5
	bltz	a4, .LBB1_153
# %bb.150:                              # %bb_3.i.i111.i
                                        #   in Loop: Header=BB1_149 Depth=1
	srl	a5, a0, a2
	andi	a5, a5, 1
	beqz	a5, .LBB1_153
# %bb.151:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit55.i.i.i"
                                        #   in Loop: Header=BB1_149 Depth=1
	lw	a5, 16(s11)
	slli	a6, a4, 1
	slli	a4, a4, 3
	add	a4, a4, a6
	andi	a6, a1, 3
	add	a4, a4, a6
	add	a4, a4, a5
	addi	a4, a4, 16
	srai	a5, a4, 31
	sltu	a6, a4, s9
	seqz	a5, a5
	and	a5, a5, a6
	beqz	a5, .LBB1_250
# %bb.152:                              # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit137.i.i.i"
                                        #   in Loop: Header=BB1_149 Depth=1
	lw	a5, 8(s11)
	slli	a4, a4, 2
	addi	a5, a5, 1
	add	a4, s11, a4
	sw	a5, 0(a4)
.LBB1_153:                              # %bb_10.i.i115.i
                                        #   in Loop: Header=BB1_149 Depth=1
	addi	a1, a1, 1
	addi	a2, a2, -1
	bne	a1, a3, .LBB1_149
# %bb.154:                              # %bb_16.preheader.i.i.i.preheader
	li	a0, 0
	addi	a1, s11, 64
	addi	a2, s11, 100
	li	a3, 16
	li	a4, 10
	li	a5, 5
.LBB1_155:                              # %bb_16.preheader.i.i.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_156 Depth 2
                                        #     Child Loop BB1_161 Depth 2
	slli	a6, a3, 1
	slli	a7, a3, 3
	slli	t0, a3, 5
	add	a6, a7, a6
	add	a7, t0, a7
	addi	t0, a6, 16
	add	t2, a1, a7
	li	t1, 1
	li	t3, 10
.LBB1_156:                              # %bb_18.i.i.i
                                        #   Parent Loop BB1_155 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srai	t4, t0, 31
	sltu	t5, t0, s9
	seqz	t4, t4
	and	t4, t4, t5
	beqz	t4, .LBB1_249
# %bb.157:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit49.i.i.i"
                                        #   in Loop: Header=BB1_156 Depth=2
	lw	t4, 0(t2)
	snez	t4, t4
	addi	t3, t3, -1
	and	t1, t4, t1
	addi	t2, t2, 4
	addi	t0, t0, 1
	bnez	t3, .LBB1_156
# %bb.158:                              # %bb_24.i.i.i
                                        #   in Loop: Header=BB1_155 Depth=1
	beqz	t1, .LBB1_168
# %bb.159:                              # %bb_26.i.i.i
                                        #   in Loop: Header=BB1_155 Depth=1
	addi	t0, a6, 9
	addi	a0, a0, 1
	bltz	t0, .LBB1_167
# %bb.160:                              # %bb_30.i.i.i.preheader
                                        #   in Loop: Header=BB1_155 Depth=1
	addi	a6, a6, 15
	add	a7, a2, a7
.LBB1_161:                              # %bb_30.i.i.i
                                        #   Parent Loop BB1_155 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addi	t0, a6, -6
	bltu	t0, a4, .LBB1_164
# %bb.162:                              # %bb_33.i.i.i
                                        #   in Loop: Header=BB1_161 Depth=2
	srai	t0, a6, 31
	sltu	t1, a6, s9
	seqz	t0, t0
	and	t0, t0, t1
	beqz	t0, .LBB1_249
# %bb.163:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit42.i.i.i"
                                        #   in Loop: Header=BB1_161 Depth=2
	lw	t0, -40(a7)
	j	.LBB1_165
.LBB1_164:                              #   in Loop: Header=BB1_161 Depth=2
	li	t0, 0
.LBB1_165:                              # %bb_35.i.i.i
                                        #   in Loop: Header=BB1_161 Depth=2
	addi	t1, a6, 10
	srai	t2, t1, 31
	sltu	t1, t1, s9
	seqz	t2, t2
	and	t1, t2, t1
	beqz	t1, .LBB1_250
# %bb.166:                              # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit129.i.i.i"
                                        #   in Loop: Header=BB1_161 Depth=2
	addi	a6, a6, -1
	sw	t0, 0(a7)
	addi	a7, a7, -4
	bne	a6, a5, .LBB1_161
.LBB1_167:                              # %bb_37.i.i.i
                                        #   in Loop: Header=BB1_155 Depth=1
	bgez	a3, .LBB1_155
	j	.LBB1_169
.LBB1_168:                              # %bb_27.i.i.i
                                        #   in Loop: Header=BB1_155 Depth=1
	addi	a3, a3, -1
	bgez	a3, .LBB1_155
.LBB1_169:                              # %bb_38.i.i.i
	lw	a1, 32(s11)
	lw	a2, 4(s11)
	add	a3, a1, a0
	li	a1, 3
	sw	a3, 32(s11)
	bltu	a1, a0, .LBB1_209
# %bb.170:                              # %switch.lookup51
.Lpcrel_hi1:
	auipc	a3, %pcrel_hi(.Lswitch.table.play_step.1)
	addi	a3, a3, %pcrel_lo(.Lpcrel_hi1)
	add	a0, a3, a0
	lbu	a0, 0(a0)
	j	.LBB1_210
.LBB1_171:                              # %bb_53.thread.i.i
	lui	a2, 493448
	addi	a0, a0, 16
.LBB1_172:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit77.i.i"
	addi	a2, a2, -1927
	mulh	a2, a0, a2
	srli	a3, a2, 31
	srai	a2, a2, 3
	add	a2, a2, a3
	slli	a3, a2, 4
	sub	a0, a0, a2
	sub	a0, a0, a3
	j	.LBB1_174
.LBB1_173:                              # %bb_59.i.i
	sgtz	a2, a1
	neg	a2, a2
	ori	a2, a2, 42
	add	a1, a2, a1
.LBB1_174:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit77.i.i"
	li	a2, 43
	mul	a2, a0, a2
	lw	s4, 12(s11)
	lw	a0, 16(s11)
	addi	s5, s4, -1
	add	a1, a2, a1
	li	s3, 0
	blez	s5, .LBB1_180
# %bb.175:                              # %bb_68.i.i.preheader
	addi	a2, s11, 64
	li	a3, 16
	mv	a4, s5
.LBB1_176:                              # %bb_68.i.i
                                        # =>This Inner Loop Header: Depth=1
	srai	a5, a3, 31
	sltu	a6, a3, s9
	seqz	a5, a5
	and	a5, a5, a6
	beqz	a5, .LBB1_249
# %bb.177:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit83.i.i"
                                        #   in Loop: Header=BB1_176 Depth=1
	lw	a5, 0(a2)
	bne	a5, a1, .LBB1_179
# %bb.178:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit83.i.i"
                                        #   in Loop: Header=BB1_176 Depth=1
	li	s3, 1
.LBB1_179:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit83.i.i"
                                        #   in Loop: Header=BB1_176 Depth=1
	addi	a4, a4, -1
	addi	a2, a2, 4
	addi	a3, a3, 1
	bnez	a4, .LBB1_176
.LBB1_180:                              # %bb_74.i.i
	bne	a1, a0, .LBB1_182
# %bb.181:                              # %bb_76.i.i
	lw	a2, 4(s11)
	slti	a3, s4, 400
	addi	a2, a2, 1
	add	s4, s4, a3
	sw	a2, 4(s11)
	sw	s4, 12(s11)
	addi	s5, s4, -1
.LBB1_182:                              # %bb_82.i.i
	addi	s7, s5, 16
	slli	s6, s5, 2
	blez	s5, .LBB1_187
# %bb.183:                              # %bb_85.i.i.preheader
	add	a2, s6, s11
	addi	a3, a2, 64
	li	a2, 1
	mv	a4, s7
.LBB1_184:                              # %bb_85.i.i
                                        # =>This Inner Loop Header: Depth=1
	addi	a5, a4, -1
	srai	a6, a5, 31
	sltu	a7, a5, s9
	seqz	a6, a6
	and	a6, a6, a7
	beqz	a6, .LBB1_249
# %bb.185:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit96.i.i"
                                        #   in Loop: Header=BB1_184 Depth=1
	srai	a6, a4, 31
	sltu	a7, a4, s9
	seqz	a6, a6
	and	a6, a6, a7
	beqz	a6, .LBB1_250
# %bb.186:                              # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit165.i.i"
                                        #   in Loop: Header=BB1_184 Depth=1
	lw	a6, -4(a3)
	sw	a6, 0(a3)
	addi	a3, a3, -4
	addi	a6, a4, -16
	mv	a4, a5
	blt	a2, a6, .LBB1_184
.LBB1_187:                              # %bb_87.i.i
	sw	a1, 64(s11)
	bne	a1, a0, .LBB1_189
# %bb.188:                              # %bb_89.i.i
	addi	a0, sp, 40
	mv	a1, s2
	call	blood$play_play.snake_food$b1a62246709b641b7e7724fb01b17790
.LBB1_189:                              # %bb_91.i.i
	lw	a0, 16(s11)
	lui	a1, 195084
	addi	a1, a1, -381
	mulh	a1, a0, a1
	srli	a2, a1, 31
	srai	a1, a1, 3
	add	a2, a1, a2
	li	a1, 43
	mul	a1, a2, a1
	sub	a1, a0, a1
	addi	a0, sp, 24
	li	a3, 42
	li	a4, 9
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	bltz	s5, .LBB1_248
# %bb.190:                              # %bb_94.lr.ph.i.i
	srai	a0, s7, 31
	beqz	a0, .LBB1_192
# %bb.191:                              # %bb_94.lr.ph.i.i
	mv	s1, s9
	li	a0, 1
	j	.LBB1_193
.LBB1_192:
	mv	s1, s9
	sltu	a0, s7, s9
	xori	a0, a0, 1
.LBB1_193:                              # %bb_94.lr.ph.i.i
	bnez	a0, .LBB1_249
# %bb.194:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit115.i.i.preheader"
	slli	s7, s7, 2
	add	s7, s11, s7
	lw	a0, 0(s7)
	lui	s2, 195084
	addi	s2, s2, -381
	mulh	a1, a0, s2
	srli	a2, a1, 31
	srai	a1, a1, 3
	add	a2, a1, a2
	li	s7, 43
	mul	a1, a2, s7
	sub	a1, a0, a1
	beqz	s5, .LBB1_201
# %bb.195:                              # %bb_102.i.i.preheader
	addi	s8, s5, 15
	add	a0, s6, s11
	slli	s5, s5, 3
	addi	s0, a0, 60
	add	s6, s5, s6
	lui	s5, 524288
	li	s9, -1
	li	s10, 31
	li	s11, 15
.LBB1_196:                              # %bb_102.i.i
                                        # =>This Inner Loop Header: Depth=1
	beqz	s4, .LBB1_252
# %bb.197:                              # %dz_nz_22.i.i
                                        #   in Loop: Header=BB1_196 Depth=1
	bne	s4, s9, .LBB1_199
# %bb.198:                              # %dz_nz_22.i.i
                                        #   in Loop: Header=BB1_196 Depth=1
	add	a0, s6, s5
	beqz	a0, .LBB1_253
.LBB1_199:                              # %bb_103.i.i
                                        #   in Loop: Header=BB1_196 Depth=1
	div	a0, s6, s4
	sub	a4, s10, a0
	addi	a0, sp, 24
	li	a3, 111
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	srai	a0, s8, 31
	sltu	a1, s8, s1
	seqz	a0, a0
	and	a0, a0, a1
	beqz	a0, .LBB1_249
# %bb.200:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit115.i.i"
                                        #   in Loop: Header=BB1_196 Depth=1
	lw	a0, 0(s0)
	mulh	a1, a0, s2
	srli	a2, a1, 31
	srai	a1, a1, 3
	add	a2, a1, a2
	mul	a1, a2, s7
	addi	s8, s8, -1
	sub	a1, a0, a1
	addi	s0, s0, -4
	addi	s6, s6, -12
	bne	s8, s11, .LBB1_196
.LBB1_201:                              # %bb_103.thread.i.i
	addi	a0, sp, 24
	li	a3, 64
	li	a4, 15
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	j	.LBB1_248
.LBB1_202:                              # %bb_46.i.i
	lui	a2, 349525
	addi	a2, a2, 1365
	mulh	a2, a1, a2
	sub	a2, a2, a1
	srli	a1, a2, 31
	srai	a2, a2, 1
	add	a1, a2, a1
	addi	a1, a1, 34
.LBB1_203:                              # %bb_48.i.i
	lui	a2, 8
	addi	a2, a2, -1615
	mul	a3, s2, a2
	lui	a2, 9
	addi	a4, a2, -996
	lw	a2, 24(s11)
	add	a3, a3, a4
	slli	a3, a3, 16
	srli	a3, a3, 28
	add	a1, a1, a3
	beqz	a2, .LBB1_231
# %bb.204:
	li	a0, 0
	j	.LBB1_230
.LBB1_205:                              # %bb_22.i91.i
	addi	s7, s3, -1
	mv	a0, s11
	mv	a1, s9
	li	a2, 0
	mv	a3, s6
	mv	a4, s7
	mv	a5, s4
	call	blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d
	andi	a0, a0, 1
	bnez	a0, .LBB1_208
# %bb.206:                              # %bb_25.i92.i
	addi	s7, s3, 1
	mv	a0, s11
	mv	a1, s9
	li	a2, 0
	mv	a3, s6
	mv	a4, s7
	mv	a5, s4
	call	blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d
	andi	a0, a0, 1
	bnez	a0, .LBB1_208
# %bb.207:                              # %bb_25.i92.i
	mv	s6, s5
	mv	s7, s3
.LBB1_208:                              # %bb_25.i92.i
	mv	s5, s6
	mv	s3, s7
	j	.LBB1_120
.LBB1_209:
	li	a0, 80
.LBB1_210:                              # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit114.i.i.i"
	lui	a3, 648056
	addi	a3, a3, -1615
	mul	a3, s2, a3
	lui	a4, 643787
	addi	a4, a4, 1329
	add	a3, a3, a4
	lui	a4, 149797
	addi	a4, a4, -1755
	srli	a3, a3, 12
	mulhu	a4, a3, a4
	add	a0, a0, a2
	lw	a2, 28(s11)
	add	a3, a3, a4
	slli	a4, a4, 3
	sub	a3, a3, a4
	li	a4, -1
	sw	a4, 20(s11)
	sw	a3, 28(s11)
	sw	a0, 4(s11)
	sw	a2, 8(s11)
	sw	zero, 12(s11)
	sw	a1, 16(s11)
	li	a4, 3
	li	a5, -1
	mv	a0, s11
	mv	a1, s9
	li	a2, 0
	li	a3, 0
	call	blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d
	not	a0, a0
	andi	s3, a0, 1
.LBB1_211:                              # %bb_67.i.i
	li	s5, 0
	addi	a0, s9, -16
	addi	s6, s11, 64
	sltu	a1, s9, a0
	li	s7, 205
	addi	a1, a1, -1
	lui	a2, 174763
	and	s8, a1, a0
	li	s9, 170
	addi	s10, a2, -1365
.LBB1_212:                              # %bb_70.i97.i
                                        # =>This Inner Loop Header: Depth=1
	beq	s8, s5, .LBB1_249
# %bb.213:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit105.i.i"
                                        #   in Loop: Header=BB1_212 Depth=1
	zext.b	a0, s5
	mul	s1, a0, s7
	lw	a1, 0(s6)
	srli	s1, s1, 11
	slli	a0, s1, 1
	slli	a2, s1, 3
	add	a0, a2, a0
	sub	a0, s5, a0
	slli	a0, a0, 1
	beqz	a1, .LBB1_215
# %bb.214:                              # %bb_73.i98.i
                                        #   in Loop: Header=BB1_212 Depth=1
	addi	a1, a1, -1
	mulh	a2, a1, s10
	srli	a3, a2, 31
	add	a2, a2, a3
	slli	a3, a2, 1
	slli	a2, a2, 2
	add	a2, a2, a3
	addi	a0, a0, 4
	sub	a1, a1, a2
	zext.b	s2, a0
	addi	s4, a1, 9
	addi	a0, sp, 24
	li	a3, 91
	mv	a1, s2
	mv	a2, s1
	mv	a4, s4
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	a1, s2, 1
	addi	a0, sp, 24
	li	a3, 93
	mv	a2, s1
	mv	a4, s4
	j	.LBB1_216
.LBB1_215:                              # %bb_74.i109.i
                                        #   in Loop: Header=BB1_212 Depth=1
	addi	a0, a0, 5
	zext.b	a1, a0
	addi	a0, sp, 24
	li	a3, 46
	li	a4, 8
	mv	a2, s1
.LBB1_216:                              # %bb_75.i.i
                                        #   in Loop: Header=BB1_212 Depth=1
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	s5, s5, 1
	addi	s6, s6, 4
	bne	s5, s9, .LBB1_212
# %bb.217:                              # %bb_79.i.i.preheader
	li	s1, 0
	li	s0, 17
.LBB1_218:                              # %bb_79.i.i
                                        # =>This Inner Loop Header: Depth=1
	srli	s2, s1, 1
	addi	s2, s2, 20
	addi	a0, sp, 24
	li	a1, 3
	li	a3, 124
	mv	a2, s1
	mv	a4, s2
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	a0, sp, 24
	li	a1, 24
	li	a3, 124
	mv	a2, s1
	mv	a4, s2
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	s1, s1, 1
	bne	s1, s0, .LBB1_218
# %bb.219:                              # %bb_81.i104.i
	sw	s3, 16(sp)                      # 4-byte Folded Spill
	lw	a0, 8(s11)
	lw	a1, 12(s11)
	call	blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165
	lw	a1, 28(s11)
	li	a2, 5
	mv	s1, a0
	bltu	a2, a1, .LBB1_221
# %bb.220:                              # %switch.lookup55
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(.Lswitch.table.play_step.2)
	slli	a1, a1, 1
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi2)
	add	a0, a0, a1
	lhu	s5, 0(a0)
	j	.LBB1_222
.LBB1_221:
	li	s5, 23
	slli	s5, s5, 9
.LBB1_222:                              # %"blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.exit.i.i"
	li	s6, 0
	li	s7, 0
	lui	s8, 8
	lui	a0, 174763
	li	s9, 16
	addi	s10, a0, -1365
.LBB1_223:                              # %bb_84.i.i
                                        # =>This Inner Loop Header: Depth=1
	srl	s3, s8, s7
	and	a0, s3, s1
	srli	s11, s7, 2
	beqz	a0, .LBB1_225
# %bb.224:                              # %bb_87.i105.i
                                        #   in Loop: Header=BB1_223 Depth=1
	lw	a2, 20(sp)                      # 4-byte Folded Reload
	lw	a0, 8(a2)
	lw	a1, 16(a2)
	lw	s2, 20(a2)
	mulh	a2, a0, s10
	andi	a3, s7, 3
	srli	a4, a2, 31
	add	a1, a1, a3
	add	a2, a2, a4
	slli	a3, a2, 1
	slli	a2, a2, 2
	slli	s0, a1, 1
	add	a2, a2, a3
	addi	a1, s0, 4
	sub	a0, a0, a2
	add	s2, s2, s11
	addi	s4, a0, 9
	addi	a0, sp, 24
	li	a3, 91
	mv	a2, s2
	mv	a4, s4
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	a1, s0, 5
	addi	a0, sp, 24
	li	a3, 93
	mv	a2, s2
	mv	a4, s4
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
.LBB1_225:                              # %bb_89.i107.i
                                        #   in Loop: Header=BB1_223 Depth=1
	and	a0, s3, s5
	beqz	a0, .LBB1_227
# %bb.226:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit147.i.i"
                                        #   in Loop: Header=BB1_223 Depth=1
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	lw	a0, 28(a0)
	mulh	a1, a0, s10
	srli	a2, a1, 31
	add	a1, a1, a2
	slli	a2, a1, 1
	slli	a1, a1, 2
	andi	s0, s6, 6
	add	a2, a1, a2
	addi	a1, s0, 30
	sub	a0, a0, a2
	addi	s2, s11, 3
	addi	s4, a0, 9
	addi	a0, sp, 24
	li	a3, 91
	mv	a2, s2
	mv	a4, s4
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	a1, s0, 31
	addi	a0, sp, 24
	li	a3, 93
	mv	a2, s2
	mv	a4, s4
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
.LBB1_227:                              # %bb_93.i.i
                                        #   in Loop: Header=BB1_223 Depth=1
	addi	s7, s7, 1
	addi	s6, s6, 2
	bne	s7, s9, .LBB1_223
# %bb.228:                              # %bb_94.i108.i
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	lw	a3, 32(a0)
	addi	a0, sp, 24
	li	a1, 36
	li	a2, 9
	li	a4, 15
	call	blood$play_play.number$ca9aa05f159214d3e35f1f7e8e1bb1dd
	lw	s3, 16(sp)                      # 4-byte Folded Reload
	j	.LBB1_248
.LBB1_229:
	li	a1, 0
	mv	a2, a0
.LBB1_230:                              # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit191.sink.split.i.i"
	sw	a0, 24(s11)
	mv	a0, a2
.LBB1_231:                              # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit191.i.i"
	li	s2, 0
	sw	a1, 16(s11)
	lui	a1, 174763
	sw	a0, 232(s11)
	addi	a0, a1, -1365
	mulh	s8, s0, a0
	addi	a0, s9, -16
	li	s7, 14
	sltu	a1, s9, a0
	lui	s9, 748983
	addi	s9, s9, -585
	lui	a2, 74898
	addi	a1, a1, -1
	addi	s10, a2, 1170
	and	s11, a1, a0
	lui	a0, 149797
	srli	a1, s8, 31
	addi	s5, a0, -1755
	add	s8, s8, a1
	lui	s3, 441506
	addi	s3, s3, -1293
	li	s6, 2
	li	s4, 43
.LBB1_232:                              # %bb_58.i.i
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_240 Depth 2
	li	a0, 205
	mul	a0, s2, a0
	slli	a0, a0, 16
	srli	a0, a0, 26
	addi	a4, a0, 20
	addi	a0, sp, 24
	li	a2, 14
	li	a3, 61
	mv	a1, s2
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	add	a0, s2, s0
	mul	a0, a0, s9
	add	a0, a0, s10
	li	s1, 32
	bltu	a0, s5, .LBB1_234
# %bb.233:                              # %bb_58.i.i
                                        #   in Loop: Header=BB1_232 Depth=1
	li	a3, 32
	j	.LBB1_235
.LBB1_234:                              #   in Loop: Header=BB1_232 Depth=1
	li	a3, 46
.LBB1_235:                              # %bb_58.i.i
                                        #   in Loop: Header=BB1_232 Depth=1
	addi	a0, sp, 24
	li	a2, 15
	li	a4, 8
	mv	a1, s2
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	add	a0, s2, s8
	mulh	a1, a0, s3
	srli	a2, a1, 31
	srai	a1, a1, 3
	add	a1, a1, a2
	li	a2, 19
	mul	a1, a1, a2
	sub	a0, a0, a1
	bge	a0, s6, .LBB1_237
# %bb.236:                              #   in Loop: Header=BB1_232 Depth=1
	li	s1, 126
.LBB1_237:                              # %bb_58.i.i
                                        #   in Loop: Header=BB1_232 Depth=1
	slli	a1, a0, 24
	srai	a1, a1, 1
	srli	a1, a1, 30
	add	a1, a0, a1
	andi	a1, a1, 252
	sub	a0, a0, a1
	addi	a0, a0, 2
	slli	a0, a0, 24
	srai	a2, a0, 24
	addi	a0, sp, 24
	li	a4, 8
	mv	a1, s2
	mv	a3, s1
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	beq	s2, s11, .LBB1_249
# %bb.238:                              # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit116.i.i"
                                        #   in Loop: Header=BB1_232 Depth=1
	slli	a0, s2, 2
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	add	a0, a1, a0
	lw	a0, 64(a0)
	blez	a0, .LBB1_241
# %bb.239:                              # %bb_70.i.i.preheader
                                        #   in Loop: Header=BB1_232 Depth=1
	sub	s1, s7, a0
.LBB1_240:                              # %bb_70.i.i
                                        #   Parent Loop BB1_232 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	addi	a0, sp, 24
	li	a3, 35
	li	a4, 10
	mv	a1, s2
	mv	a2, s1
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	s1, s1, 1
	bne	s1, s7, .LBB1_240
.LBB1_241:                              # %bb_72.i.i
                                        #   in Loop: Header=BB1_232 Depth=1
	addi	s2, s2, 1
	bne	s2, s4, .LBB1_232
# %bb.242:                              # %bb_73.i.i
	lw	a4, 16(sp)                      # 4-byte Folded Reload
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	addi	a0, a0, 8
	slli	a1, s8, 1
	srai	a2, a0, 31
	slli	s8, s8, 2
	srli	a2, a2, 28
	add	a1, s8, a1
	add	a0, a0, a2
	sub	a1, s0, a1
	li	a3, 3
	srai	s1, a0, 4
	li	a2, 13
	blt	a1, a3, .LBB1_244
# %bb.243:                              # %bb_73.i.i
	li	a3, 72
	j	.LBB1_245
.LBB1_244:
	li	a3, 65
.LBB1_245:                              # %bb_73.i.i
	lw	s0, 20(sp)                      # 4-byte Folded Reload
	sub	a2, a2, s1
	blez	a4, .LBB1_247
# %bb.246:                              # %bb_73.i.i
	li	a3, 86
.LBB1_247:                              # %bb_73.i.i
	addi	a0, sp, 24
	li	a1, 6
	li	a4, 11
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	li	a2, 12
	sub	a2, a2, s1
	addi	a0, sp, 24
	li	a1, 6
	li	a3, 111
	li	a4, 15
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	lw	a0, 88(s0)
	sgtz	a1, a0
	slt	a0, s1, a0
	and	s3, a1, a0
.LBB1_248:                              # %"blood$play_play.play_step$9554e7661881fe2563e00d440705b0d3.exit"
	mv	a0, s3
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	lw	s2, 96(sp)                      # 4-byte Folded Reload
	lw	s3, 92(sp)                      # 4-byte Folded Reload
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	lw	s5, 84(sp)                      # 4-byte Folded Reload
	lw	s6, 80(sp)                      # 4-byte Folded Reload
	lw	s7, 76(sp)                      # 4-byte Folded Reload
	lw	s8, 72(sp)                      # 4-byte Folded Reload
	lw	s9, 68(sp)                      # 4-byte Folded Reload
	lw	s10, 64(sp)                     # 4-byte Folded Reload
	lw	s11, 60(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 112
	ret
.LBB1_249:                              # %idx_trap_0.i80.i.i
	lui	a0, 68325
	addi	a0, a0, -15
	j	.LBB1_251
.LBB1_250:                              # %idx_trap_1.i162.i.i
	lui	a0, 429492
	addi	a0, a0, -232
.LBB1_251:                              # %idx_trap_0.i80.i.i
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB1_252:                              # %dz_trap_22.i.i
	lui	a0, 387764
	addi	a0, a0, 1977
	li	a1, 361
	call	__blood_trap_division_by_zero_id
.LBB1_253:                              # %dov_trap_22.i.i
	lui	a0, 387764
	addi	a0, a0, 1977
	li	a1, 361
	call	__blood_trap_integer_overflow_id
.LBB1_254:                              # %dswok1_trap
	lui	a0, 80971
	addi	a0, a0, 37
	li	a1, -1
	call	__blood_trap_assertion_failed_id
.Lfunc_end1:
	.size	play_step, .Lfunc_end1-play_step
                                        # -- End function
	.p2align	6                               # -- Begin function blood$play_play.new_tile$4b66a3e5ed9d12b82331896da77522d7
	.type	blood$play_play.new_tile$4b66a3e5ed9d12b82331896da77522d7,@function
blood$play_play.new_tile$4b66a3e5ed9d12b82331896da77522d7: # @"blood$play_play.new_tile$4b66a3e5ed9d12b82331896da77522d7"
# %bb.0:                                # %entry_alloca
	lui	a2, 8
	addi	a3, a1, 2
	addi	a2, a2, -1615
	mul	a2, a3, a2
	lw	a6, 12(a0)
	lw	a3, 8(a0)
	lw	a4, 0(a0)
	addi	a2, a2, -1087
	srli	a7, a2, 12
	li	a5, 16
	snez	a6, a6
.LBB2_1:                                # %bb_3
                                        # =>This Inner Loop Header: Depth=1
	andi	a7, a7, 15
	addi	t0, a7, 16
	sltu	a2, t0, a3
	or	a2, a2, a6
	beqz	a2, .LBB2_7
# %bb.2:                                # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit"
                                        #   in Loop: Header=BB2_1 Depth=1
	slli	a2, t0, 2
	add	t1, a4, a2
	lw	t1, 0(t1)
	beqz	t1, .LBB2_5
# %bb.3:                                # %bb_12
                                        #   in Loop: Header=BB2_1 Depth=1
	addi	a5, a5, -1
	addi	a7, a7, 7
	bnez	a5, .LBB2_1
# %bb.4:                                # %common.ret
	ret
.LBB2_5:                                # %bb_6
	lw	a3, 8(a0)
	lw	a4, 12(a0)
	sltu	a3, t0, a3
	snez	a4, a4
	or	a3, a3, a4
	beqz	a3, .LBB2_9
# %bb.6:                                # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit"
	lui	a3, 648056
	addi	a3, a3, -1615
	mul	a1, a1, a3
	lui	a3, 402021
	addi	a3, a3, 554
	lui	a4, 838861
	add	a1, a1, a3
	addi	a3, a4, -819
	srli	a1, a1, 12
	mul	a1, a1, a3
	lw	a0, 0(a0)
	slli	a3, a1, 31
	srli	a1, a1, 1
	lui	a4, 104858
	or	a1, a1, a3
	addi	a3, a4, -1638
	sltu	a1, a1, a3
	addi	a1, a1, 1
	add	a0, a0, a2
	sw	a1, 0(a0)
	ret
.LBB2_7:                                # %idx_trap_0.i
	lui	a0, 68325
	addi	a0, a0, -15
.LBB2_8:                                # %idx_trap_0.i
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB2_9:                                # %idx_trap_1.i
	lui	a0, 429492
	addi	a0, a0, -232
	j	.LBB2_8
.Lfunc_end2:
	.size	blood$play_play.new_tile$4b66a3e5ed9d12b82331896da77522d7, .Lfunc_end2-blood$play_play.new_tile$4b66a3e5ed9d12b82331896da77522d7
                                        # -- End function
	.p2align	6                               # -- Begin function blood$play_play.number$ca9aa05f159214d3e35f1f7e8e1bb1dd
	.type	blood$play_play.number$ca9aa05f159214d3e35f1f7e8e1bb1dd,@function
blood$play_play.number$ca9aa05f159214d3e35f1f7e8e1bb1dd: # @"blood$play_play.number$ca9aa05f159214d3e35f1f7e8e1bb1dd"
# %bb.0:                                # %entry_alloca
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a4
	mv	s3, a3
	mv	s1, a2
	mv	s4, a1
	mv	s2, a0
	lui	a0, 419430
	addi	a0, a0, 1639
	mulh	a0, a3, a0
	srli	a1, a0, 31
	srai	a0, a0, 2
	add	a0, a0, a1
	slli	a1, a0, 1
	slli	a0, a0, 3
	add	a0, a0, a1
	sub	a0, a3, a0
	addi	a3, a0, 48
	mv	a0, s2
	mv	a1, s4
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	li	a0, 10
	blt	s3, a0, .LBB3_3
# %bb.1:                                # %bb_3.preheader
	addi	s4, s4, -1
	lui	a0, 838861
	lui	a1, 104858
	addi	s5, a0, -819
	addi	s6, a1, -1638
	li	s7, 99
.LBB3_2:                                # %bb_3
                                        # =>This Inner Loop Header: Depth=1
	mv	s8, s3
	mulhu	a0, s3, s5
	srli	s3, a0, 3
	mulhu	a0, s3, s6
	slli	a1, a0, 1
	slli	a0, a0, 3
	add	a0, a0, a1
	sub	a0, s3, a0
	addi	a3, a0, 48
	mv	a0, s2
	mv	a1, s4
	mv	a2, s1
	mv	a4, s0
	call	blood$play_play.dot$b9c4a7086f6ea49c6a808f2d5ddc7fd1
	addi	s4, s4, -1
	bltu	s7, s8, .LBB3_2
.LBB3_3:                                # %bb_5
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end3:
	.size	blood$play_play.number$ca9aa05f159214d3e35f1f7e8e1bb1dd, .Lfunc_end3-blood$play_play.number$ca9aa05f159214d3e35f1f7e8e1bb1dd
                                        # -- End function
	.p2align	6                               # -- Begin function blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d
	.type	blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d,@function
blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d: # @"blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d"
# %bb.0:                                # %entry_alloca
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	mv	s2, a1
	sltiu	a1, a1, 3
	seqz	a2, a2
	and	a1, a2, a1
	bnez	a1, .LBB4_12
# %bb.1:                                # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit17"
	mv	s0, a5
	mv	s1, a4
	mv	s3, a0
	lw	a0, 8(a0)
	mv	a1, a3
	call	blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165
	li	a2, 0
	li	a3, 16
	li	a4, 9
	li	a5, 17
.LBB4_2:                                # %bb_3
                                        # =>This Inner Loop Header: Depth=1
	sll	a1, a0, a2
	slli	a1, a1, 16
	bgez	a1, .LBB4_8
# %bb.3:                                # %bb_6
                                        #   in Loop: Header=BB4_2 Depth=1
	andi	a6, a2, 3
	add	a6, a6, s1
	li	a1, 0
	bltu	a4, a6, .LBB4_11
# %bb.4:                                # %bb_6
                                        #   in Loop: Header=BB4_2 Depth=1
	srli	a7, a2, 2
	add	a7, a7, s0
	bge	a7, a5, .LBB4_11
# %bb.5:                                # %bb_19
                                        #   in Loop: Header=BB4_2 Depth=1
	bltz	a7, .LBB4_8
# %bb.6:                                # %bb_21
                                        #   in Loop: Header=BB4_2 Depth=1
	slli	a1, a7, 1
	slli	a7, a7, 3
	add	a1, a7, a1
	add	a1, a1, a6
	addi	a1, a1, 16
	bgeu	a1, s2, .LBB4_12
# %bb.7:                                # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit"
                                        #   in Loop: Header=BB4_2 Depth=1
	slli	a1, a1, 2
	add	a1, s3, a1
	lw	a1, 0(a1)
	bnez	a1, .LBB4_10
.LBB4_8:                                # %bb_26
                                        #   in Loop: Header=BB4_2 Depth=1
	addi	a2, a2, 1
	bne	a2, a3, .LBB4_2
# %bb.9:
	li	a1, 1
	j	.LBB4_11
.LBB4_10:
	li	a1, 0
.LBB4_11:                               # %common.ret
	mv	a0, a1
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB4_12:                               # %idx_trap_0.i14
	lui	a0, 68325
	addi	a0, a0, -15
	li	a1, 0
	call	__blood_trap_bounds_check_id
.Lfunc_end4:
	.size	blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d, .Lfunc_end4-blood$play_play.fits$2b65c4103d5934414ef07045cc0c988d
                                        # -- End function
	.p2align	6                               # -- Begin function blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165
	.type	blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165,@function
blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165: # @"blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165"
# %bb.0:                                # %entry_alloca
	li	a2, 5
	bltu	a2, a0, .LBB5_12
# %bb.1:                                # %entry_alloca
.Lpcrel_hi3:
	auipc	a2, %pcrel_hi(.LJTI5_0)
	slli	a0, a0, 2
	addi	a2, a2, %pcrel_lo(.Lpcrel_hi3)
	add	a0, a2, a0
	lw	a2, 0(a0)
	lui	a0, 6
	addi	a0, a0, 1536
	jr	a2
.LBB5_2:                                # %bb_2
	li	a0, 2
	bltu	a0, a1, .LBB5_20
# %bb.3:
.Lpcrel_hi4:
	auipc	a0, %pcrel_hi(.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi4)
	j	.LBB5_14
.LBB5_4:                                # %bb_54
	li	a0, 3
	bgeu	a1, a0, .LBB5_16
# %bb.5:
.Lpcrel_hi7:
	auipc	a0, %pcrel_hi(.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.5)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi7)
	j	.LBB5_14
.LBB5_6:                                # %bb_22
	li	a0, 3
	bgeu	a1, a0, .LBB5_17
# %bb.7:
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.3)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi5)
	j	.LBB5_14
.LBB5_8:                                # %bb_38
	li	a0, 3
	bgeu	a1, a0, .LBB5_18
# %bb.9:
.Lpcrel_hi6:
	auipc	a0, %pcrel_hi(.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.4)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi6)
	j	.LBB5_14
.LBB5_10:                               # %bb_70
	li	a0, 3
	bgeu	a1, a0, .LBB5_21
# %bb.11:
.Lpcrel_hi8:
	auipc	a0, %pcrel_hi(.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.6)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi8)
	j	.LBB5_14
.LBB5_12:                               # %bb_84
	li	a0, 3
	bgeu	a1, a0, .LBB5_22
# %bb.13:
.Lpcrel_hi9:
	auipc	a0, %pcrel_hi(.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.7)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi9)
.LBB5_14:                               # %common.ret.sink.split
	slli	a1, a1, 1
	add	a0, a0, a1
	lhu	a0, 0(a0)
.LBB5_15:                               # %common.ret
	ret
.LBB5_16:
	lui	a0, 5
	addi	a0, a0, -896
	ret
.LBB5_17:
	lui	a0, 5
	j	.LBB5_19
.LBB5_18:
	lui	a0, 9
.LBB5_19:
	addi	a0, a0, -960
	ret
.LBB5_20:
	lui	a0, 4
	addi	a0, a0, 1092
	ret
.LBB5_21:
	lui	a0, 4
	addi	a0, a0, 1216
	ret
.LBB5_22:
	lui	a0, 12
	addi	a0, a0, 1088
	ret
.Lfunc_end5:
	.size	blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165, .Lfunc_end5-blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.LJTI5_0:
	.word	.LBB5_2
	.word	.LBB5_15
	.word	.LBB5_6
	.word	.LBB5_8
	.word	.LBB5_4
	.word	.LBB5_10
                                        # -- End function
	.text
	.p2align	6                               # -- Begin function blood$play_play.snake_food$b1a62246709b641b7e7724fb01b17790
	.type	blood$play_play.snake_food$b1a62246709b641b7e7724fb01b17790,@function
blood$play_play.snake_food$b1a62246709b641b7e7724fb01b17790: # @"blood$play_play.snake_food$b1a62246709b641b7e7724fb01b17790"
# %bb.0:                                # %entry_alloca
	li	a2, 0
	lui	a3, 648056
	addi	a3, a3, -1615
	mul	a1, a1, a3
	lui	a3, 241766
	addi	a3, a3, 775
	lui	a4, 1434
	add	a1, a1, a3
	addi	a3, a4, 1805
	srli	a1, a1, 12
	mulhu	a4, a1, a3
	li	a3, 731
	mul	a7, a4, a3
	lw	a4, 8(a0)
	lw	a5, 12(a0)
	lw	a6, 0(a0)
	sltiu	t0, a4, 4
	sub	a1, a1, a7
	seqz	a7, a5
	and	a7, a7, t0
	addi	t0, a6, 64
.LBB6_1:                                # %bb_5.preheader
                                        # =>This Loop Header: Depth=1
                                        #     Child Loop BB6_4 Depth 2
	bnez	a7, .LBB6_13
# %bb.2:                                # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit12.lr.ph"
                                        #   in Loop: Header=BB6_1 Depth=1
	lw	t2, 12(a6)
	blez	t2, .LBB6_11
# %bb.3:                                # %bb_7.preheader
                                        #   in Loop: Header=BB6_1 Depth=1
	sgtz	t1, t2
	neg	t3, t1
	li	t1, 1
	and	t2, t3, t2
	li	t3, 16
	mv	t4, t0
.LBB6_4:                                # %bb_7
                                        #   Parent Loop BB6_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srai	t5, t3, 31
	beq	a5, t5, .LBB6_6
# %bb.5:                                # %bb_7
                                        #   in Loop: Header=BB6_4 Depth=2
	sltu	t5, t5, a5
	j	.LBB6_7
.LBB6_6:                                #   in Loop: Header=BB6_4 Depth=2
	sltu	t5, t3, a4
.LBB6_7:                                # %bb_7
                                        #   in Loop: Header=BB6_4 Depth=2
	beqz	t5, .LBB6_13
# %bb.8:                                # %"blood$play_play.get$617fe5f1b5310bae19b0186dce4d8379.exit"
                                        #   in Loop: Header=BB6_4 Depth=2
	lw	t5, 0(t4)
	xor	t5, t5, a1
	snez	t5, t5
	addi	t2, t2, -1
	and	t1, t5, t1
	addi	t4, t4, 4
	addi	t3, t3, 1
	bnez	t2, .LBB6_4
# %bb.9:                                # %bb_13
                                        #   in Loop: Header=BB6_1 Depth=1
	bnez	t1, .LBB6_11
# %bb.10:                               # %bb_17
                                        #   in Loop: Header=BB6_1 Depth=1
	addi	a1, a1, 1
	addi	t1, a1, -731
	seqz	t1, t1
	addi	t1, t1, -1
	addi	a2, a2, 1
	and	a1, t1, a1
	bne	a2, a3, .LBB6_1
.LBB6_11:                               # %bb_18
	lw	a2, 8(a0)
	lw	a3, 12(a0)
	seqz	a3, a3
	sltiu	a2, a2, 5
	and	a2, a3, a2
	bnez	a2, .LBB6_15
# %bb.12:                               # %"blood$play_play.set$3878eea0cda36df7ef3e3d4282b0aace.exit"
	lw	a0, 0(a0)
	sw	a1, 16(a0)
	ret
.LBB6_13:                               # %idx_trap_0.i9
	lui	a0, 68325
	addi	a0, a0, -15
.LBB6_14:                               # %idx_trap_0.i9
	li	a1, 0
	call	__blood_trap_bounds_check_id
.LBB6_15:                               # %idx_trap_1.i
	lui	a0, 429492
	addi	a0, a0, -232
	j	.LBB6_14
.Lfunc_end6:
	.size	blood$play_play.snake_food$b1a62246709b641b7e7724fb01b17790, .Lfunc_end6-blood$play_play.snake_food$b1a62246709b641b7e7724fb01b17790
                                        # -- End function
	.type	.Lswitch.table.play_step,@object # @switch.table.play_step
	.section	.rodata.cst4,"aM",@progbits,4
	.p2align	2, 0x0
.Lswitch.table.play_step:
	.ascii	"\004\003\001\002"
	.size	.Lswitch.table.play_step, 4

	.type	.Lswitch.table.play_step.1,@object # @switch.table.play_step.1
	.p2align	2, 0x0
.Lswitch.table.play_step.1:
	.ascii	"\001\n\0362"
	.size	.Lswitch.table.play_step.1, 4

	.type	.Lswitch.table.play_step.2,@object # @switch.table.play_step.2
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lswitch.table.play_step.2:
	.half	3840                            # 0xf00
	.half	26112                           # 0x6600
	.half	19968                           # 0x4e00
	.half	27648                           # 0x6c00
	.half	50688                           # 0xc600
	.half	36352                           # 0x8e00
	.size	.Lswitch.table.play_step.2, 12

	.type	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165,@object # @"switch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165"
	.p2align	2, 0x0
.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165:
	.half	3840                            # 0xf00
	.half	8738                            # 0x2222
	.half	240                             # 0xf0
	.size	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165, 6

	.type	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.3,@object # @"switch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.3"
	.p2align	2, 0x0
.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.3:
	.half	19968                           # 0x4e00
	.half	17984                           # 0x4640
	.half	3648                            # 0xe40
	.size	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.3, 6

	.type	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.4,@object # @"switch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.4"
	.p2align	2, 0x0
.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.4:
	.half	27648                           # 0x6c00
	.half	17952                           # 0x4620
	.half	1728                            # 0x6c0
	.size	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.4, 6

	.type	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.5,@object # @"switch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.5"
	.p2align	2, 0x0
.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.5:
	.half	50688                           # 0xc600
	.half	9792                            # 0x2640
	.half	3168                            # 0xc60
	.size	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.5, 6

	.type	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.6,@object # @"switch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.6"
	.p2align	2, 0x0
.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.6:
	.half	36352                           # 0x8e00
	.half	25664                           # 0x6440
	.half	3616                            # 0xe20
	.size	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.6, 6

	.type	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.7,@object # @"switch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.7"
	.p2align	2, 0x0
.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.7:
	.half	11776                           # 0x2e00
	.half	17504                           # 0x4460
	.half	3712                            # 0xe80
	.size	.Lswitch.table.blood$play_play.shape$ed8f8f48e4ce81b09f190c72f6376165.7, 6

	.hidden	__blood_trap_bounds_check_id
	.hidden	__blood_trap_division_by_zero_id
	.hidden	__blood_trap_assertion_failed_id
	.hidden	__blood_trap_integer_overflow_id
	.section	".note.GNU-stack","",@progbits
