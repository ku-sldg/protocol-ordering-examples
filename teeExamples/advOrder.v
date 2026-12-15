Require Import Coq.Lists.List.

Require Import AttestationProtocolOrdering.attackgraph.
Require Import AttestationProtocolOrdering.adversary_ordering.
Require Import AttestationProtocolOrdering.make_adversary_ordering.

Require Import ProtocolOrderingExamples.components.

Definition advOrder_counterpart : list (tauTaggedLabel components * tauTaggedLabel components) := 
    (blankTag _ (cor _ nwk), blankTag _ (cor _ swk)) ::
    (blankTag _ (cor _ rtlib), blankTag _ (cor _ appm)) ::
    (tauTag _ (cor _ nwk), tauTag _ (cor _ swk)) ::
    (tauTag _ (cor _ rtlib), tauTag _ (cor _ appm)) ::
    nil.

Lemma trianglelefteq_counterpart_antisymmetric : forall t1 t2,
    makeTrianglelefteq advOrder_counterpart t1 t2 -> 
    makeTrianglelefteq advOrder_counterpart t2 t1 -> 
    t1 = t2.
Proof.
    rewrite <- (makeTrianglelefteq_antisymmetric_same eqDec_components advOrder_counterpart);
    vm_compute; auto.
Qed.


Definition advOrder_kernel : list (tauTaggedLabel components * tauTaggedLabel components) := 
    (blankTag _ (cor _ nwk), blankTag _ (cor _ swk)) ::
    (blankTag _ (cor _ rtlib), blankTag _ (cor _ appm)) ::
    (blankTag _ (cor _ nwk), blankTag _ (cor _ appm)) ::
    (tauTag _ (cor _ nwk), tauTag _ (cor _ swk)) ::
    (tauTag _ (cor _ rtlib), tauTag _ (cor _ appm)) ::
    (tauTag _ (cor _ nwk), tauTag _ (cor _ appm)) ::
    nil.

Lemma trianglelefteq_kernel_antisymmetric : forall t1 t2,
    makeTrianglelefteq advOrder_kernel t1 t2 -> 
    makeTrianglelefteq advOrder_kernel t2 t1 -> 
    t1 = t2.
Proof.
    rewrite <- (makeTrianglelefteq_antisymmetric_same eqDec_components advOrder_kernel);
    vm_compute; auto.
Qed.


Definition advOrder_world : list (tauTaggedLabel components * tauTaggedLabel components) := 
    (blankTag _ (cor _ nwk), blankTag _ (cor _ swk)) ::
    (blankTag _ (cor _ rtlib), blankTag _ (cor _ appm)) ::
    (blankTag _ (cor _ nwk), blankTag _ (cor _ appm)) ::
    (blankTag _ (cor _ rtlib), blankTag _ (cor _ swk)) ::
    (tauTag _ (cor _ nwk), tauTag _ (cor _ swk)) ::
    (tauTag _ (cor _ rtlib), tauTag _ (cor _ appm)) ::
    (tauTag _ (cor _ nwk), tauTag _ (cor _ appm)) ::
    (tauTag _ (cor _ rtlib), tauTag _ (cor _ swk)) ::
    nil.

Lemma trianglelefteq_world_antisymmetric : forall t1 t2,
    makeTrianglelefteq advOrder_world t1 t2 -> 
    makeTrianglelefteq advOrder_world t2 t1 -> 
    t1 = t2.
Proof.
    rewrite <- (makeTrianglelefteq_antisymmetric_same eqDec_components advOrder_world);
    vm_compute; auto.
Qed.
