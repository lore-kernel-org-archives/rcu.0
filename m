Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695562;
	b=hDOj95ZHp5I8RK5zICOLVlSEDN4Gh0AfYTq6hrpf0FkANtOe2Mzekjv0IIVoBLm8nWj6
	 rPUhdjDuYNCGOq5OfGBMFEVg6T+dIB81GDr47Pkhzi7d13ZPP/DZtwgA8gsY70A7KLfo6
	 qCI2xwCRJ5wC6V8WaalvFEyov9qlUiEbXhXezVv7P8XTyNrCrK4pVlVbjxCuLqTWx6VIN
	 iXs6r1d8gH5E2LCW8x37F1P8on7v3ZoMFSffNXZyF94IBz97ZL0BpapoJ4WRYN2kqT73G
	 T2SeetVCUMi16yWVqfpIW2aiXKjUj7NDRZ97XOsqUHPDKmb1SCGJtsmpsObR988wsnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695562;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AoKv0TCqJ+dumgY6idvbXfOwRC+EUWagml66V69+3IQ=;
	b=ePh3Vwcq4CRfNBKbw9OCsoDMyQJ6mlOaB09Q7mQAkZfakewZzkVOZCo6Vup2MtDTSjgQ
	 E9lItQwXPUfbbBJ1DsHwkseNPxhjfDbgoCZTOUJNIC130BmVlHjJR9eG1tjQrMBpnNHVn
	 AIrFGWYu8UZRUuCAKOdOQ6FZy4ee6slWwGjMzKrqKuSf0arhLp6JbJneLJouvR7tFLuXF
	 NfK13kSSrlS3okeGroBQSpQFU9rYr8glWJNmMH8iY81OGnjjNT++lLuN5EV60MontF+A7
	 giQQmpFr+PzZnT25uFZ/pIehQ+D+soCBWXff7JLp0IEWUQv0VL6+M2ugvBvOTnm/xuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="HzTzu/je";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6A2606A6AB;
	Sat, 19 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F6A2606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=HzTzu/je
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695555;
	bh=AoKv0TCqJ+dumgY6idvbXfOwRC+EUWagml66V69+3IQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HzTzu/jeJtO32q75sQTOWBmPwkMHVQ/vT4S6R3jvPHDx4zo1wsNOA7NdKCOo8N8Gc
	 sOHSKKAXBVv69FtkR1LI2Ty9bo/xEGTIP7G3168CqMJCl1HD2+qVfZ11vu4d3VzRVc
	 5OSfqoYDh+DJXtPDf4nMnjqerRoBoyjubK/AzARkaXEQsTQcJHNJtnAQ9dug+QBdG/
	 AqQld22hkdC8ySVtDUIoKrqmMCDlAV/k8pe2kO3nFIcBTf0Uu6nJ3pYwcTJ2JZ4kr9
	 Qiudzf1+CQETegDH4EygXb0UKT0/PDnCnrl3P8l7cLt688oAT1Elp2UPmzjM3oAJKd
	 5CO6kc7RbHMrQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DM3vsGzj9W;
	Sat, 19 Dec 2026 10:52:35 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Puranjay Mohan <puranjay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Matthew Wilcox <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Andrew Ballance <andrewjballance@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ingo Molnar <mingo@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Andrea Parri <parri.andrea@gmail.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>,
	linux-arch@vger.kernel.org,
	lkmm@lists.linux.dev
Subject: [RFC PATCH v2 10/15] rcu_txn: Test a list writer against concurrent readers
Date: Sat, 19 Dec 2026 10:52:23 -0500
Message-ID: <20261219155230.1085431-11-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com>
References: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The list tests so far run in one thread.  list_proxy_phases and
list_del_phases check what a reader sees at each step of a delete, but
no test runs a writer against concurrent readers.  Add a stress test
that does.  It does not show which step of a commit a reader met.

One writer inserts, deletes and replaces nodes of a key-sorted
rcu_txn_list, with the _rcu forms.  Up to four kthreads walk the list
forward and backward.  There is one fewer reader than there are CPUs
online, and at least one.  This leaves a CPU for the writer.

Each walk must see sorted keys.  This check cannot catch a torn
operation: one that lets a reader see one of its two links changed and
not the other.  Such a list is still sorted in each direction taken
alone.

So the readers also compare the two directions.  After each step, a
reader follows the opposite link of the node it stepped to.  It compares
the key it finds there with the key of the node it stepped from.  Which
comparison is valid depends on what the writer does, so the writer works
in phases:

 - Insert-only and delete-only phases alternate.  In each kind of
   phase, the forward step and the reverse step have their own
   comparison.  These four comparisons catch an insert or a delete
   that publishes one link before the other, in either order.  These
   phases run on 100 keys, then on 8.  On 8 keys, a walk crosses the
   links that the writer changes at almost every step.
 - A last phase runs inserts, deletes and replaces at random.  It is the
   only phase with replaces, and with operations of different kinds
   interleaved.  None of the comparisons holds there, so the readers
   only check that the keys are sorted.

A handshake makes sure that the walks of a phase are over before the
next phase starts.  The comment above CONC_KEY_MAX has the argument for
each comparison, with an example of the tear that it catches.

Each comparison was tried against a writer that tears the operation on
purpose, with two stores in either order.  The comparison meant for each
case caught it.

The readers count the loads that went through a proxy.  The test
requires this count to be above zero when more than one CPU is online.
The _rcu forms use local transactions, and a local transaction keeps
preemption disabled until its commit returns.  So with one CPU, no
reader can meet a commit in flight.

The test also prints the number of steals on all CPUs.  A steal reuses
descriptors before their grace period ends, so the readers may run
against descriptors that were reused early.  The test does not require a
steal.  In three runs on 4 CPUs, the writer stole 10374 times in each.
The count does not vary: the writer commits without a pause, so it
steals once per 64 commits after the first 64.

The test is marked slow.  It runs for about a second on 4 CPUs.

The KUnit suite has 99 cases at this commit.  It passes on x86_64 under
QEMU/KVM with 4 CPUs.  The kernel has PROVE_LOCKING,
PROVE_RAW_LOCK_NESTING, DEBUG_ATOMIC_SLEEP and DEBUG_RCU_TXN.  It passes
with and without PREEMPT_RT.  With PREEMPT_RT, local_nest is skipped, as
softirq hrtimers run in a thread there.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 lib/tests/rcu_txn_kunit.c | 527 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 527 insertions(+)

diff --git a/lib/tests/rcu_txn_kunit.c b/lib/tests/rcu_txn_kunit.c
index d2fc006ac5b0..3c61c6acb5af 100644
--- a/lib/tests/rcu_txn_kunit.c
+++ b/lib/tests/rcu_txn_kunit.c
@@ -17,6 +17,7 @@
 #include <linux/irqflags.h>
 #include <linux/kthread.h>
 #include <linux/list_bl.h>
+#include <linux/minmax.h>
 #include <linux/module.h>
 #include <linux/panic.h>
 #include <linux/rcu_txn.h>
@@ -27,6 +28,7 @@
 #include <linux/sched/clock.h>
 #include <linux/sched/task.h>
 #include <linux/smp.h>
+#include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/workqueue.h>
 
@@ -2602,6 +2604,530 @@ static void rcu_txn_test_list_oom(struct kunit *test)
 	list_expect(test, &head, keys, ARRAY_SIZE(keys));
 }
 
+/*
+ * A stress test: a reader must never see an insert or a delete half
+ * published.  One writer changes a key-sorted list while several readers walk
+ * it forward and backward.  An insert or a delete re-points two edges, one
+ * forward and one backward.  It is torn if a reader can see one edge changed
+ * and not the other.
+ *
+ * The writer runs phases of three kinds: insert-only, delete-only and mixed.
+ * What a reader checks depends on the kind of the phase.  The insert-only and
+ * delete-only phases run on 100 keys, then on 8.  On 8 keys, a walk crosses
+ * the links that the writer changes at almost every step.  So a reader meets
+ * more operations in flight.  There is one fewer reader than there are CPUs
+ * online, at least one and at most CONC_READERS.  This leaves a CPU for the
+ * writer.
+ *
+ * The readers check two invariants.
+ *
+ * (1) Monotonicity, per direction.  The writer keeps the list sorted by key at
+ * all times.  So a forward walk must see strictly increasing keys, and a
+ * reverse walk strictly decreasing ones.  This also catches out-of-range keys
+ * and runaway walks.
+ *
+ * Invariant (1) cannot catch a torn insert or delete.  Take an insert of Y
+ * between P and X that has published only its forward edge.  A forward walk
+ * sees P -> Y -> X, still strictly increasing.  A reverse walk sees X -> P,
+ * still strictly decreasing.  Every torn state is sorted in each direction
+ * separately.
+ *
+ * (2) Cross-direction agreement.  This is where a torn publish shows.  After
+ * each step, the reader also loads the opposite link of the node it stepped
+ * to.  It compares the key of the node it finds with the key of the node it
+ * stepped from.  The second load is ordered after the first: it loads a slot
+ * of the node that the first one returned.  The head counts as the smallest
+ * key in a forward step, and as the largest key in a reverse step.
+ *
+ * Insert-only phase.  After a forward step from P to Q, the key of the prev
+ * of Q is at least the key of P.  After a reverse step from X to P, the key
+ * of the next of P is at most the key of X.  No node is deleted, so a reader
+ * stands on nodes of the list only.  The prev of Q is P, or a node inserted
+ * between P and Q.  The next of P is X, or a node inserted between P and X.
+ *
+ * These two checks catch a torn insert of Y between P and X:
+ *
+ *   - If the forward edge shows first, a reader steps forward from Y to X.
+ *     The prev of X is still P, whose key is smaller than the key of Y.
+ *     This is the order of list_add_rcu() on a plain list.
+ *   - If the backward edge shows first, a reader steps back from Y to P.  The
+ *     next of P is still X, whose key is larger than the key of Y.
+ *
+ * Delete-only phase.  The two comparisons are the other way round.  After a
+ * forward step from P to Q, the key of the prev of Q is at most the key of P.
+ * This holds for a deleted P or Q as well.  After a reverse step from X to P,
+ * the key of the next of P is at least the key of X.
+ *
+ * The reason: the next of a node only moves to a larger key, and its prev to
+ * a smaller key.  A deleted node keeps its two links, and a reader may stand
+ * on it.  The delete gives its next the unlinked mark, but both links keep
+ * their targets, and these no longer change.  A delete of E between A and B
+ * makes B the next of A, and A the prev of B, in one commit.  No link changes
+ * in another way.  So for each step:
+ *
+ *   - Forward from P to Q.  A delete made Q the next of P, or Q was the next
+ *     of P when the phase began.  P was then the prev of Q: the delete set
+ *     both links.  Since then, the prev of Q only moved to smaller keys.
+ *   - Reverse from X to P.  A delete made P the prev of X, or P was the prev
+ *     of X when the phase began.  X was then the next of P.  Since then, the
+ *     next of P only moved to larger keys.
+ *
+ * These two checks catch a torn delete of Y between P and X:
+ *
+ *   - If the forward edge shows first, a reader steps forward from P to X.
+ *     The prev of X is still Y, whose key is larger than the key of P.
+ *   - If the backward edge shows first, a reader steps back from X to P.  The
+ *     next of P is still Y, whose key is smaller than the key of X.
+ *
+ * Mixed phase.  Inserts, deletes and replaces run at random.  It is the only
+ * phase with replaces, and with operations of different kinds interleaved.
+ * None of the four checks holds, so the readers check invariant (1) only.  A
+ * torn replace is not caught.  Nor is a torn insert or a torn delete of this
+ * phase.
+ *
+ * What a run shows.  The four checks were tried against a writer that tears
+ * on purpose.  It publishes the two links of an insert or a delete with two
+ * stores.  Either store can come first, which makes four cases.  The check
+ * meant for each case failed in every run, with one microsecond between the
+ * two stores and with the two stores back to back.
+ *
+ * A walk never applies the checks of one phase to the operations of the
+ * next.  Before the first operation of a phase, the writer publishes its
+ * kind.  Then it waits until every reader has acknowledged the phase.  It
+ * spins for this, or sleeps on one CPU.  A reader acknowledges at the top of
+ * an iteration, so its walks of the previous phase are over.
+ *
+ * The readers also count the loads that found a proxy.  With more than one
+ * CPU, the test requires that some did.  It does not show which step of a
+ * commit a reader met.  list_proxy_phases and list_del_phases check what a
+ * reader sees at each step of a delete.
+ */
+
+#define CONC_KEY_MAX		100		/* keys are 1..CONC_KEY_MAX */
+#define CONC_READERS		4
+#define CONC_STEP_LIMIT		(CONC_KEY_MAX + 8)	/* runaway-walk guard */
+#define CONC_ROUNDS		20
+#define CONC_SHORT_KEYS		8
+#define CONC_SHORT_ROUNDS	40000
+#define CONC_MIXED_OPS		20000
+
+/* The kind of a phase: the low bits of struct conc::phase. */
+enum conc_kind {
+	CONC_MIXED,		/* invariant (1) only */
+	CONC_INSERT,		/* inserts only */
+	CONC_DELETE,		/* deletes only */
+	CONC_NR_KINDS
+};
+
+#define CONC_KIND_BITS		2
+#define CONC_KIND_MASK		((1UL << CONC_KIND_BITS) - 1)
+
+enum { CONC_FORWARD, CONC_REVERSE };
+
+struct cn {
+	struct rcu_txn_list_node node;
+	struct rcu_head rcu;
+	int key;
+};
+
+struct conc {
+	struct rcu_txn_list_head head;
+	unsigned long phase;	/* count << CONC_KIND_BITS | kind */
+	struct cn *live[CONC_KEY_MAX + 1];	/* the writer's: node per key */
+};
+
+struct conc_reader {
+	struct conc *conc;
+	struct task_struct *task;
+	long walks;
+	long proxies;		/* loads that found a proxy */
+	long violations;	/* invariant (1) */
+	/* Invariant (2), per kind of phase and per direction of the step. */
+	long cross_checks[CONC_NR_KINDS][2];
+	long cross_violations[CONC_NR_KINDS][2];
+	/* The last phase seen.  No walk of an older phase is in flight. */
+	unsigned long ack;
+};
+
+/* Return the key of @node.  The head counts as @head_key. */
+static int conc_key(struct rcu_txn_list_head *head,
+		    struct rcu_txn_list_node *node, int head_key)
+{
+	if (node == &head->node)
+		return head_key;
+	return container_of(node, struct cn, node)->key;
+}
+
+/*
+ * Invariant (2), after a step from a node of key @from.  @other is the key
+ * reached through the opposite link of the node stepped to.  In an
+ * insert-only phase, a forward step requires @other >= @from, and a reverse
+ * step @other <= @from.  In a delete-only phase, it is the other way round.
+ */
+static void conc_cross_check(struct conc_reader *r, enum conc_kind kind,
+			     int dir, int from, int other)
+{
+	bool not_below = (kind == CONC_INSERT) == (dir == CONC_FORWARD);
+
+	if (kind == CONC_MIXED)
+		return;
+	r->cross_checks[kind][dir]++;
+	if (not_below ? other < from : other > from)
+		r->cross_violations[kind][dir]++;
+}
+
+/*
+ * Step forward or backward from @node, as rcu_txn_list_next_rcu() and
+ * rcu_txn_list_prev_rcu() do.  Count the loads that find a proxy.
+ */
+static struct rcu_txn_list_node *conc_next(struct conc_reader *r,
+					   struct rcu_txn_list_node *node)
+{
+	void *v = rcu_dereference(node->next);
+
+	if (rcu_txn_is_proxy(v, RCU_TXN_LIST_TAG))
+		r->proxies++;
+	return __rcu_txn_list_next_resolve(&node->next, v);
+}
+
+static struct rcu_txn_list_node *conc_prev(struct conc_reader *r,
+					   struct rcu_txn_list_node *node)
+{
+	void *v = rcu_dereference(node->prev);
+
+	if (rcu_txn_is_proxy(v, RCU_TXN_LIST_TAG))
+		r->proxies++;
+	return rcu_txn_resolve(rcu_txn_slot(&node->prev), v, RCU_TXN_LIST_TAG);
+}
+
+static int conc_reader_fn(void *arg)
+{
+	struct conc_reader *r = arg;
+	struct rcu_txn_list_head *head = &r->conc->head;
+
+	while (!kthread_should_stop()) {
+		/* Pairs with the writer's store-release of the phase. */
+		unsigned long phase = smp_load_acquire(&r->conc->phase);
+		enum conc_kind kind = phase & CONC_KIND_MASK;
+		struct rcu_txn_list_node *p;
+		int prev_key, steps;
+
+		/* Pairs with the writer's load-acquire of the ack. */
+		smp_store_release(&r->ack, phase);
+
+		/* Forward: strictly increasing keys, bounded. */
+		rcu_read_lock();
+		prev_key = 0;
+		steps = 0;
+		for (p = conc_next(r, &head->node); p != &head->node;
+		     p = conc_next(r, p)) {
+			int key = container_of(p, struct cn, node)->key;
+
+			if (key < 1 || key > CONC_KEY_MAX || key <= prev_key ||
+			    ++steps > CONC_STEP_LIMIT) {
+				r->violations++;
+				break;
+			}
+			conc_cross_check(r, kind, CONC_FORWARD, prev_key,
+					 conc_key(head, conc_prev(r, p), 0));
+			prev_key = key;
+		}
+		rcu_read_unlock();
+
+		/* Reverse: strictly decreasing keys, bounded. */
+		rcu_read_lock();
+		prev_key = CONC_KEY_MAX + 1;
+		steps = 0;
+		for (p = conc_prev(r, &head->node); p != &head->node;
+		     p = conc_prev(r, p)) {
+			int key = container_of(p, struct cn, node)->key;
+
+			if (key < 1 || key > CONC_KEY_MAX || key >= prev_key ||
+			    ++steps > CONC_STEP_LIMIT) {
+				r->violations++;
+				break;
+			}
+			conc_cross_check(r, kind, CONC_REVERSE, prev_key,
+					 conc_key(head, conc_next(r, p),
+						  CONC_KEY_MAX + 1));
+			prev_key = key;
+		}
+		rcu_read_unlock();
+
+		r->walks += 2;
+		cond_resched();
+	}
+	return 0;
+}
+
+/* Insert @key, keeping the list sorted.  Returns false if it cannot. */
+static bool conc_insert(struct conc *c, int key)
+{
+	struct rcu_txn_list_node *succ = &c->head.node;	/* default: last */
+	struct cn *n = kmalloc(sizeof(*n), GFP_KERNEL);
+	int i;
+
+	if (!n)
+		return false;
+	n->key = key;
+	for (i = key + 1; i <= CONC_KEY_MAX; i++) {
+		if (c->live[i]) {
+			succ = &c->live[i]->node;
+			break;
+		}
+	}
+	rcu_txn_list_add_before_rcu(&n->node, succ);
+	c->live[key] = n;
+	return true;
+}
+
+static void conc_del(struct conc *c, int key)
+{
+	struct cn *n = c->live[key];
+
+	rcu_txn_list_del_rcu(&n->node);
+	c->live[key] = NULL;
+	kfree_rcu(n, rcu);
+}
+
+/* Replace the node of @key by a new one of the same key: order is kept. */
+static bool conc_replace(struct conc *c, int key)
+{
+	struct cn *old = c->live[key];
+	struct cn *n = kmalloc(sizeof(*n), GFP_KERNEL);
+
+	if (!n)
+		return false;
+	n->key = key;
+	rcu_txn_list_replace_rcu(&old->node, &n->node);
+	c->live[key] = n;
+	kfree_rcu(old, rcu);
+	return true;
+}
+
+/*
+ * Stop the readers.  A failed assertion in the writer ends the test and frees
+ * the data the readers walk.  This runs as a KUnit action, so it stops them
+ * before that.
+ */
+static void conc_stop_readers(void *arg)
+{
+	struct conc_reader *readers = arg;
+	int i;
+
+	for (i = 0; i < CONC_READERS; i++)
+		if (readers[i].task)
+			kthread_stop(readers[i].task);
+}
+
+/*
+ * Start a phase of @kind.  Return once every reader has acknowledged it: see
+ * the comment above.
+ */
+static void conc_start_phase(struct conc *c, struct conc_reader *readers,
+			     enum conc_kind kind)
+{
+	unsigned long phase;
+	int i;
+
+	phase = ((c->phase >> CONC_KIND_BITS) + 1) << CONC_KIND_BITS | kind;
+	/* Pairs with the readers' load-acquire of the phase. */
+	smp_store_release(&c->phase, phase);
+	for (i = 0; i < CONC_READERS; i++) {
+		if (!readers[i].task)
+			continue;
+		/* Pairs with the reader's store-release of its ack. */
+		while (smp_load_acquire(&readers[i].ack) != phase) {
+			if (num_online_cpus() > 1)
+				cpu_relax();
+			else
+				schedule_timeout_uninterruptible(1);
+		}
+	}
+}
+
+/* Put the keys in @order, at random. */
+static void conc_shuffle(int *order, int keys, u32 *rng)
+{
+	int i, other;
+
+	for (i = 0; i < keys; i++)
+		order[i] = i + 1;
+	for (i = keys - 1; i > 0; i--) {
+		*rng ^= *rng << 13; *rng ^= *rng >> 17; *rng ^= *rng << 5;
+		other = *rng % (i + 1);
+		swap(order[i], order[other]);
+	}
+}
+
+/*
+ * Let the readers walk in the middle of a phase.  On one CPU they only run in
+ * this phase if the writer sleeps in it.
+ */
+static void conc_let_readers_run(int i, int keys)
+{
+	if (i == keys / 2 && num_online_cpus() == 1)
+		schedule_timeout_uninterruptible(1);
+	else
+		cond_resched();
+}
+
+/*
+ * Run @rounds rounds on keys 1..@keys.  Each round has an insert-only phase,
+ * then a delete-only phase.  The first one fills the list one key at a time.
+ * The second one empties it.  Both run in a random order of the keys.  The
+ * readers cross-check against these concurrent operations.  Return false if
+ * an insert cannot allocate.
+ */
+static bool conc_rounds(struct conc *c, struct conc_reader *readers, int keys,
+			int rounds, u32 *rng)
+{
+	int order[CONC_KEY_MAX];
+	int i, round;
+
+	for (round = 0; round < rounds; round++) {
+		conc_shuffle(order, keys, rng);
+		conc_start_phase(c, readers, CONC_INSERT);
+		for (i = 0; i < keys; i++) {
+			if (!conc_insert(c, order[i]))
+				return false;
+			conc_let_readers_run(i, keys);
+		}
+
+		conc_shuffle(order, keys, rng);
+		conc_start_phase(c, readers, CONC_DELETE);
+		for (i = 0; i < keys; i++) {
+			conc_del(c, order[i]);
+			conc_let_readers_run(i, keys);
+		}
+	}
+	return true;
+}
+
+static void rcu_txn_test_list_concurrent(struct kunit *test)
+{
+	static const char * const kind_name[] = {
+		[CONC_INSERT] = "insert-only",
+		[CONC_DELETE] = "delete-only",
+	};
+	struct conc_reader *readers;
+	long walks = 0, proxies = 0, violations = 0;
+	long cross_checks[CONC_NR_KINDS][2] = { };
+	long cross_violations[CONC_NR_KINDS][2] = { };
+	unsigned long steals = __rcu_txn_local_steals();
+	u32 rng = 2463534242u;
+	bool ok = true;
+	struct conc *c;
+	int i, key, kind, dir, nr_readers;
+
+	c = kunit_kzalloc(test, sizeof(*c), GFP_KERNEL);
+	readers = kunit_kcalloc(test, CONC_READERS, sizeof(*readers),
+				GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, c);
+	KUNIT_ASSERT_NOT_NULL(test, readers);
+	rcu_txn_list_init(&c->head);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, conc_stop_readers,
+							readers), 0);
+
+	nr_readers = clamp_t(int, num_online_cpus() - 1, 1, CONC_READERS);
+	for (i = 0; i < nr_readers; i++) {
+		readers[i].conc = c;
+		readers[i].task = kthread_run(conc_reader_fn, &readers[i],
+					      "rcu_txn_reader/%d", i);
+		if (IS_ERR(readers[i].task)) {
+			readers[i].task = NULL;
+			ok = false;
+		}
+	}
+
+	/*
+	 * A pass on 100 keys, then a pass on 8 keys.  On 8 keys, a walk crosses
+	 * the links that the writer changes at almost every step.  So a reader
+	 * meets more edits in flight.
+	 */
+	if (ok)
+		ok = conc_rounds(c, readers, CONC_KEY_MAX, CONC_ROUNDS, &rng);
+	if (ok)
+		ok = conc_rounds(c, readers, CONC_SHORT_KEYS, CONC_SHORT_ROUNDS,
+				 &rng);
+
+	/* Then inserts, deletes and replaces, at random. */
+	conc_start_phase(c, readers, CONC_MIXED);
+	for (i = 0; ok && i < CONC_MIXED_OPS; i++) {
+		rng ^= rng << 13; rng ^= rng >> 17; rng ^= rng << 5;
+		key = 1 + rng % CONC_KEY_MAX;
+
+		if (!c->live[key])
+			ok = conc_insert(c, key);
+		else if (!(rng & 0x300))
+			ok = conc_replace(c, key);
+		else
+			conc_del(c, key);
+		cond_resched();
+	}
+
+	kunit_release_action(test, conc_stop_readers, readers);
+	for (i = 0; i < CONC_READERS; i++) {
+		walks += readers[i].walks;
+		proxies += readers[i].proxies;
+		violations += readers[i].violations;
+		for (kind = CONC_INSERT; kind <= CONC_DELETE; kind++) {
+			for (dir = 0; dir < 2; dir++) {
+				cross_checks[kind][dir] +=
+					readers[i].cross_checks[kind][dir];
+				cross_violations[kind][dir] +=
+					readers[i].cross_violations[kind][dir];
+			}
+		}
+	}
+	/*
+	 * The readers are stopped, and nothing walks the list again.  So free
+	 * the leftover nodes without unlinking them and without a grace period.
+	 */
+	for (key = 1; key <= CONC_KEY_MAX; key++) {
+		kfree(c->live[key]);
+		c->live[key] = NULL;
+	}
+
+	/*
+	 * The writer may run more operations within a grace period than its
+	 * pool holds.  It then steals: it waits only for the resolve sections
+	 * in flight, and reuses descriptors before their grace period ends.
+	 * The readers may then resolve proxies in reused descriptors.  The test
+	 * prints the number of steals on all CPUs.  It does not require one.
+	 */
+	kunit_info(test, "%ld walks, %ld loads through a proxy, %lu steals\n",
+		   walks, proxies, __rcu_txn_local_steals() - steals);
+	KUNIT_EXPECT_TRUE(test, ok);
+	KUNIT_EXPECT_GT(test, walks, 0);
+	/*
+	 * Some reader met a commit in flight.  On one CPU, none can.  A local
+	 * transaction keeps preemption disabled until its commit returns.
+	 */
+	if (num_online_cpus() > 1)
+		KUNIT_EXPECT_GT(test, proxies, 0);
+	/* Forward and reverse walks stayed sorted. */
+	KUNIT_EXPECT_EQ(test, violations, 0);
+	/*
+	 * No cross-check failed.  The cross-checks cover the inserts of the
+	 * insert-only phases and the deletes of the delete-only phases, in
+	 * both orders of their two edges.  "What a run shows" above says how
+	 * reliably each check caught a writer that tears on purpose.
+	 */
+	for (kind = CONC_INSERT; kind <= CONC_DELETE; kind++) {
+		kunit_info(test,
+			   "%s: %ld forward and %ld reverse cross-direction checks, %ld and %ld violations\n",
+			   kind_name[kind], cross_checks[kind][CONC_FORWARD],
+			   cross_checks[kind][CONC_REVERSE],
+			   cross_violations[kind][CONC_FORWARD],
+			   cross_violations[kind][CONC_REVERSE]);
+		for (dir = 0; dir < 2; dir++) {
+			KUNIT_EXPECT_GT(test, cross_checks[kind][dir], 0);
+			KUNIT_EXPECT_EQ(test, cross_violations[kind][dir], 0);
+		}
+	}
+}
+
 /*
  * Expect no new lockdep or might_sleep() report since @tainted and @locks
  * were sampled.
@@ -5128,6 +5654,7 @@ static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_list_ghost_anchor),
 	KUNIT_CASE(rcu_txn_test_list_rcu_skipped),
 	KUNIT_CASE(rcu_txn_test_list_oom),
+	KUNIT_CASE_SLOW(rcu_txn_test_list_concurrent),
 	KUNIT_CASE(rcu_txn_test_commit_atomic),
 	KUNIT_CASE(rcu_txn_test_resolve_nest),
 	KUNIT_CASE(rcu_txn_test_resolve_wait),
-- 
2.47.3

