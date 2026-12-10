-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.StatisticalMechanics.MarkovMpembaTripletRefutation

open D5.S3.StatisticalMechanics

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, MpembaTriplet.generator,
    MpembaTriplet.DetailedBalance, MpembaTriplet.TripletCondition,
    MpembaTriplet.IsSlowMode, MpembaTriplet.MpembaEffect, MpembaTriplet.gibbs,
    MarkovMpembaTripletRefutation.claim, MarkovMpembaTripletRefutation.generator,
    MarkovMpembaTripletRefutation.DetailedBalance,
    MarkovMpembaTripletRefutation.TripletCondition,
    MarkovMpembaTripletRefutation.IsSlowMode, MarkovMpembaTripletRefutation.MpembaEffect,
    GlauberRelaxationOrderRefutation.gibbs, div_eq_mul_inv, neg_mul, mul_comm] using
    MarkovMpembaTripletRefutation.result
