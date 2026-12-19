Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695563;
	b=Mi7rxWbKB8NHaQh2+cKvPql0a00D0l5t1Gk7wupV1YePvMKZSrxd7k1lI+zlsJbPz95H
	 kXr1h9xPR9HWRA8d8DX/e2C0C6MnoRcQdomISkNw9AotvR8k3IZb4BZ3AJnluuRfa+mjU
	 DA3iz+2Ax4bww13lkK8bTAKeX9xvh4GfyE3KlOkFK/lrloN2rBtkkMqSyiC2xgoIexI36
	 TMvGYQ6YNn/6pTqp1huFTTBG9m2HWrDJZ2tduiyWwZ3LcqiDimkKf2sIubv8BfUgtqIYX
	 FWj8pMOeJ/rPuqk/urueXr5MkQ30Sqb8a+TWECBcZM2IcQz9AC1ZbgTL2JLhJbT/Wkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695563;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ahBpHLrCyY7L0RWErhiUcp6mxP2l1Lawtd6yKB9PlYI=;
	b=hxG0VWCyPKFS3Ll5gWG7wKe0VYXYmZ+eL2R8aux204TPlbcqw5lqj3MDbrIeAKi0Q8Ew
	 hNIoLq/5WTWOwHnDTBOq1DYFS37kkPT2cOnmqVtCbZDLGtMco5wYy+i9BEWKlNoTRwNmB
	 qzZGWzHCWIAiw0FnwRELLUIceru8OxiyXevVyeAJUmtVGaO586qEVSXwYOLkzzIu+vLAc
	 NU3tLD8yUVd1W8vxZxY+VaNALXN/7CL9NhGEYm5bFOgCC0ls068q5BbTnrCydycfGX1LC
	 MwRJlCZnmA96M4JvZzMdKMak75YNqYII7t2Lirpy8jt5EJJZhLYcWfIF9PE1DTckCAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=F5MrdCBp;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569FE606A6A1;
	Sat, 19 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569FE606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=F5MrdCBp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695554;
	bh=ahBpHLrCyY7L0RWErhiUcp6mxP2l1Lawtd6yKB9PlYI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=F5MrdCBpgC8wUgNIaXm5knWnpCSK+GfZheEJCWzuFOUotrrzCqO9x1zQnBmub8on/
	 rAtVnEKVti48CxGxIQen+k+0/zKz76wQKOJfE3UEK7cR545WRsCinK870kEvzz45Qd
	 yQdX5VYwv04GkcslqwrDmqYZ+vebKWcEi8qgI+ZyNh0Opo0MJ90MLzHGvVRCCperCo
	 OPlH3tPuDmIKZnaxe0ynt4lJI4R1KkYkgcbT7hTzzeuehKfJmHQ7SSG15/W7X72+HK
	 Wc1wRA9iV1v8JZAoOhBgDr7MAz9VPQbfFAa4Chf+rGtHroTrSyYknn+yoVag342RmY
	 fQSxct3J8cPUA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DL0Qcdzj9V;
	Sat, 19 Dec 2026 10:52:34 -0500 (EST)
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
Subject: [RFC PATCH v2 07/15] rcu_txn: Test local transactions from several CPUs and from hardirq
Date: Sat, 19 Dec 2026 10:52:20 -0500
Message-ID: <20261219155230.1085431-8-mathieu.desnoyers@efficios.com>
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

A CPU's task, softirq and hardirq contexts share one pool of
descriptors.  Each may hold a local handle, and each may steal.  So a
hardirq can take or steal descriptors while the task holds one, or while
the task is within a commit.  Readers may also run in NMI.  The tests of
local transactions cover none of this.  They steal on one CPU at a time,
from task context, and none reads from NMI.

Add twelve tests.  The comment above each test has its steps.

These two tests steal on several CPUs at once:

 - local_steal_waits_all: a writer on every CPU but one commits twice
   what its pool holds, so it steals.  The steals overlap.  Each one
   waits for one resolve section, held open on the remaining CPU.
 - local_concurrent (slow): local_reuse with a writer bound to each CPU,
   up to eight.  Four readers read the slots of every writer.

A pool marks a batch queued with interrupts disabled.  It calls
call_rcu_hurry() on that batch only after it has restored the interrupt
state.  If its caller ran with interrupts enabled, a hardirq can run
between the two steps.  That hardirq finds the batch queued, but its
callback not yet queued.  The IPI storm of local_irq_storm seldom hits
this window: in one run, a pool queues a batch only a few tens of times.
So __rcu_txn_local_set_window_hook(), for KUnit only, sets a function
that the pool calls at that point.  The two window tests use it to run a
hardirq there each time.  Without CONFIG_KUNIT, the hook adds no code.
With it, each queued batch costs one load-acquire and one test.

These six tests run a hardirq on the CPU of a task that uses its pool:

 - local_irq: the task holds a local handle.  A hardirq steals.  The
   commit of the task then succeeds.
 - local_irq_storm (slow): the task commits in a burst.  IPIs from
   another CPU interrupt it, until 50000 of them have run.  Each IPI
   commits in hardirq context.  This is the only test in which a hardirq
   commits at an arbitrary point of a commit of the task.  It uses IPIs
   because, when KUnit runs at boot, hrtimers may still fire only once
   per tick.
 - local_window_retire: the task reaches the window from its commit.  In
   one round, the hardirq steals the descriptors of the queued batch and
   uses them again.  In the other round, it commits twice, and must
   queue the other batch.
 - local_window_take: the same, but the task reaches the window from
   rcu_txn_init_local().
 - local_nest: a task, a softirq and a hardirq each hold a local handle
   on one CPU.  The hardirq steals.  The test is skipped on PREEMPT_RT,
   where softirq hrtimers run in a thread.
 - local_wait_irq: a task waits for the resolve sections in a loop.
   IPIs on its CPU steal, so they wait too, in hardirq context.  Both
   waits disable interrupts, so an IPI lands between two waits of the
   task.  An IPI within a wait would spin for ever, and the test would
   hang.  The sender sends one IPI per wait that the task completed.  So
   the IPIs do not starve the task in a slow build, such as one with
   KASAN.

These three tests check the bounds of a pool:

 - local_pool_size: the pool of every online CPU holds
   RCU_TXN_LOCAL_POOL descriptors.
 - local_exhaust: one more local handle than the pool holds is open.
   The last one warns, and its commit fails.
 - local_steal_all: a steal takes back the settled descriptors and those
   of both batches.  Handles can then hold the whole pool.

One test reads from NMI:

 - nmi_reader: NMIs resolve proxies before the flip and after it.  One
   NMI also resolves them while it interrupts a resolve section of its
   CPU.  They must find the old targets before the flip, and the new
   ones after.  Then they read the slots that their own CPU commits in a
   burst.  The value of each slot must never go back.  The test needs an
   x86 local APIC and two CPUs online, and is skipped otherwise.

Each of these changes to the pool was injected on its own, and the suite
was run three times.  The kernel had DEBUG_RCU_TXN, without PREEMPT_RT.
These tests of this patch failed:

 - A commit gives its descriptor back to the pool before it settles its
   slots: local_irq_storm and local_window_retire, each time.  No other
   test of the suite failed.
 - A batch is marked queued only when call_rcu_hurry() is called: both
   window tests, each time.
 - A steal leaves a queued batch alone: both window tests, local_exhaust
   and local_steal_all, each time.
 - call_rcu_hurry() is skipped for a batch that a steal emptied: both
   window tests, each time.
 - A steal does not wait: local_steal_waits_all, each time.  Its reader
   resolves the proxies to the targets of a later round.
 - A batch is reused before its callback ran: local_steal_waits_all,
   because no steal happens.

__rcu_txn_local_count(), for KUnit only, counts the descriptors of the
CPU's pool that no handle holds.  local_steal, local_atomic and the new
tests check that the pool holds RCU_TXN_LOCAL_POOL of them at the end.
A lost descriptor, or one in two lists, would give another count.

The functions that change the lists of a pool now call
lockdep_assert_irqs_disabled().  The IPI storm alone seldom catches a
change made with interrupts enabled.  A change is a few instructions
long, so an IPI seldom lands within one.  With PROVE_LOCKING, the assert
catches it the first time such a function runs.

The KUnit suite has 58 cases at this commit.  It passes on x86_64 under
QEMU/KVM with 4 CPUs.  The kernel has PROVE_LOCKING,
PROVE_RAW_LOCK_NESTING, DEBUG_ATOMIC_SLEEP and DEBUG_RCU_TXN.  It passes
with and without PREEMPT_RT.  With PREEMPT_RT, local_nest is skipped.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 lib/rcu_txn.c             |   85 ++-
 lib/rcu_txn_internal.h    |   20 +
 lib/tests/rcu_txn_kunit.c | 1523 ++++++++++++++++++++++++++++++++++++-
 3 files changed, 1593 insertions(+), 35 deletions(-)

diff --git a/lib/rcu_txn.c b/lib/rcu_txn.c
index 34f67dd19347..b63e909e4ff2 100644
--- a/lib/rcu_txn.c
+++ b/lib/rcu_txn.c
@@ -20,6 +20,7 @@
 #include <linux/export.h>
 #include <linux/hardirq.h>
 #include <linux/irqflags.h>
+#include <linux/lockdep.h>
 #include <linux/math.h>
 #include <linux/overflow.h>
 #include <linux/percpu.h>
@@ -316,10 +317,17 @@ struct rcu_txn_local_cpu {
 
 static DEFINE_PER_CPU(struct rcu_txn_local_cpu, rcu_txn_local_cpu);
 
-/* Put @ld on top of @list. */
+/*
+ * Put @ld on top of @list.
+ *
+ * The lists of a pool change only on its CPU, with interrupts disabled.  An
+ * interrupt that changed them in the middle of a change would lose a
+ * descriptor, or give it twice.
+ */
 static void rcu_txn_local_push(struct rcu_txn_local_list *list,
 			       struct rcu_txn_local_desc *ld)
 {
+	lockdep_assert_irqs_disabled();
 	if (!list->head)
 		list->tail = ld;
 	ld->next = list->head;
@@ -332,6 +340,7 @@ rcu_txn_local_pop(struct rcu_txn_local_list *list)
 {
 	struct rcu_txn_local_desc *ld = list->head;
 
+	lockdep_assert_irqs_disabled();
 	if (ld)
 		list->head = ld->next;
 	return ld;
@@ -344,6 +353,7 @@ rcu_txn_local_pop(struct rcu_txn_local_list *list)
 static void rcu_txn_local_splice(struct rcu_txn_local_list *to,
 				 struct rcu_txn_local_list *from)
 {
+	lockdep_assert_irqs_disabled();
 	if (!from->head)
 		return;
 	if (!to->head)
@@ -415,6 +425,7 @@ __rcu_txn_local_queue(struct rcu_txn_local_cpu *lc)
 {
 	unsigned int i;
 
+	lockdep_assert_irqs_disabled();
 	for (i = 0; i < RCU_TXN_LOCAL_BATCHES; i++) {
 		struct rcu_txn_local_batch *b = &lc->batch[i];
 
@@ -427,6 +438,40 @@ __rcu_txn_local_queue(struct rcu_txn_local_cpu *lc)
 	return NULL;
 }
 
+#if IS_ENABLED(CONFIG_KUNIT)
+/* A KUnit test may set a function to call in rcu_txn_local_call_rcu(). */
+static void (*rcu_txn_local_window_fn)(void *arg);
+static void *rcu_txn_local_window_arg;
+
+/* See rcu_txn_internal.h. */
+void __rcu_txn_local_set_window_hook(void (*fn)(void *arg), void *arg)
+{
+	if (fn) {
+		rcu_txn_local_window_arg = arg;
+		/* Pairs with the load-acquire of rcu_txn_local_window(). */
+		smp_store_release(&rcu_txn_local_window_fn, fn);
+		return;
+	}
+	WRITE_ONCE(rcu_txn_local_window_fn, NULL);
+	/* The old function runs with preemption disabled.  Wait for it. */
+	synchronize_rcu();
+}
+EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_local_set_window_hook);
+
+static void rcu_txn_local_window(void)
+{
+	/* Pairs with the store-release of the function above. */
+	void (*fn)(void *arg) = smp_load_acquire(&rcu_txn_local_window_fn);
+
+	if (unlikely(fn))
+		fn(rcu_txn_local_window_arg);
+}
+#else
+static void rcu_txn_local_window(void)
+{
+}
+#endif
+
 /*
  * Call __rcu_txn_local_queue() unless every batch is queued.  In a burst of
  * commits, every batch is queued for most calls.  This test then saves a
@@ -468,9 +513,12 @@ rcu_txn_local_queue(struct rcu_txn_local_cpu *lc)
  */
 static void rcu_txn_local_call_rcu(struct rcu_txn_local_batch *b)
 {
-	/* Not lazy: a pool waits for these. */
-	if (b)
+	if (b) {
+		/* A KUnit test may act here, as an interrupt would. */
+		rcu_txn_local_window();
+		/* Not lazy: a pool waits for these. */
 		call_rcu_hurry(&b->rcu, rcu_txn_local_batch_done);
+	}
 }
 
 /*
@@ -505,6 +553,7 @@ rcu_txn_local_take(struct rcu_txn_local_cpu *lc,
 {
 	unsigned int i;
 
+	lockdep_assert_irqs_disabled();
 	*queued = NULL;
 	if (unlikely(!lc->ready))
 		rcu_txn_local_build(lc);
@@ -659,6 +708,36 @@ void __rcu_txn_local_retire(struct rcu_txn_desc *desc)
 }
 EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_local_retire);
 
+/* Return the length of @list.  Stop counting past a pool's size. */
+static unsigned int rcu_txn_local_len(struct rcu_txn_local_list *list)
+{
+	struct rcu_txn_local_desc *ld;
+	unsigned int n = 0;
+
+	for (ld = list->head; ld && n <= RCU_TXN_LOCAL_POOL; ld = ld->next)
+		n++;
+	return n;
+}
+
+/* See rcu_txn_internal.h. */
+unsigned int __rcu_txn_local_count(void)
+{
+	struct rcu_txn_local_cpu *lc;
+	unsigned long flags;
+	unsigned int n, i;
+
+	local_irq_save(flags);
+	lc = this_cpu_ptr(&rcu_txn_local_cpu);
+	if (unlikely(!lc->ready))
+		rcu_txn_local_build(lc);
+	n = rcu_txn_local_len(&lc->free) + rcu_txn_local_len(&lc->settled);
+	for (i = 0; i < RCU_TXN_LOCAL_BATCHES; i++)
+		n += rcu_txn_local_len(&lc->batch[i].descs);
+	local_irq_restore(flags);
+	return n;
+}
+EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_local_count);
+
 /* The steals of every pool so far. */
 unsigned long __rcu_txn_local_steals(void)
 {
diff --git a/lib/rcu_txn_internal.h b/lib/rcu_txn_internal.h
index 7c5b1dc9f424..f10f570fd67b 100644
--- a/lib/rcu_txn_internal.h
+++ b/lib/rcu_txn_internal.h
@@ -88,9 +88,29 @@ void __rcu_txn_synchronize_resolve(void);
  */
 void __rcu_txn_local_retire(struct rcu_txn_desc *desc);
 
+/*
+ * Count the descriptors of this CPU's pool that no handle holds: free, settled
+ * or in a batch.  Return RCU_TXN_LOCAL_POOL when no handle of this CPU is in
+ * flight.  A lost descriptor, or one in two lists, gives another count.  The
+ * caller must stay on its CPU.
+ */
+unsigned int __rcu_txn_local_count(void);
+
 /* Return the number of steals so far, summed over every CPU. */
 unsigned long __rcu_txn_local_steals(void);
 
+/*
+ * Set a function that every pool calls between marking a batch queued and
+ * calling call_rcu_hurry() on that batch.  A KUnit test uses it to act in
+ * that window, as an interrupt would.  This exists only with CONFIG_KUNIT.
+ *
+ * The function gets @arg.  It runs on the pool's CPU, with preemption
+ * disabled, in the context that queued the batch.  Interrupts are as the
+ * caller of the pool had them.  A NULL @fn removes the function, then waits
+ * until no CPU still runs the old one.  So a call with a NULL @fn may sleep.
+ */
+void __rcu_txn_local_set_window_hook(void (*fn)(void *arg), void *arg);
+
 static inline void __rcu_txn_group_init(struct rcu_txn_group *group)
 {
 	group->selector = 0;
diff --git a/lib/tests/rcu_txn_kunit.c b/lib/tests/rcu_txn_kunit.c
index 89a3ab75db89..b7e80ef80129 100644
--- a/lib/tests/rcu_txn_kunit.c
+++ b/lib/tests/rcu_txn_kunit.c
@@ -9,9 +9,11 @@
 #include <linux/align.h>
 #include <linux/bug.h>
 #include <linux/cache.h>
+#include <linux/cpu.h>
 #include <linux/cpumask.h>
 #include <linux/debug_locks.h>
 #include <linux/delay.h>
+#include <linux/hrtimer.h>
 #include <linux/irqflags.h>
 #include <linux/kthread.h>
 #include <linux/list_bl.h>
@@ -22,7 +24,14 @@
 #include <linux/sched.h>
 #include <linux/sched/clock.h>
 #include <linux/sched/task.h>
+#include <linux/smp.h>
 #include <linux/string.h>
+#include <linux/workqueue.h>
+
+#ifdef CONFIG_X86_LOCAL_APIC
+#include <asm/apic.h>
+#include <asm/nmi.h>	/* register_nmi_handler() */
+#endif
 
 #include "../rcu_txn_internal.h"	/* the steps of a commit */
 
@@ -47,6 +56,20 @@
 	KUNIT_EXPECT_LE(test, KUNIT_SUPPRESSED_WARNING_COUNT(), 1)
 #endif
 
+/*
+ * As EXPECT_ONE_WARNING(), with @n more warnings that fire every time.
+ * Without __WARN_FLAGS, the check subtracts @n from the count.  @n is
+ * unsigned, so if fewer than @n warnings fired, the difference wraps and the
+ * check fails.
+ */
+#ifdef __WARN_FLAGS
+# define EXPECT_ONE_WARNING_AND(test, n)				\
+	KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1 + (n))
+#else
+# define EXPECT_ONE_WARNING_AND(test, n)				\
+	KUNIT_EXPECT_LE(test, KUNIT_SUPPRESSED_WARNING_COUNT() - (n), 1U)
+#endif
+
 /*
  * Each test is the only writer of the structures it builds.  It reads them
  * as a writer, outside of any RCU read-side critical section.  It uses
@@ -1197,6 +1220,17 @@ static void rcu_txn_test_resolve_nest(struct kunit *test)
 	KUNIT_EXPECT_PTR_EQ(test, read_slot(&slot), T(1));
 }
 
+/* Sleep until kthread_stop(), once a test's kthread is done. */
+static void park_until_stopped(void)
+{
+	set_current_state(TASK_INTERRUPTIBLE);
+	while (!kthread_should_stop()) {
+		schedule();
+		set_current_state(TASK_INTERRUPTIBLE);
+	}
+	__set_current_state(TASK_RUNNING);
+}
+
 /*
  * A kthread holds @levels nested resolve sections open on another CPU, as an
  * NMI would nest them.  It leaves them innermost first, each after spinning
@@ -1233,12 +1267,7 @@ static int park_fn(void *arg)
 	}
 	local_irq_restore(flags);
 
-	set_current_state(TASK_INTERRUPTIBLE);
-	while (!kthread_should_stop()) {
-		schedule();
-		set_current_state(TASK_INTERRUPTIBLE);
-	}
-	__set_current_state(TASK_RUNNING);
+	park_until_stopped();
 	return 0;
 }
 
@@ -1322,41 +1351,48 @@ struct reuse {
 	struct rcu_txn_group poison_group;	/* selector 1: reads ptr[1] */
 };
 
+struct local_conc;
+
 struct reuse_reader {
 	struct reuse *reuse;
+	struct local_conc *conc;	/* rcu_txn_test_local_concurrent()'s */
 	struct task_struct *task;
 	long reads;
 	long proxies;		/* loads that found a proxy */
 	long violations;
 };
 
+/* Resolve slot @i of @ru as a reader does, and check the target. */
+static void reuse_read(struct reuse_reader *r, struct reuse *ru, int i,
+		       unsigned long *last)
+{
+	unsigned long n;
+	void *v, *t;
+
+	rcu_read_lock();
+	v = rcu_dereference(ru->slot[i]);
+	if (rcu_txn_is_proxy(v, TAG))
+		r->proxies++;
+	t = rcu_txn_resolve(&ru->slot[i], v, TAG);
+	rcu_read_unlock();
+
+	n = ((unsigned long)t >> 8) - 1;	/* T(n) */
+	if (t == REUSE_POISON || (n & 1) != i || n / 2 < *last)
+		r->violations++;
+	else
+		*last = n / 2;
+	r->reads++;
+}
+
 static int reuse_reader_fn(void *arg)
 {
 	struct reuse_reader *r = arg;
-	struct reuse *ru = r->reuse;
 	unsigned long last[2] = { 0, 0 };
 	int i;
 
 	while (!kthread_should_stop()) {
-		for (i = 0; i < 2; i++) {
-			unsigned long n;
-			void *v, *t;
-
-			rcu_read_lock();
-			v = rcu_dereference(ru->slot[i]);
-			if (rcu_txn_is_proxy(v, TAG))
-				r->proxies++;
-			t = rcu_txn_resolve(&ru->slot[i], v, TAG);
-			rcu_read_unlock();
-
-			n = ((unsigned long)t >> 8) - 1;	/* T(n) */
-			if (t == REUSE_POISON || (n & 1) != i ||
-			    n / 2 < last[i])
-				r->violations++;
-			else
-				last[i] = n / 2;
-			r->reads++;
-		}
+		for (i = 0; i < 2; i++)
+			reuse_read(r, r->reuse, i, &last[i]);
 		if (!(r->reads & 1023))
 			cond_resched();
 	}
@@ -1795,6 +1831,7 @@ static void rcu_txn_test_local_order(struct kunit *test)
 static void rcu_txn_test_local_steal(struct kunit *test)
 {
 	unsigned long k, steals;
+	unsigned int count;
 	void __rcu *s[2];
 
 	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
@@ -1805,10 +1842,13 @@ static void rcu_txn_test_local_steal(struct kunit *test)
 	for (k = 1; k <= 8 * RCU_TXN_LOCAL_POOL; k++)
 		local_commit(s, k);
 	steals = __rcu_txn_local_steals() - steals;
+	count = __rcu_txn_local_count();
 	migrate_enable();
 
 	kunit_info(test, "%lu steals\n", steals);
 	KUNIT_EXPECT_GT(test, steals, 0);
+	/* Every descriptor is back, in one place. */
+	KUNIT_EXPECT_EQ(test, count, RCU_TXN_LOCAL_POOL);
 	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]),
 			    REUSE_V(0, 8 * RCU_TXN_LOCAL_POOL));
 	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]),
@@ -1881,12 +1921,7 @@ static int steal_park_fn(void *arg)
 	__rcu_txn_resolve_exit(idx);
 	local_irq_restore(flags);
 
-	set_current_state(TASK_INTERRUPTIBLE);
-	while (!kthread_should_stop()) {
-		schedule();
-		set_current_state(TASK_INTERRUPTIBLE);
-	}
-	__set_current_state(TASK_RUNNING);
+	park_until_stopped();
 	return 0;
 }
 
@@ -2017,6 +2052,7 @@ static void rcu_txn_test_local_atomic(struct kunit *test)
 	unsigned long k = 0, steals;
 	struct hlist_bl_head bucket;
 	int locks = debug_locks;
+	unsigned int count[2];
 	unsigned long flags;
 	void __rcu *s[2];
 	int i;
@@ -2029,20 +2065,1431 @@ static void rcu_txn_test_local_atomic(struct kunit *test)
 	raw_spin_lock_irqsave(&raw_lock, flags);
 	for (i = 0; i < 4 * RCU_TXN_LOCAL_POOL; i++)
 		local_commit(s, ++k);
+	count[0] = __rcu_txn_local_count();
 	raw_spin_unlock_irqrestore(&raw_lock, flags);
 	expect_no_report(test, tainted, locks);
 
 	hlist_bl_lock(&bucket);
 	for (i = 0; i < 4 * RCU_TXN_LOCAL_POOL; i++)
 		local_commit(s, ++k);
+	count[1] = __rcu_txn_local_count();
 	hlist_bl_unlock(&bucket);
 	expect_no_report(test, tainted, locks);
 
 	KUNIT_EXPECT_GT(test, __rcu_txn_local_steals() - steals, 0);
+	/* Every descriptor is back, in one place, after each burst. */
+	KUNIT_EXPECT_EQ(test, count[0], RCU_TXN_LOCAL_POOL);
+	KUNIT_EXPECT_EQ(test, count[1], RCU_TXN_LOCAL_POOL);
 	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]), REUSE_V(0, k));
 	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]), REUSE_V(1, k));
 }
 
+/*
+ * Concurrent steals
+ * -----------------
+ *
+ * The steals of several writers overlap.  Each one must wait for the one
+ * resolve section of a reader R.  Each proxy must then resolve to the round 1
+ * target of its writer.
+ *
+ * It runs as rcu_txn_test_local_steal_waits(), but with a writer W bound to
+ * every CPU but one.  R runs on the remaining CPU.  The diagram below is the
+ * one of that test, with two changes:
+ *
+ * - The column W shows one writer.  All the writers run it at the same time,
+ *   each on its own pool and its own slots.
+ * - R loads s[0] of every writer, then resolves every proxy, within one
+ *   section.
+ *
+ *   W (each writer)                               R
+ *   rcu_txn_init_local()
+ *   __rcu_txn_record_install()
+ *     s[0] = the proxy of round 1
+ *                                                 __rcu_txn_resolve_enter()
+ *                                                 load s[0] of each W: a proxy
+ *   __rcu_txn_group_commit()
+ *   __rcu_txn_record_settle()
+ *   __rcu_txn_local_retire()
+ *   local_commit(), 2 * RCU_TXN_LOCAL_POOL times
+ *     rcu_txn_local_steal()
+ *       __rcu_txn_synchronize_resolve()
+ *         spins
+ *                                                 __rcu_txn_proxy_resolve()
+ *                                                   of each proxy
+ *                                                 __rcu_txn_resolve_exit()
+ *         returns
+ */
+struct stealer {
+	struct steal_all *all;
+	struct task_struct *task;
+	void __rcu *s[2];
+	void *proxy;		/* round 1's, in s[0] */
+	void *loaded;		/* what the reader loaded from s[0] */
+	void *resolved;		/* and resolved it to */
+	unsigned int count;	/* of its pool, once done */
+	int drained;
+	int installed;		/* round 1's proxies are */
+	int done;
+};
+
+struct steal_all {
+	struct stealer *w;
+	int nr;
+	int go;			/* every pool is drained */
+	int holding;		/* the reader holds every proxy */
+};
+
+static int stealer_fn(void *arg)
+{
+	struct stealer *w = arg;
+	struct rcu_txn txn;
+	unsigned long k;
+	int i;
+
+	/*
+	 * Drain before any writer disables preemption.  local_drain() waits
+	 * for grace periods in rcu_barrier(), and those wait for every CPU.
+	 */
+	local_drain();
+	/* Pairs with the test's load-acquire. */
+	smp_store_release(&w->drained, 1);
+	/* Pairs with the test's store-release. */
+	while (!smp_load_acquire(&w->all->go))
+		cond_resched();
+
+	rcu_txn_init_local(&txn);
+	rcu_txn_record(&txn, &w->s[0], REUSE_V(0, 0), REUSE_V(0, 1), TAG);
+	rcu_txn_record(&txn, &w->s[1], REUSE_V(1, 0), REUSE_V(1, 1), TAG);
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_install(&txn.desc->group, &txn.records[i]);
+	w->proxy = rcu_access_pointer(w->s[0]);
+	/* Pairs with the load-acquire of steal_all_park_fn(). */
+	smp_store_release(&w->installed, 1);
+	/* Pairs with the store-release of steal_all_park_fn(). */
+	while (!smp_load_acquire(&w->all->holding))
+		cpu_relax();
+	__rcu_txn_group_commit(&txn.desc->group);
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_settle(&txn.records[i]);
+	__rcu_txn_local_retire(txn.desc);
+	__rcu_txn_done(&txn);
+
+	for (k = 2; k < 2 + 2 * RCU_TXN_LOCAL_POOL; k++)
+		local_commit(w->s, k);
+	w->count = __rcu_txn_local_count();
+	/* Pairs with the test's load-acquire. */
+	smp_store_release(&w->done, 1);
+	park_until_stopped();
+	return 0;
+}
+
+static int steal_all_park_fn(void *arg)
+{
+	struct steal_all *all = arg;
+	unsigned long flags;
+	int idx;
+	u64 start;
+	int i;
+
+	for (i = 0; i < all->nr; i++) {
+		/* Pairs with the store-release of stealer_fn(). */
+		while (!smp_load_acquire(&all->w[i].installed))
+			cpu_relax();
+	}
+
+	local_irq_save(flags);
+	idx = __rcu_txn_resolve_enter();
+	for (i = 0; i < all->nr; i++) {
+		void __rcu *v;
+
+		/* A load-acquire, as in __rcu_txn_resolve_slow(). */
+		v = smp_load_acquire(&all->w[i].s[0]);
+		all->w[i].loaded = unrcu_pointer(v);
+	}
+	/* Pairs with the load-acquire of stealer_fn(). */
+	smp_store_release(&all->holding, 1);
+	start = local_clock();
+	while (local_clock() - start < PARK_HOLD_NS)
+		cpu_relax();
+	for (i = 0; i < all->nr; i++) {
+		void *v = all->w[i].loaded;
+
+		if (rcu_txn_is_proxy(v, TAG))
+			v = __rcu_txn_proxy_resolve(__rcu_txn_untag(v, TAG));
+		all->w[i].resolved = v;
+	}
+	__rcu_txn_resolve_exit(idx);
+	local_irq_restore(flags);
+
+	park_until_stopped();
+	return 0;
+}
+
+static void rcu_txn_test_local_steal_waits_all(struct kunit *test)
+{
+	struct steal_all all = { };
+	struct task_struct *parker;
+	unsigned int cpu, park_cpu;
+	unsigned long steals;
+	int i;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "needs two CPUs online");
+	all.w = kunit_kcalloc(test, nr_cpu_ids, sizeof(*all.w), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, all.w);
+
+	park_cpu = cpumask_first(cpu_online_mask);
+	parker = kthread_create(steal_all_park_fn, &all, "rcu_txn_park");
+	KUNIT_ASSERT_FALSE(test, IS_ERR(parker));
+	kthread_bind(parker, park_cpu);
+	for_each_online_cpu(cpu) {
+		struct stealer *w;
+
+		if (cpu == park_cpu)
+			continue;
+		w = &all.w[all.nr];
+		w->all = &all;
+		RCU_INIT_POINTER(w->s[0], REUSE_V(0, 0));
+		RCU_INIT_POINTER(w->s[1], REUSE_V(1, 0));
+		w->task = kthread_create(stealer_fn, w, "rcu_txn_steal/%u", cpu);
+		if (IS_ERR(w->task))
+			break;
+		kthread_bind(w->task, cpu);
+		all.nr++;
+	}
+
+	steals = __rcu_txn_local_steals();
+	for (i = 0; i < all.nr; i++)
+		wake_up_process(all.w[i].task);
+	for (i = 0; i < all.nr; i++) {
+		/* Pairs with the store-release of stealer_fn(). */
+		while (!smp_load_acquire(&all.w[i].drained))
+			schedule_timeout_uninterruptible(1);
+	}
+	/* Pairs with the load-acquire of stealer_fn(). */
+	smp_store_release(&all.go, 1);
+	wake_up_process(parker);
+	for (i = 0; i < all.nr; i++) {
+		/* Pairs with the store-release of stealer_fn(). */
+		while (!smp_load_acquire(&all.w[i].done))
+			schedule_timeout_uninterruptible(1);
+	}
+	kthread_stop(parker);
+	for (i = 0; i < all.nr; i++)
+		kthread_stop(all.w[i].task);
+	steals = __rcu_txn_local_steals() - steals;
+
+	kunit_info(test, "%d writers, %lu steals\n", all.nr, steals);
+	KUNIT_EXPECT_GT(test, all.nr, 0);
+	/* The grace periods wait for the section too: each writer stole. */
+	KUNIT_EXPECT_GE(test, steals, all.nr);
+	for (i = 0; i < all.nr; i++) {
+		struct stealer *w = &all.w[i];
+
+		KUNIT_EXPECT_PTR_EQ(test, w->loaded, w->proxy);
+		/* Round 1's new target, not a later round's. */
+		KUNIT_EXPECT_PTR_EQ_MSG(test, w->resolved, REUSE_V(0, 1),
+					"writer %d", i);
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(w->s[0]),
+				    REUSE_V(0, 1 + 2 * RCU_TXN_LOCAL_POOL));
+		KUNIT_EXPECT_EQ(test, w->count, RCU_TXN_LOCAL_POOL);
+	}
+}
+
+/*
+ * Bursts on every CPU at once, against concurrent readers.  This is
+ * rcu_txn_test_local_reuse() with a writer bound to each CPU, up to
+ * LOCAL_CONC_WRITERS.  Steals run concurrently, their waits included.
+ * Meanwhile, the readers resolve the proxies of every writer.
+ */
+#define LOCAL_CONC_WRITERS	8
+
+struct local_writer {
+	struct reuse *ru;
+	struct task_struct *task;
+	unsigned int count;	/* of its pool, once done */
+	int done;
+};
+
+struct local_conc {
+	struct local_writer w[LOCAL_CONC_WRITERS];
+	int nr;
+};
+
+static int local_writer_fn(void *arg)
+{
+	struct local_writer *w = arg;
+	unsigned long k;
+
+	for (k = 1; k <= REUSE_ROUNDS; k++) {
+		local_round(w->ru, k);
+		if (!(k & 255))
+			cond_resched();
+	}
+	w->count = __rcu_txn_local_count();
+	/* Pairs with the test's load-acquire. */
+	smp_store_release(&w->done, 1);
+	park_until_stopped();
+	return 0;
+}
+
+/*
+ * Each reader reads the slots of every writer.  A writer keeps preemption
+ * disabled for a whole round.  So a reader runs on a writer's CPU only
+ * between two rounds of that writer, when it has no proxy installed.  If it
+ * read only that writer's slots, it would never see a proxy.
+ */
+static int local_conc_reader_fn(void *arg)
+{
+	unsigned long last[LOCAL_CONC_WRITERS][2] = { };
+	struct reuse_reader *r = arg;
+	struct local_conc *c = r->conc;
+	int i, j;
+
+	while (!kthread_should_stop()) {
+		for (j = 0; j < c->nr; j++)
+			for (i = 0; i < 2; i++)
+				reuse_read(r, c->w[j].ru, i, &last[j][i]);
+		if (!(r->reads & 1023))
+			cond_resched();
+	}
+	return 0;
+}
+
+static void rcu_txn_test_local_concurrent(struct kunit *test)
+{
+	long reads = 0, proxies = 0, violations = 0;
+	struct reuse_reader *readers;
+	struct local_conc *c;
+	unsigned long steals;
+	unsigned int cpu;
+	int i;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "needs two CPUs online");
+	c = kunit_kzalloc(test, sizeof(*c), GFP_KERNEL);
+	readers = kunit_kcalloc(test, REUSE_READERS, sizeof(*readers),
+				GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, c);
+	KUNIT_ASSERT_NOT_NULL(test, readers);
+
+	for_each_online_cpu(cpu) {
+		struct local_writer *w = &c->w[c->nr];
+
+		if (c->nr == LOCAL_CONC_WRITERS)
+			break;
+		/* kmalloc() aligns the records as a descriptor's. */
+		w->ru = kunit_kzalloc(test, sizeof(*w->ru), GFP_KERNEL);
+		KUNIT_ASSERT_NOT_NULL(test, w->ru);
+		RCU_INIT_POINTER(w->ru->slot[0], REUSE_V(0, 0));
+		RCU_INIT_POINTER(w->ru->slot[1], REUSE_V(1, 0));
+		w->task = kthread_create(local_writer_fn, w,
+					 "rcu_txn_writer/%u", cpu);
+		if (IS_ERR(w->task))
+			break;
+		kthread_bind(w->task, cpu);
+		c->nr++;
+	}
+	KUNIT_ASSERT_GT(test, c->nr, 1);
+
+	for (i = 0; i < REUSE_READERS; i++) {
+		readers[i].conc = c;
+		readers[i].task = kthread_run(local_conc_reader_fn, &readers[i],
+					      "rcu_txn_reuse/%d", i);
+		if (IS_ERR(readers[i].task))
+			readers[i].task = NULL;
+	}
+	steals = __rcu_txn_local_steals();
+	for (i = 0; i < c->nr; i++)
+		wake_up_process(c->w[i].task);
+	for (i = 0; i < c->nr; i++) {
+		/* Pairs with the store-release of local_writer_fn(). */
+		while (!smp_load_acquire(&c->w[i].done))
+			schedule_timeout_uninterruptible(1);
+	}
+	steals = __rcu_txn_local_steals() - steals;
+
+	for (i = 0; i < REUSE_READERS; i++) {
+		if (readers[i].task)
+			kthread_stop(readers[i].task);
+		reads += readers[i].reads;
+		proxies += readers[i].proxies;
+		violations += readers[i].violations;
+	}
+	for (i = 0; i < c->nr; i++)
+		kthread_stop(c->w[i].task);
+
+	kunit_info(test, "%d writers, %ld reads, %ld through a proxy, %lu steals\n",
+		   c->nr, reads, proxies, steals);
+	for (i = 0; i < c->nr; i++) {
+		struct reuse *ru = c->w[i].ru;
+
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(ru->slot[0]),
+				    REUSE_V(0, REUSE_ROUNDS));
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(ru->slot[1]),
+				    REUSE_V(1, REUSE_ROUNDS));
+		KUNIT_EXPECT_EQ(test, c->w[i].count, RCU_TXN_LOCAL_POOL);
+	}
+	KUNIT_EXPECT_GT(test, proxies, 0);
+	KUNIT_EXPECT_GE(test, steals, c->nr);
+	KUNIT_EXPECT_EQ(test, violations, 0);
+}
+
+/*
+ * Nested contexts
+ * ---------------
+ *
+ * A pool stays whole however its contexts interleave: a held descriptor is in
+ * no list.  A task holds a local handle, so its descriptor is out of the
+ * pool.  An hrtimer then fires in hardirq context on the same CPU.  It
+ * commits twice what the pool holds, so it steals the rest of the pool back.
+ * The task's commit then completes.
+ */
+struct local_irq {
+	struct hrtimer timer;
+	void __rcu *u[2];
+	int cpu;		/* where the hrtimer ran */
+	bool in_hardirq;
+	int fired;
+};
+
+static enum hrtimer_restart local_irq_fn(struct hrtimer *timer)
+{
+	struct local_irq *li = container_of(timer, struct local_irq, timer);
+	unsigned long k;
+
+	li->cpu = smp_processor_id();
+	li->in_hardirq = in_hardirq();
+	for (k = 1; k <= 2 * RCU_TXN_LOCAL_POOL; k++)
+		local_commit(li->u, k);
+	/* Pairs with the load-acquires of rcu_txn_test_local_irq(). */
+	smp_store_release(&li->fired, 1);
+	return HRTIMER_NORESTART;
+}
+
+static void rcu_txn_test_local_irq(struct kunit *test)
+{
+	bool tainted = test_taint(TAINT_WARN);
+	int locks = debug_locks;
+	struct local_irq li = { };
+	unsigned long steals;
+	struct rcu_txn txn;
+	unsigned int count;
+	void __rcu *s[2];
+	int cpu, err, fired;
+	u64 start;
+
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+	RCU_INIT_POINTER(li.u[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(li.u[1], REUSE_V(1, 0));
+	/* _HARD: in hardirq context, PREEMPT_RT included. */
+	hrtimer_setup_on_stack(&li.timer, local_irq_fn, CLOCK_MONOTONIC,
+			       HRTIMER_MODE_REL_PINNED_HARD);
+
+	migrate_disable();
+	steals = __rcu_txn_local_steals();
+	cpu = smp_processor_id();
+	rcu_txn_init_local(&txn);
+	rcu_txn_record(&txn, &s[0], REUSE_V(0, 0), REUSE_V(0, 1), TAG);
+	rcu_txn_record(&txn, &s[1], REUSE_V(1, 0), REUSE_V(1, 1), TAG);
+	hrtimer_start(&li.timer, ns_to_ktime(100 * NSEC_PER_USEC),
+		      HRTIMER_MODE_REL_PINNED_HARD);
+	start = local_clock();
+	/* Pairs with the store-release of local_irq_fn(). */
+	while (!smp_load_acquire(&li.fired) &&
+	       local_clock() - start < NSEC_PER_SEC)
+		cpu_relax();
+	err = rcu_txn_commit(&txn);
+	/* Pairs with the store-release of local_irq_fn(). */
+	fired = smp_load_acquire(&li.fired);
+	hrtimer_cancel(&li.timer);
+	steals = __rcu_txn_local_steals() - steals;
+	count = __rcu_txn_local_count();
+	migrate_enable();
+	destroy_hrtimer_on_stack(&li.timer);
+
+	KUNIT_ASSERT_EQ_MSG(test, fired, 1, "the hrtimer did not fire");
+	KUNIT_EXPECT_EQ(test, li.cpu, cpu);
+	KUNIT_EXPECT_TRUE(test, li.in_hardirq);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	KUNIT_EXPECT_GT(test, steals, 0);
+	KUNIT_EXPECT_EQ(test, count, RCU_TXN_LOCAL_POOL);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]), REUSE_V(0, 1));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]), REUSE_V(1, 1));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(li.u[0]),
+			    REUSE_V(0, 2 * RCU_TXN_LOCAL_POOL));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(li.u[1]),
+			    REUSE_V(1, 2 * RCU_TXN_LOCAL_POOL));
+	expect_no_report(test, tainted, locks);
+}
+
+/*
+ * A hardirq may commit at any point of a commit of the task.  It must not get
+ * the descriptor of the task before the task has settled its slots.  That
+ * descriptor is in no list until __rcu_txn_local_retire().  A commit that
+ * gave its descriptor back before the settle would fail this test and
+ * rcu_txn_test_local_window_retire(), and no other.  The hardirq would reuse
+ * the descriptor.  The task would then settle the slots of the hardirq, not
+ * its own.
+ *
+ * This is the only test in which a hardirq commits at an arbitrary point of
+ * a commit of the task.  The other tests run their hardirq at one fixed
+ * point:
+ *
+ * - rcu_txn_test_local_irq(): before the commit of the task;
+ * - rcu_txn_test_local_nest(): between the install and the flip;
+ * - rcu_txn_test_local_window_retire(): before call_rcu_hurry(), in the
+ *   commit;
+ * - rcu_txn_test_local_window_take(): before call_rcu_hurry(), in
+ *   rcu_txn_init_local().
+ *
+ * A task commits in a burst.  Meanwhile, a kthread on another CPU sends it
+ * IPIs back to back.  Each IPI commits a transaction of its own, in hardirq
+ * context.  The IPI takes a descriptor, and steals when the pool has none
+ * free.  The pool must be whole at the end, and each slot at its last round.
+ * The burst lasts at least IPI_ROUNDS commits.  It then goes on until
+ * IPI_RUNS IPIs ran, or for IPI_TIMEOUT_NS at most.  The test fails if the
+ * IPIs did not all run.
+ *
+ * Many IPIs land where the task enables interrupts again, in
+ * rcu_txn_init_local() and in __rcu_txn_local_retire().  An IPI that arrives
+ * while interrupts are disabled waits until then.  In testing, about one IPI
+ * in three landed between the settle and the end of __rcu_txn_local_retire().
+ *
+ * The test seldom reaches the window between rcu_txn_local_queue() and
+ * rcu_txn_local_call_rcu().  A pool queues a batch a few tens of times per
+ * run, and an IPI must arrive at that time.  The two window tests below reach
+ * it each time.
+ *
+ * The storm uses IPIs, not hrtimers.  When KUnit runs at boot, high
+ * resolution timers may not be active yet.  An hrtimer storm would then fire
+ * only once per tick.
+ */
+#define IPI_ROUNDS		20000
+#define IPI_RUNS		50000
+#define IPI_TIMEOUT_NS		(5 * NSEC_PER_SEC)
+
+struct local_ipi {
+	call_single_data_t csd;
+	struct task_struct *task;
+	void __rcu *u[2];
+	unsigned long k;	/* rounds the IPIs committed */
+	unsigned long sent;
+	unsigned long runs;
+	unsigned long waits;	/* waits the task completed */
+	bool paced;		/* send one IPI per completed wait */
+	int target;		/* the task's CPU */
+	int cpu;		/* where the IPIs ran, -1 if elsewhere */
+	bool in_hardirq;
+	int stop;
+};
+
+static void local_ipi_fn(void *arg)
+{
+	struct local_ipi *li = arg;
+
+	if (smp_processor_id() != li->target)
+		li->cpu = -1;
+	if (!in_hardirq())
+		li->in_hardirq = false;
+	local_commit(li->u, ++li->k);
+	/* Pairs with the load-acquire of local_ipi_sender_fn(). */
+	smp_store_release(&li->runs, li->runs + 1);
+}
+
+static int local_ipi_sender_fn(void *arg)
+{
+	struct local_ipi *li = arg;
+	unsigned long waits = 0;
+
+	while (!READ_ONCE(li->stop)) {
+		/*
+		 * Paced: send the next IPI only after the task completed one
+		 * more wait.  The IPIs then cannot starve the task.
+		 */
+		if (li->paced) {
+			if (READ_ONCE(li->waits) == waits) {
+				cpu_relax();
+				continue;
+			}
+			waits = READ_ONCE(li->waits);
+		}
+		/* -EBUSY while the previous one is in flight. */
+		if (!smp_call_function_single_async(li->target, &li->csd))
+			li->sent++;
+		cpu_relax();
+	}
+	/* Pairs with the store-release of local_ipi_fn(). */
+	while (smp_load_acquire(&li->runs) != li->sent)
+		cpu_relax();
+	park_until_stopped();
+	return 0;
+}
+
+static void rcu_txn_test_local_irq_storm(struct kunit *test)
+{
+	bool tainted = test_taint(TAINT_WARN);
+	int locks = debug_locks;
+	struct local_ipi li = { .in_hardirq = true };
+	unsigned long k = 0, steals;
+	unsigned int cpu, count;
+	void __rcu *s[2];
+	u64 start;
+
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+	RCU_INIT_POINTER(li.u[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(li.u[1], REUSE_V(1, 0));
+	INIT_CSD(&li.csd, local_ipi_fn, &li);
+
+	/* The task commits on its CPU, the kthread sends from another. */
+	migrate_disable();
+	li.target = smp_processor_id();
+	li.cpu = li.target;
+	cpu = cpumask_any_but(cpu_online_mask, li.target);
+	if (cpu >= nr_cpu_ids) {
+		migrate_enable();
+		kunit_skip(test, "needs two CPUs online");
+	}
+	li.task = kthread_create(local_ipi_sender_fn, &li, "rcu_txn_ipi");
+	if (IS_ERR(li.task)) {
+		migrate_enable();
+		KUNIT_FAIL(test, "cannot create the kthread");
+		return;
+	}
+	kthread_bind(li.task, cpu);
+
+	steals = __rcu_txn_local_steals();
+	wake_up_process(li.task);
+	start = local_clock();
+	while (k < IPI_ROUNDS ||
+	       (READ_ONCE(li.runs) < IPI_RUNS &&
+		local_clock() - start < IPI_TIMEOUT_NS))
+		local_commit(s, ++k);
+	WRITE_ONCE(li.stop, 1);
+	kthread_stop(li.task);		/* once the last IPI ran */
+	steals = __rcu_txn_local_steals() - steals;
+	count = __rcu_txn_local_count();
+	migrate_enable();
+
+	kunit_info(test, "%lu commits, %lu IPIs, %lu steals\n", k, li.runs,
+		   steals);
+	KUNIT_EXPECT_GE(test, li.runs, IPI_RUNS);
+	KUNIT_EXPECT_NE(test, li.cpu, -1);
+	KUNIT_EXPECT_TRUE(test, li.in_hardirq);
+	KUNIT_EXPECT_GT(test, steals, 0);
+	/* Every descriptor is back, in one place. */
+	KUNIT_EXPECT_EQ(test, count, RCU_TXN_LOCAL_POOL);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]), REUSE_V(0, k));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]), REUSE_V(1, k));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(li.u[0]), REUSE_V(0, li.k));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(li.u[1]), REUSE_V(1, li.k));
+	expect_no_report(test, tainted, locks);
+}
+
+/*
+ * The window of a queued batch
+ * ----------------------------
+ *
+ * A pool marks a batch queued with interrupts disabled.  It calls
+ * call_rcu_hurry() on that batch after it restored the interrupt state: see
+ * rcu_txn_local_call_rcu().  The tests below run a hardirq between these two
+ * steps, each time.  The hardirq commits local transactions of its own.  It
+ * must queue one batch, and not the batch of the task again.  After each
+ * round, the pool holds RCU_TXN_LOCAL_POOL descriptors again.
+ *
+ * Each test has two rounds:
+ *
+ * - Steal.  The hardirq commits until its pool steals.  The steal takes back
+ *   the descriptors of the batch that the task marked queued.  The hardirq
+ *   then commits once per free descriptor, so it uses each of them again.  It
+ *   must not steal a second time.  The task then calls call_rcu_hurry() on an
+ *   empty batch.
+ * - Retire.  The hardirq commits twice.  Its first descriptor goes in the
+ *   other batch.  Its second one stays settled, because both batches are
+ *   queued.  So the hardirq queues one batch, and it is not the batch of the
+ *   task.
+ *
+ * The retire round comes last, because it needs both batches.  It fails if
+ * the steal round left the emptied batch queued for ever.
+ *
+ * __rcu_txn_local_set_window_hook() makes the pool call local_window_hook()
+ * in the window.  The hook starts an hrtimer, and spins until it has fired.
+ * The hook also runs when the hardirq queues a batch.  It counts these calls.
+ * Each round expects one.  A hardirq that queued the batch of the task again
+ * would count two.
+ */
+struct local_window {
+	struct hrtimer timer;
+	struct task_struct *task;
+	int cpu;		/* the task's CPU */
+	void __rcu *u[2];	/* the slots of the hardirq */
+	unsigned long k;	/* rounds the hardirq committed */
+	bool steal;		/* the hardirq commits until it steals */
+	bool armed;		/* the next call of the hook starts it */
+	unsigned int entered;	/* times the hook started the hardirq */
+	unsigned int nested;	/* batches the hardirq queued */
+	unsigned long steals;	/* steals of the hardirq */
+	bool irqs_off;		/* in the hook */
+	bool in_hardirq;
+	int fired;
+};
+
+static enum hrtimer_restart local_window_irq_fn(struct hrtimer *timer)
+{
+	struct local_window *w =
+			container_of(timer, struct local_window, timer);
+	unsigned long steals = __rcu_txn_local_steals();
+	unsigned int i, more;
+
+	w->in_hardirq = in_hardirq();
+	if (w->steal) {
+		for (i = 0; i <= RCU_TXN_LOCAL_POOL &&
+		     __rcu_txn_local_steals() == steals; i++)
+			local_commit(w->u, ++w->k);
+		/* The last commit left its descriptor settled. */
+		more = __rcu_txn_local_count() - 1;
+		for (i = 0; i < more; i++)
+			local_commit(w->u, ++w->k);
+	} else {
+		local_commit(w->u, ++w->k);
+		local_commit(w->u, ++w->k);
+	}
+	w->steals = __rcu_txn_local_steals() - steals;
+	/* Pairs with the load-acquire of local_window_hook(). */
+	smp_store_release(&w->fired, 1);
+	return HRTIMER_NORESTART;
+}
+
+/* A pool calls this before call_rcu_hurry(), with preemption disabled. */
+static void local_window_hook(void *arg)
+{
+	struct local_window *w = arg;
+	u64 start;
+
+	if (current != w->task || smp_processor_id() != w->cpu)
+		return;
+	if (!w->armed) {
+		/* The hardirq queued a batch of its own. */
+		if (in_hardirq())
+			w->nested++;
+		return;
+	}
+	w->armed = false;
+	w->entered++;
+	w->irqs_off = irqs_disabled();
+	hrtimer_start(&w->timer, ns_to_ktime(100 * NSEC_PER_USEC),
+		      HRTIMER_MODE_REL_PINNED_HARD);
+	start = local_clock();
+	/* Pairs with the store-release of local_window_irq_fn(). */
+	while (!smp_load_acquire(&w->fired) &&
+	       local_clock() - start < NSEC_PER_SEC)
+		cpu_relax();
+}
+
+/* Set the hook.  The caller keeps to its CPU until local_window_exit(). */
+static void local_window_init(struct local_window *w)
+{
+	RCU_INIT_POINTER(w->u[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(w->u[1], REUSE_V(1, 0));
+	/* _HARD: in hardirq context, PREEMPT_RT included. */
+	hrtimer_setup_on_stack(&w->timer, local_window_irq_fn, CLOCK_MONOTONIC,
+			       HRTIMER_MODE_REL_PINNED_HARD);
+	w->task = current;
+	w->cpu = smp_processor_id();
+	__rcu_txn_local_set_window_hook(local_window_hook, w);
+}
+
+static void local_window_exit(struct local_window *w)
+{
+	__rcu_txn_local_set_window_hook(NULL, NULL);
+	hrtimer_cancel(&w->timer);
+	destroy_hrtimer_on_stack(&w->timer);
+}
+
+/* Start a round: the next batch that the task queues starts the hardirq. */
+static void local_window_arm(struct local_window *w, bool steal)
+{
+	w->steal = steal;
+	w->entered = 0;
+	w->nested = 0;
+	w->steals = 0;
+	w->in_hardirq = false;
+	WRITE_ONCE(w->fired, 0);
+	w->armed = true;
+}
+
+/* Check a round, once the task is past the window. */
+static void local_window_check(struct kunit *test, struct local_window *w)
+{
+	/* Pairs with the store-release of local_window_irq_fn(). */
+	int fired = smp_load_acquire(&w->fired);
+
+	w->armed = false;
+	KUNIT_EXPECT_EQ_MSG(test, w->entered, 1, "the task queued no batch");
+	KUNIT_EXPECT_EQ_MSG(test, fired, 1, "the hrtimer did not fire");
+	KUNIT_EXPECT_TRUE(test, w->in_hardirq);
+	KUNIT_EXPECT_FALSE(test, w->irqs_off);
+	KUNIT_EXPECT_EQ(test, w->steals, w->steal ? 1 : 0);
+	KUNIT_EXPECT_EQ(test, w->nested, 1);
+}
+
+/*
+ * The window of __rcu_txn_local_retire().  The commit of the task queues its
+ * own descriptor in a batch.  The hardirq runs before call_rcu_hurry().
+ */
+static void rcu_txn_test_local_window_retire(struct kunit *test)
+{
+	bool tainted = test_taint(TAINT_WARN);
+	int locks = debug_locks;
+	struct local_window w = { };
+	unsigned int count[2];
+	unsigned long k = 0;
+	void __rcu *s[2];
+	int round;
+
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+
+	migrate_disable();
+	local_window_init(&w);
+	for (round = 0; round < 2; round++) {
+		local_drain();
+		local_window_arm(&w, !round);
+		local_commit(s, ++k);
+		count[0] = __rcu_txn_local_count();
+		rcu_barrier();
+		count[1] = __rcu_txn_local_count();
+
+		local_window_check(test, &w);
+		KUNIT_EXPECT_EQ(test, count[0], RCU_TXN_LOCAL_POOL);
+		KUNIT_EXPECT_EQ(test, count[1], RCU_TXN_LOCAL_POOL);
+		/* The task settled its own slots. */
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]),
+				    REUSE_V(0, k));
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]),
+				    REUSE_V(1, k));
+	}
+	local_window_exit(&w);
+	migrate_enable();
+
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(w.u[0]), REUSE_V(0, w.k));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(w.u[1]), REUSE_V(1, w.k));
+	expect_no_report(test, tainted, locks);
+}
+
+/*
+ * The window of rcu_txn_init_local().  The next handle of the task queues the
+ * settled descriptors in a batch.  The hardirq runs before call_rcu_hurry(),
+ * while the task holds its handle.
+ *
+ * To leave descriptors settled, the task first commits with interrupts
+ * disabled, so that no grace period ends.  Its first two descriptors go in a
+ * batch each, and the others stay settled.  rcu_barrier() then runs both
+ * callbacks.
+ *
+ * In the steal round, the batch of the handle holds all the pool but three
+ * descriptors.  A steal that left this batch alone would take back one
+ * descriptor.  Each later commit of the hardirq would then steal again.
+ */
+static void rcu_txn_test_local_window_take(struct kunit *test)
+{
+	bool tainted = test_taint(TAINT_WARN);
+	int locks = debug_locks;
+	struct local_window w = { };
+	unsigned long flags, k = 0;
+	unsigned int count[3];
+	struct rcu_txn txn;
+	void __rcu *s[2];
+	int round, i, n;
+
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+
+	migrate_disable();
+	local_window_init(&w);
+	for (round = 0; round < 2; round++) {
+		n = round ? 3 : RCU_TXN_LOCAL_POOL - 1;
+		local_drain();
+		local_irq_save(flags);
+		for (i = 0; i < n; i++)
+			local_commit(s, ++k);
+		local_irq_restore(flags);
+		rcu_barrier();
+
+		local_window_arm(&w, !round);
+		rcu_txn_init_local(&txn);
+		count[0] = __rcu_txn_local_count();
+		local_commit_open(&txn, s, ++k);
+		count[1] = __rcu_txn_local_count();
+		rcu_barrier();
+		count[2] = __rcu_txn_local_count();
+
+		local_window_check(test, &w);
+		/* The task held one descriptor. */
+		KUNIT_EXPECT_EQ(test, count[0], RCU_TXN_LOCAL_POOL - 1);
+		KUNIT_EXPECT_EQ(test, count[1], RCU_TXN_LOCAL_POOL);
+		KUNIT_EXPECT_EQ(test, count[2], RCU_TXN_LOCAL_POOL);
+		/* The task settled its own slots. */
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]),
+				    REUSE_V(0, k));
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]),
+				    REUSE_V(1, k));
+	}
+	local_window_exit(&w);
+	migrate_enable();
+
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(w.u[0]), REUSE_V(0, w.k));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(w.u[1]), REUSE_V(1, w.k));
+	expect_no_report(test, tainted, locks);
+}
+
+static long local_count_fn(void *unused)
+{
+	return __rcu_txn_local_count();
+}
+
+/*
+ * The pool of every online CPU holds RCU_TXN_LOCAL_POOL descriptors.  No
+ * handle is open, so each descriptor is free, settled or in a batch.
+ */
+static void rcu_txn_test_local_pool_size(struct kunit *test)
+{
+	int cpu;
+
+	cpus_read_lock();
+	for_each_online_cpu(cpu)
+		KUNIT_EXPECT_EQ_MSG(test,
+				    work_on_cpu(cpu, local_count_fn, NULL),
+				    RCU_TXN_LOCAL_POOL, "on CPU %d", cpu);
+	cpus_read_unlock();
+}
+
+/*
+ * Open one more local handle than the pool holds.  The last one warns, and
+ * its commit fails.  The others commit, and the pool gets every descriptor
+ * back.
+ *
+ * All these handles are open in the task context.  So with
+ * CONFIG_DEBUG_RCU_TXN, each handle that takes a descriptor warns too, except
+ * the first one.  That is RCU_TXN_LOCAL_POOL - 1 more warnings.
+ */
+static void rcu_txn_test_local_exhaust(struct kunit *test)
+{
+	static struct rcu_txn txns[RCU_TXN_LOCAL_POOL + 1];
+	static void __rcu *s[RCU_TXN_LOCAL_POOL + 1][2];
+	int count = preempt_count(), within, err[RCU_TXN_LOCAL_POOL + 1];
+	unsigned int in_flight, after, second = 0;
+	int i;
+
+	if (IS_ENABLED(CONFIG_DEBUG_RCU_TXN))
+		second = RCU_TXN_LOCAL_POOL - 1;
+	for (i = 0; i <= RCU_TXN_LOCAL_POOL; i++) {
+		RCU_INIT_POINTER(s[i][0], T(0));
+		RCU_INIT_POINTER(s[i][1], T(1));
+	}
+	migrate_disable();
+	kunit_warning_suppress(test) {
+		for (i = 0; i <= RCU_TXN_LOCAL_POOL; i++) {
+			rcu_txn_init_local(&txns[i]);
+			rcu_txn_record(&txns[i], &s[i][0], T(0), T(10), TAG);
+			rcu_txn_record(&txns[i], &s[i][1], T(1), T(11), TAG);
+		}
+		within = preempt_count();
+		in_flight = __rcu_txn_local_count();
+		for (i = RCU_TXN_LOCAL_POOL; i >= 0; i--)
+			err[i] = rcu_txn_commit(&txns[i]);
+		EXPECT_ONE_WARNING_AND(test, second);
+	}
+	after = __rcu_txn_local_count();
+	migrate_enable();
+
+	KUNIT_EXPECT_EQ(test, preempt_count(), count);
+	if (IS_ENABLED(CONFIG_PREEMPT_COUNT))
+		KUNIT_EXPECT_EQ(test, within, count + RCU_TXN_LOCAL_POOL + 1);
+	KUNIT_EXPECT_EQ(test, in_flight, 0);
+	KUNIT_EXPECT_EQ(test, after, RCU_TXN_LOCAL_POOL);
+	for (i = 0; i < RCU_TXN_LOCAL_POOL; i++) {
+		KUNIT_EXPECT_EQ(test, err[i], 0);
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[i][0]), T(10));
+	}
+	KUNIT_EXPECT_EQ(test, err[RCU_TXN_LOCAL_POOL], -ENOMEM);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[RCU_TXN_LOCAL_POOL][0]),
+			    T(0));
+}
+
+/*
+ * A steal takes back the settled descriptors and those of every batch.
+ *
+ * The task commits one local handle per descriptor of the pool, with
+ * interrupts disabled.  No grace period ends meanwhile.  So the first two
+ * descriptors go in a batch each, and the others stay settled.  The task then
+ * opens as many handles again.  The first one steals.  Every handle gets a
+ * descriptor only if that steal took the whole pool back.
+ *
+ * All these handles are open in the task context.  So with
+ * CONFIG_DEBUG_RCU_TXN, each round of handles gives RCU_TXN_LOCAL_POOL - 1
+ * warnings, as in rcu_txn_test_local_exhaust().  The two rounds give twice
+ * that.
+ */
+static void rcu_txn_test_local_steal_all(struct kunit *test)
+{
+	static struct rcu_txn txns[RCU_TXN_LOCAL_POOL];
+	unsigned int count, opened = 0, second = 0;
+	unsigned long flags, steals, k = 0;
+	void __rcu *s[2];
+	int i;
+
+	if (IS_ENABLED(CONFIG_DEBUG_RCU_TXN))
+		second = RCU_TXN_LOCAL_POOL - 1;
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+
+	migrate_disable();
+	local_drain();
+	kunit_warning_suppress(test) {
+		local_irq_save(flags);
+		for (i = 0; i < RCU_TXN_LOCAL_POOL; i++)
+			rcu_txn_init_local(&txns[i]);
+		for (i = 0; i < RCU_TXN_LOCAL_POOL; i++)
+			local_commit_open(&txns[i], s, ++k);
+		steals = __rcu_txn_local_steals();
+		for (i = 0; i < RCU_TXN_LOCAL_POOL; i++) {
+			rcu_txn_init_local(&txns[i]);
+			if (txns[i].desc)
+				opened++;
+		}
+		steals = __rcu_txn_local_steals() - steals;
+		for (i = 0; i < RCU_TXN_LOCAL_POOL; i++)
+			rcu_txn_cancel(&txns[i]);
+		local_irq_restore(flags);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 2 * second);
+	}
+	count = __rcu_txn_local_count();
+	migrate_enable();
+
+	KUNIT_EXPECT_EQ(test, opened, RCU_TXN_LOCAL_POOL);
+	KUNIT_EXPECT_EQ(test, steals, 1);
+	KUNIT_EXPECT_EQ(test, count, RCU_TXN_LOCAL_POOL);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]), REUSE_V(0, k));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]), REUSE_V(1, k));
+}
+
+/*
+ * Task, softirq and hardirq each hold a local handle on one CPU.  The task
+ * installs its proxies, starts a softirq hrtimer and spins.  The softirq
+ * handler takes a handle, starts a hardirq hrtimer and spins too.  The
+ * hardirq handler commits twice what the pool holds, so it steals.  It reads
+ * the slots of the task before and after.  Both reads must resolve to the old
+ * targets: a steal takes no descriptor that a handle holds.  The softirq
+ * handler commits next, then the task.
+ */
+struct local_nest {
+	struct hrtimer soft, hard;
+	void __rcu *s[2];	/* the task's, proxies installed */
+	void __rcu *u[2];	/* the softirq's */
+	void __rcu *h[2];	/* the hardirq's */
+	void *read[4];
+	bool proxy_seen;
+	bool soft_ctx, hard_ctx;
+	unsigned int hard_count;	/* pool count seen in hardirq */
+	int soft_fired, hard_fired;
+};
+
+static enum hrtimer_restart local_nest_hard_fn(struct hrtimer *timer)
+{
+	struct local_nest *n = container_of(timer, struct local_nest, hard);
+	unsigned long k;
+
+	n->hard_ctx = in_hardirq();
+	n->proxy_seen = rcu_txn_is_proxy(rcu_access_pointer(n->s[0]), TAG);
+	n->read[0] = read_slot(&n->s[0]);
+	n->read[1] = read_slot(&n->s[1]);
+	for (k = 1; k <= 2 * RCU_TXN_LOCAL_POOL; k++)
+		local_commit(n->h, k);
+	n->hard_count = __rcu_txn_local_count();
+	n->read[2] = read_slot(&n->s[0]);
+	n->read[3] = read_slot(&n->s[1]);
+	/* Pairs with the load-acquire of local_nest_soft_fn(). */
+	smp_store_release(&n->hard_fired, 1);
+	return HRTIMER_NORESTART;
+}
+
+static enum hrtimer_restart local_nest_soft_fn(struct hrtimer *timer)
+{
+	struct local_nest *n = container_of(timer, struct local_nest, soft);
+	struct rcu_txn txn;
+	u64 start;
+
+	n->soft_ctx = in_serving_softirq() && !in_hardirq();
+	rcu_txn_init_local(&txn);
+	rcu_txn_record(&txn, &n->u[0], REUSE_V(0, 0), REUSE_V(0, 1), TAG);
+	rcu_txn_record(&txn, &n->u[1], REUSE_V(1, 0), REUSE_V(1, 1), TAG);
+	hrtimer_start(&n->hard, ns_to_ktime(100 * NSEC_PER_USEC),
+		      HRTIMER_MODE_REL_PINNED_HARD);
+	start = local_clock();
+	/* Pairs with the store-release of local_nest_hard_fn(). */
+	while (!smp_load_acquire(&n->hard_fired) &&
+	       local_clock() - start < NSEC_PER_SEC)
+		cpu_relax();
+	rcu_txn_commit(&txn);
+	/* Pairs with the load-acquire of rcu_txn_test_local_nest(). */
+	smp_store_release(&n->soft_fired, 1);
+	return HRTIMER_NORESTART;
+}
+
+static void rcu_txn_test_local_nest(struct kunit *test)
+{
+	bool tainted = test_taint(TAINT_WARN);
+	int locks = debug_locks;
+	static struct local_nest n;
+	struct rcu_txn txn;
+	unsigned int count;
+	u64 start;
+	int i;
+
+	if (IS_ENABLED(CONFIG_PREEMPT_RT))
+		kunit_skip(test, "softirq hrtimers run in a thread on PREEMPT_RT");
+	memset(&n, 0, sizeof(n));
+	RCU_INIT_POINTER(n.s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(n.s[1], REUSE_V(1, 0));
+	RCU_INIT_POINTER(n.u[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(n.u[1], REUSE_V(1, 0));
+	RCU_INIT_POINTER(n.h[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(n.h[1], REUSE_V(1, 0));
+	hrtimer_setup(&n.soft, local_nest_soft_fn, CLOCK_MONOTONIC,
+		      HRTIMER_MODE_REL_PINNED_SOFT);
+	hrtimer_setup(&n.hard, local_nest_hard_fn, CLOCK_MONOTONIC,
+		      HRTIMER_MODE_REL_PINNED_HARD);
+
+	migrate_disable();
+	rcu_txn_init_local(&txn);
+	rcu_txn_record(&txn, &n.s[0], REUSE_V(0, 0), REUSE_V(0, 1), TAG);
+	rcu_txn_record(&txn, &n.s[1], REUSE_V(1, 0), REUSE_V(1, 1), TAG);
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_install(&txn.desc->group, &txn.records[i]);
+	hrtimer_start(&n.soft, ns_to_ktime(100 * NSEC_PER_USEC),
+		      HRTIMER_MODE_REL_PINNED_SOFT);
+	start = local_clock();
+	/* Pairs with the store-release of local_nest_soft_fn(). */
+	while (!smp_load_acquire(&n.soft_fired) &&
+	       local_clock() - start < 2 * NSEC_PER_SEC)
+		cpu_relax();
+	__rcu_txn_group_commit(&txn.desc->group);
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_settle(&txn.records[i]);
+	__rcu_txn_local_retire(txn.desc);
+	__rcu_txn_done(&txn);
+	hrtimer_cancel(&n.soft);
+	hrtimer_cancel(&n.hard);
+	count = __rcu_txn_local_count();
+	migrate_enable();
+
+	KUNIT_ASSERT_EQ(test, n.soft_fired, 1);
+	KUNIT_ASSERT_EQ(test, n.hard_fired, 1);
+	KUNIT_EXPECT_TRUE(test, n.soft_ctx);
+	KUNIT_EXPECT_TRUE(test, n.hard_ctx);
+	KUNIT_EXPECT_TRUE(test, n.proxy_seen);
+	/* Task and softirq each hold one: the hardirq saw the others. */
+	KUNIT_EXPECT_EQ(test, n.hard_count, RCU_TXN_LOCAL_POOL - 2);
+	KUNIT_EXPECT_PTR_EQ(test, n.read[0], REUSE_V(0, 0));
+	KUNIT_EXPECT_PTR_EQ(test, n.read[1], REUSE_V(1, 0));
+	KUNIT_EXPECT_PTR_EQ(test, n.read[2], REUSE_V(0, 0));
+	KUNIT_EXPECT_PTR_EQ(test, n.read[3], REUSE_V(1, 0));
+	KUNIT_EXPECT_EQ(test, count, RCU_TXN_LOCAL_POOL);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(n.s[0]), REUSE_V(0, 1));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(n.u[1]), REUSE_V(1, 1));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(n.h[0]),
+			    REUSE_V(0, 2 * RCU_TXN_LOCAL_POOL));
+	expect_no_report(test, tainted, locks);
+}
+
+/*
+ * A steal in hardirq context must not land within a wait of the task for the
+ * resolve sections, on the same CPU.  It would spin for ever: the wait that
+ * it interrupted cannot end.  Both waits disable interrupts, so a steal lands
+ * between two waits of the task, never within one.
+ *
+ * The task waits for the resolve sections, again and again.  Meanwhile, a
+ * kthread on another CPU sends it IPIs, as in rcu_txn_test_local_irq_storm().
+ * Each IPI commits more than a pool's worth, so that it steals.  The steal
+ * waits for the resolve sections too.
+ *
+ * The sender is paced: it sends one IPI for each wait that the task
+ * completed.  Without pacing, the IPIs can take all the time of the CPU in a
+ * slow build, such as one with KASAN.  The task then makes no progress.
+ */
+static void local_steal_ipi_fn(void *arg)
+{
+	struct local_ipi *li = arg;
+	int i;
+
+	for (i = 0; i < RCU_TXN_LOCAL_POOL + 1; i++)
+		local_commit(li->u, ++li->k);
+	/* Pairs with the load-acquire of local_ipi_sender_fn(). */
+	smp_store_release(&li->runs, li->runs + 1);
+}
+
+static void rcu_txn_test_local_wait_irq(struct kunit *test)
+{
+	bool tainted = test_taint(TAINT_WARN);
+	int locks = debug_locks;
+	static struct local_ipi li;
+	unsigned long steals, syncs = 0;
+	unsigned int cpu, count;
+	u64 start;
+
+	memset(&li, 0, sizeof(li));
+	RCU_INIT_POINTER(li.u[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(li.u[1], REUSE_V(1, 0));
+	INIT_CSD(&li.csd, local_steal_ipi_fn, &li);
+	li.paced = true;
+
+	migrate_disable();
+	li.target = smp_processor_id();
+	cpu = cpumask_any_but(cpu_online_mask, li.target);
+	if (cpu >= nr_cpu_ids) {
+		migrate_enable();
+		kunit_skip(test, "needs two CPUs online");
+	}
+	li.task = kthread_create(local_ipi_sender_fn, &li, "rcu_txn_ipi");
+	if (IS_ERR(li.task)) {
+		migrate_enable();
+		KUNIT_FAIL(test, "cannot create the kthread");
+		return;
+	}
+	kthread_bind(li.task, cpu);
+	steals = __rcu_txn_local_steals();
+	wake_up_process(li.task);
+	start = local_clock();
+	while (READ_ONCE(li.runs) < 20000 &&
+	       local_clock() - start < IPI_TIMEOUT_NS) {
+		__rcu_txn_synchronize_resolve();
+		WRITE_ONCE(li.waits, ++syncs);
+		cond_resched();
+	}
+	WRITE_ONCE(li.stop, 1);
+	kthread_stop(li.task);
+	steals = __rcu_txn_local_steals() - steals;
+	count = __rcu_txn_local_count();
+	migrate_enable();
+
+	kunit_info(test, "%lu waits, %lu IPIs, %lu steals\n",
+		   syncs, li.runs, steals);
+	KUNIT_EXPECT_GT(test, syncs, 0);
+	KUNIT_EXPECT_GT(test, steals, 0);
+	KUNIT_EXPECT_EQ(test, count, RCU_TXN_LOCAL_POOL);
+	expect_no_report(test, tainted, locks);
+}
+
+#ifdef CONFIG_X86_LOCAL_APIC
+/*
+ * Readers in NMI, in four phases:
+ *
+ * - Phase 1: every CPU reads from NMI two slots that hold installed proxies,
+ *   before the flip.  They resolve to the old values.
+ * - Phase 2: still before the flip, an NMI reader nests in a resolve section
+ *   of its CPU.  It resolves to the old values too.
+ * - Phase 3: as phase 1, after the flip.  They resolve to the new values.
+ * - Phase 4: NMIs read the slots that their own CPU commits, in a burst of
+ *   local transactions.  They land in commits and in the busy-wait of steals.
+ *   Each slot's values must never go backwards.
+ */
+struct nmi_read {
+	void __rcu *s[2];
+	void __rcu *u[2];
+	int armed;		/* 1: read s[] once per NMI; 2: read u[] */
+	atomic_t hits;
+	void *seen[NR_CPUS][2];
+	bool not_nmi;
+	unsigned long last[2];	/* phase 4: last round seen per slot */
+	unsigned long reads, proxies, violations;
+	int target, stop;
+};
+
+static struct nmi_read pn;
+
+static int nmi_read_handler(unsigned int cmd, struct pt_regs *regs)
+{
+	int armed = READ_ONCE(pn.armed);
+	int cpu = smp_processor_id();
+	int i;
+
+	if (!armed)
+		return NMI_DONE;
+	if (!in_nmi())
+		pn.not_nmi = true;
+	if (armed == 1) {
+		for (i = 0; i < 2; i++)
+			pn.seen[cpu][i] = read_slot(&pn.s[i]);
+		atomic_inc(&pn.hits);
+		return NMI_HANDLED;
+	}
+	if (cpu != pn.target)
+		return NMI_HANDLED;
+	for (i = 0; i < 2; i++) {
+		unsigned long n;
+		void *v, *t;
+
+		rcu_read_lock();
+		v = rcu_dereference(pn.u[i]);
+		if (rcu_txn_is_proxy(v, TAG))
+			pn.proxies++;
+		t = rcu_txn_resolve(&pn.u[i], v, TAG);
+		rcu_read_unlock();
+		n = ((unsigned long)t >> 8) - 1;
+		if ((n & 1) != i || n / 2 < pn.last[i])
+			pn.violations++;
+		else
+			pn.last[i] = n / 2;
+		pn.reads++;
+	}
+	atomic_inc(&pn.hits);
+	return NMI_HANDLED;
+}
+
+static bool nmi_read_all(int want)
+{
+	u64 start = local_clock();
+
+	atomic_set(&pn.hits, 0);
+	__apic_send_IPI_mask(cpu_online_mask, NMI_VECTOR);
+	while (atomic_read(&pn.hits) < want &&
+	       local_clock() - start < NSEC_PER_SEC)
+		cpu_relax();
+	return atomic_read(&pn.hits) >= want;
+}
+
+static int nmi_read_sender_fn(void *arg)
+{
+	while (!READ_ONCE(pn.stop)) {
+		__apic_send_IPI_mask(cpumask_of(pn.target), NMI_VECTOR);
+		udelay(2);
+	}
+	park_until_stopped();
+	return 0;
+}
+
+static void rcu_txn_test_nmi_reader(struct kunit *test)
+{
+	bool tainted = test_taint(TAINT_WARN);
+	int locks = debug_locks;
+	struct task_struct *task;
+	unsigned long flags, k = 0, steals;
+	bool ok[3], old_ok = true, new_ok = true;
+	void *nested[2];
+	struct rcu_txn txn;
+	unsigned int cpu, other, count;
+	int i, idx, online;
+
+	/* Phase 4 sends its NMIs from another CPU. */
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "needs two CPUs online");
+	memset(&pn, 0, sizeof(pn));
+	RCU_INIT_POINTER(pn.s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(pn.s[1], REUSE_V(1, 0));
+	RCU_INIT_POINTER(pn.u[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(pn.u[1], REUSE_V(1, 0));
+	KUNIT_ASSERT_EQ(test, 0, register_nmi_handler(NMI_LOCAL,
+			nmi_read_handler, NMI_FLAG_FIRST, "rcu_txn_kunit"));
+
+	cpus_read_lock();
+	migrate_disable();
+	online = num_online_cpus();
+	pn.target = smp_processor_id();
+	other = cpumask_any_but(cpu_online_mask, pn.target);
+
+	rcu_txn_init_local(&txn);
+	rcu_txn_record(&txn, &pn.s[0], REUSE_V(0, 0), REUSE_V(0, 1), TAG);
+	rcu_txn_record(&txn, &pn.s[1], REUSE_V(1, 0), REUSE_V(1, 1), TAG);
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_install(&txn.desc->group, &txn.records[i]);
+	WRITE_ONCE(pn.armed, 1);
+	/* Phase 1: old everywhere. */
+	ok[0] = nmi_read_all(online);
+	for_each_online_cpu(cpu)
+		if (pn.seen[cpu][0] != REUSE_V(0, 0) ||
+		    pn.seen[cpu][1] != REUSE_V(1, 0))
+			old_ok = false;
+	/* Phase 2: nest an NMI reader in a section of this CPU. */
+	local_irq_save(flags);
+	idx = __rcu_txn_resolve_enter();
+	atomic_set(&pn.hits, 0);
+	__apic_send_IPI_mask(cpumask_of(pn.target), NMI_VECTOR);
+	for (i = 0; i < 1000000 && !atomic_read(&pn.hits); i++)
+		cpu_relax();
+	ok[2] = atomic_read(&pn.hits) > 0;
+	nested[0] = pn.seen[pn.target][0];
+	nested[1] = pn.seen[pn.target][1];
+	__rcu_txn_resolve_exit(idx);
+	local_irq_restore(flags);
+	/* Phase 3: new everywhere. */
+	__rcu_txn_group_commit(&txn.desc->group);
+	ok[1] = nmi_read_all(online);
+	for_each_online_cpu(cpu)
+		if (pn.seen[cpu][0] != REUSE_V(0, 1) ||
+		    pn.seen[cpu][1] != REUSE_V(1, 1))
+			new_ok = false;
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_settle(&txn.records[i]);
+	__rcu_txn_local_retire(txn.desc);
+	__rcu_txn_done(&txn);
+
+	/* Phase 4: NMIs against a burst of local commits on this CPU. */
+	steals = __rcu_txn_local_steals();
+	if (other < nr_cpu_ids) {
+		task = kthread_create(nmi_read_sender_fn, NULL, "rcu_txn_nmi");
+		if (!IS_ERR(task)) {
+			kthread_bind(task, other);
+			WRITE_ONCE(pn.armed, 2);
+			wake_up_process(task);
+			while (k < 200000) {
+				struct rcu_txn t2;
+
+				/* Commit round k of both slots. */
+				k++;
+				rcu_txn_init_local(&t2);
+				for (i = 0; i < 2; i++)
+					rcu_txn_record(&t2, &pn.u[i],
+						       REUSE_V(i, k - 1),
+						       REUSE_V(i, k), TAG);
+				rcu_txn_commit(&t2);
+			}
+			WRITE_ONCE(pn.stop, 1);
+			kthread_stop(task);
+		}
+	}
+	steals = __rcu_txn_local_steals() - steals;
+	count = __rcu_txn_local_count();
+	WRITE_ONCE(pn.armed, 0);
+	migrate_enable();
+	cpus_read_unlock();
+	unregister_nmi_handler(NMI_LOCAL, "rcu_txn_kunit");
+
+	kunit_info(test, "phase 4: %lu commits, %lu NMI reads, %lu through a proxy, %lu steals\n",
+		   k, pn.reads, pn.proxies, steals);
+	KUNIT_EXPECT_TRUE(test, ok[0]);
+	KUNIT_EXPECT_TRUE(test, ok[1]);
+	KUNIT_EXPECT_TRUE(test, ok[2]);
+	KUNIT_EXPECT_FALSE(test, pn.not_nmi);
+	KUNIT_EXPECT_TRUE(test, old_ok);
+	KUNIT_EXPECT_TRUE(test, new_ok);
+	KUNIT_EXPECT_PTR_EQ(test, nested[0], REUSE_V(0, 0));
+	KUNIT_EXPECT_PTR_EQ(test, nested[1], REUSE_V(1, 0));
+	KUNIT_EXPECT_EQ(test, pn.violations, 0);
+	KUNIT_EXPECT_GT(test, pn.reads, 0);
+	KUNIT_EXPECT_GT(test, steals, 0);
+	KUNIT_EXPECT_EQ(test, count, RCU_TXN_LOCAL_POOL);
+	expect_no_report(test, tainted, locks);
+}
+#else
+static void rcu_txn_test_nmi_reader(struct kunit *test)
+{
+	kunit_skip(test, "needs x86 local APIC");
+}
+#endif
+
 static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_single_record),
 	KUNIT_CASE(rcu_txn_test_multi_record),
@@ -2090,6 +3537,18 @@ static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_local_steal_waits),
 	KUNIT_CASE_SLOW(rcu_txn_test_local_reuse),
 	KUNIT_CASE(rcu_txn_test_local_atomic),
+	KUNIT_CASE(rcu_txn_test_local_steal_waits_all),
+	KUNIT_CASE_SLOW(rcu_txn_test_local_concurrent),
+	KUNIT_CASE(rcu_txn_test_local_irq),
+	KUNIT_CASE_SLOW(rcu_txn_test_local_irq_storm),
+	KUNIT_CASE(rcu_txn_test_local_window_retire),
+	KUNIT_CASE(rcu_txn_test_local_window_take),
+	KUNIT_CASE(rcu_txn_test_local_pool_size),
+	KUNIT_CASE(rcu_txn_test_local_exhaust),
+	KUNIT_CASE(rcu_txn_test_local_steal_all),
+	KUNIT_CASE(rcu_txn_test_local_nest),
+	KUNIT_CASE(rcu_txn_test_local_wait_irq),
+	KUNIT_CASE(rcu_txn_test_nmi_reader),
 	{}
 };
 
-- 
2.47.3

