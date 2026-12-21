Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864918;
	b=y9aKNY1D63CK35auzHvqD45qUzJqDRSv9oY2EW8TatRMzC316L3aNBB/nBikNXPV/3Il
	 4Pkq3hVngeHDjXZN23zSKJm1SYGqS7HP7lFXspJSUwwXU2fqoYLGCtcY05rYvXxazEJ1b
	 xv5xHYNyuz0wDe4sBx69TSaIAYCPulLXx5/PwKZTvnz32DN7qwnWtvNj8Ls7tt/cogf0S
	 q93dchCEeR8QhYkqK3XOKerfa6cRmqUEKJlcRrFUy9bJbeCBcPgVZaIkdIxeV6ssxtdWF
	 aeF/3flixjk0oTTnhgOOclswOUYH0N4smfqhYlD86Vb9/3gg3eSH/gXqKWnVMdYj2wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4eMBaDMZyQEOd9/IEvTdyhaWznE5HInT559qyaqaeBg=;
	b=dsKeKxZP/4F5apkEMoY616p6QzN874qhOtqJHLlH2DUeFq5GpmxzxRnldqZGhAA6kXjU
	 vOYnPSlRJX+d03GkUOTMVOA2zEDuu0ktnyXO2QpggY6IQ2aOkmr02SM2jK2C0OpOKT2DD
	 JCTD18SgT797oLC+mVImy1xd4akezdSzbQdmysAsZfKzPTEnEQ7pcbH9K39x56u6okbim
	 KSlllWKnk3nRaMVKJ1b8ZiIVg8FIO7hmk4sDrHxdJkOH42JbY8wue9mo9mp9mS30zwOXA
	 ihzP5Yio3tSOOpFTCDfyjtz3LIIr27eM2QXQG/UJQ1as3zufhBOjUBf7bLvaQYrgtQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJYYQrPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A3B606A31A
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 14:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cJYYQrPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 436D51F000D9;
	Mon, 21 Dec 2026 14:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797864917;
	bh=4eMBaDMZyQEOd9/IEvTdyhaWznE5HInT559qyaqaeBg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cJYYQrPB0PX/iA7GFLuy0l4i1NqH8tFWHYCcNaR4a/Xm2zYqZpMLfLiojRgq68Z6c
	 7TR5csUVid6FwXxDfO+bNtusLhsu9ZwGh7AFZqRVPoLTjMVTsP/xUTqA/dt17pocef
	 3aGmIzhkejSnjlu2TRk2QVXtH1g5WfQWLWQu1uvqr7GTRPlVdrrU0gY9NX6H3FQH6v
	 XM+2aJl9LQSErt1fdCIB0WfxWjEsh0j5KbLKbAQGMKxheTey5KP11ORmJE8OmgfaGy
	 t+4NMyxxjBm91/YPOZHUQuZRYAvOTIY2s5tK/Ny+djLRQxWIKMYjXIMas89YiQ+V6Z
	 5aDGIA/KcE48A==
From: Puranjay Mohan <puranjay@kernel.org>
To: rcu@vger.kernel.org,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Joel Fernandes <jfern@kernel.org>
Cc: Puranjay Mohan <puranjay@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Joel Fernandes <joelagnelf@nvidia.com>
Subject: [PATCH 1/2] rcu: Stage deferred callbacks through separate entries with debug objects
Date: Mon, 21 Dec 2026 06:54:40 -0800
Message-ID: <20261221145459.1796926-2-puranjay@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261221145459.1796926-1-puranjay@kernel.org>
References: <20261221145459.1796926-1-puranjay@kernel.org>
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

call_rcu() with interrupts disabled stages the callback on an llist that
uses the rcu_head itself as the node, and checks for a duplicate only
when the irq_work re-issues it.  A double call_rcu() therefore rewrites
->next before CONFIG_DEBUG_OBJECTS_RCU_HEAD can see it.  If the first
registration is still staged, the llist loops back and drops the
callbacks staged after it.  If it is already queued, the second one
truncates ->cblist, or Tiny RCU's callback list.  Valid callbacks are
silently lost, Tree RCU then trips over the list lengths:

  WARNING: kernel/rcu/tree.c:2712 at rcu_core+0x12b0/0x1904, CPU#1: swapper/1/0

and Tiny RCU calls a NULL callback:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  epc : 0x0
   ra : rcu_process_callbacks+0xee/0x18e

The check cannot move to registration: debug objects takes raw spinlocks
and may allocate, which is unsafe from NMI and from instrumentation that
calls call_rcu() while debug objects holds its locks, both of which the
deferral exists for.

So with debug objects, stage callbacks through separate entries and
leave the rcu_head alone, except for ->func, which is still written at
registration for rcu_head_after_call_rcu().  Entries come from a small
per-CPU reserve claimed with atomic bitops, which works in any context
on every architecture, and then from kmalloc_nolock(), which fails on
architectures without cmpxchg-double and in UP or PREEMPT_RT NMI.  If
both fail, staging falls back to the rcu_head, and catching a duplicate
there is best effort, as before.

Without an irq_work interrupt, as on riscv UP, Tiny RCU drains at the
next tick, by which time the original may have been invoked and the
duplicate looks like a new callback, so drain before invoking callbacks.
And as ->func may now hold the duplicate's function, make Tiny RCU leak
a duplicate the way Tree RCU does instead of invoking the original.

Fixes: af78eca13b03 ("rcu: Make call_rcu() safe to call from any context")
Fixes: 0ed912d346fd ("rcu: Make Tiny call_rcu() safe to call from any context")
Reported-by: Joel Fernandes <joelagnelf@nvidia.com>
Closes: https://lore.kernel.org/rcu/20261104144408.GA250870@joelbox/
Suggested-by: Joel Fernandes <joelagnelf@nvidia.com>
Signed-off-by: Puranjay Mohan <puranjay@kernel.org>
---
 kernel/rcu/rcu.h  | 57 +++++++++++++++++++++++++++++++++++++++++++++++
 kernel/rcu/tiny.c | 32 +++++++++++++++++++++++++-
 kernel/rcu/tree.c | 25 ++++++++++++++++++---
 kernel/rcu/tree.h |  1 +
 4 files changed, 111 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/rcu.h b/kernel/rcu/rcu.h
index c01423985e3ba..2db44fa9306aa 100644
--- a/kernel/rcu/rcu.h
+++ b/kernel/rcu/rcu.h
@@ -10,6 +10,8 @@
 #ifndef __LINUX_RCU_H
 #define __LINUX_RCU_H
 
+#include <linux/bitops.h>
+#include <linux/llist.h>
 #include <linux/slab.h>
 #include <trace/events/rcu.h>
 
@@ -577,6 +579,61 @@ static inline bool should_rcu_defer(void)
 	       rcu_scheduler_active != RCU_SCHEDULER_INACTIVE;
 }
 
+/*
+ * Staging a deferred callback through its own rcu_head overwrites ->next, so
+ * a duplicate would corrupt the list it is already on before the drain gets
+ * to check it.  With debug objects, stage through separate entries instead:
+ * from a small reserve usable in any context, then from kmalloc_nolock().
+ * If both fail, the caller falls back to staging the rcu_head itself.
+ */
+#define RCU_DEFER_POOL_SIZE 64
+
+struct rcu_defer_entry {
+	struct llist_node node;
+	struct rcu_head *head;
+};
+
+struct rcu_defer_pool {
+#ifdef CONFIG_DEBUG_OBJECTS_RCU_HEAD
+	DECLARE_BITMAP(used, RCU_DEFER_POOL_SIZE);
+	struct rcu_defer_entry entries[RCU_DEFER_POOL_SIZE];
+#endif
+};
+
+static inline struct rcu_defer_entry *
+rcu_defer_entry_alloc(struct rcu_defer_pool *pool, struct rcu_head *head)
+{
+#ifdef CONFIG_DEBUG_OBJECTS_RCU_HEAD
+	struct rcu_defer_entry *entry;
+	unsigned int i;
+
+	do {
+		i = find_first_zero_bit(pool->used, RCU_DEFER_POOL_SIZE);
+	} while (i < RCU_DEFER_POOL_SIZE && test_and_set_bit_lock(i, pool->used));
+
+	if (i < RCU_DEFER_POOL_SIZE)
+		entry = &pool->entries[i];
+	else
+		entry = kmalloc_nolock(sizeof(*entry), 0, NUMA_NO_NODE);
+	if (entry)
+		entry->head = head;
+	return entry;
+#else
+	return NULL;
+#endif
+}
+
+static inline void rcu_defer_entry_free(struct rcu_defer_pool *pool,
+					struct rcu_defer_entry *entry)
+{
+#ifdef CONFIG_DEBUG_OBJECTS_RCU_HEAD
+	if (entry >= pool->entries && entry < pool->entries + RCU_DEFER_POOL_SIZE)
+		clear_bit_unlock(entry - pool->entries, pool->used);
+	else
+		kfree_nolock(entry);
+#endif
+}
+
 /* Drain an outgoing CPU's deferred SRCU callbacks; see rcutree_migrate_callbacks(). */
 void srcu_offline_drain(int cpu);
 
diff --git a/kernel/rcu/tiny.c b/kernel/rcu/tiny.c
index ef0b0474f207d..76824d48afe0c 100644
--- a/kernel/rcu/tiny.c
+++ b/kernel/rcu/tiny.c
@@ -53,9 +53,13 @@ static struct rcu_ctrlblk rcu_ctrlblk = {
  */
 static void rcu_defer_drain(struct irq_work *iw);
 static LLIST_HEAD(rcu_defer_list);
+static LLIST_HEAD(rcu_defer_entry_list);
+static struct rcu_defer_pool rcu_defer_pool;
 static struct irq_work rcu_defer_iw = IRQ_WORK_INIT_HARD(rcu_defer_drain);
 static bool rcu_defer_draining;
 
+static void rcu_leak_callback(struct rcu_head *head) { }
+
 /*
  * Also called by __rcu_defer_drain() to re-issue a deferred callback, so it
  * must not re-check the deferral condition.
@@ -70,6 +74,8 @@ static void rcu_do_enqueue(struct rcu_head *head, rcu_callback_t func)
 			pr_err("%s(): Double-freed CB %p->%pS()!!!  ", __func__, head, head->func);
 			mem_dump_obj(head);
 		}
+		/* As in Tree RCU, so the duplicate's function is never invoked. */
+		WRITE_ONCE(head->func, rcu_leak_callback);
 		return;
 	}
 
@@ -108,6 +114,14 @@ static void __rcu_defer_drain(void)
 		rcu_do_enqueue(head, head->func);
 		drained = true;
 	}
+	llist_for_each_safe(node, next, llist_del_all(&rcu_defer_entry_list)) {
+		struct rcu_defer_entry *entry;
+
+		entry = llist_entry(node, struct rcu_defer_entry, node);
+		rcu_do_enqueue(entry->head, entry->head->func);
+		rcu_defer_entry_free(&rcu_defer_pool, entry);
+		drained = true;
+	}
 	local_irq_restore(flags);
 
 	if (drained)
@@ -124,13 +138,22 @@ static void rcu_defer_drain(struct irq_work *iw)
 
 static void call_rcu_defer(struct rcu_head *head, rcu_callback_t func)
 {
+	struct rcu_defer_entry *entry;
+
 	/* A re-entrant call_rcu() during the drain would livelock it; drop it. */
 	if (READ_ONCE(rcu_defer_draining) && !in_nmi()) {
 		WARN_ONCE(IS_ENABLED(CONFIG_PROVE_RCU),
 			  "call_rcu() re-entered during callback drain; leaking callback\n");
 		return;
 	}
-	head->func = func;
+	/* Written now for rcu_head_after_call_rcu(). */
+	WRITE_ONCE(head->func, func);
+	entry = rcu_defer_entry_alloc(&rcu_defer_pool, head);
+	if (entry) {
+		if (llist_add(&entry->node, &rcu_defer_entry_list))
+			irq_work_queue(&rcu_defer_iw);
+		return;
+	}
 	if (llist_add((struct llist_node *)head, &rcu_defer_list))
 		irq_work_queue(&rcu_defer_iw);
 }
@@ -196,6 +219,13 @@ static __latent_entropy void rcu_process_callbacks(void)
 	struct rcu_head *next, *list;
 	unsigned long flags;
 
+	/*
+	 * Without an irq_work interrupt the drain waits for the next tick.
+	 * Check deferred duplicates before their originals are invoked.
+	 */
+	if (IS_ENABLED(CONFIG_DEBUG_OBJECTS_RCU_HEAD))
+		__rcu_defer_drain();
+
 	/* Move the ready-to-invoke callbacks to a local list. */
 	local_irq_save(flags);
 	if (rcu_ctrlblk.donetail == &rcu_ctrlblk.rcucblist) {
diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
index a8ede50dbeff0..945bd42382f34 100644
--- a/kernel/rcu/tree.c
+++ b/kernel/rcu/tree.c
@@ -3208,6 +3208,8 @@ static void rcu_do_enqueue(struct rcu_head *head, rcu_callback_t func, bool lazy
 	local_irq_restore(flags);
 }
 
+static DEFINE_PER_CPU(struct rcu_defer_pool, rcu_defer_pool);
+
 /*
  * Re-issue deferred callbacks straight to the enqueue so they cannot defer
  * again.  ->defer_lock serializes the drainers: this CPU's irq_work,
@@ -3229,6 +3231,13 @@ static void __rcu_defer_drain(struct rcu_data *rdp)
 		head->next = NULL;
 		rcu_do_enqueue(head, head->func, false);
 	}
+	llist_for_each_safe(node, next, llist_del_all(&rdp->defer_entry_head)) {
+		struct rcu_defer_entry *entry;
+
+		entry = llist_entry(node, struct rcu_defer_entry, node);
+		rcu_do_enqueue(entry->head, entry->head->func, false);
+		rcu_defer_entry_free(per_cpu_ptr(&rcu_defer_pool, rdp->cpu), entry);
+	}
 	raw_spin_unlock_irqrestore(&rdp->defer_lock, flags);
 }
 
@@ -3254,6 +3263,7 @@ static void rcu_defer_drain(struct irq_work *iw)
 static void call_rcu_defer(struct rcu_head *head, rcu_callback_t func)
 {
 	struct rcu_data *rdp = this_cpu_ptr(&rcu_data);
+	struct rcu_defer_entry *entry;
 
 	/*
 	 * Instrumentation on the enqueue path can re-enter here from inside the
@@ -3265,7 +3275,14 @@ static void call_rcu_defer(struct rcu_head *head, rcu_callback_t func)
 			  "call_rcu() re-entered during callback drain; leaking callback\n");
 		return;
 	}
-	head->func = func;
+	/* Written now for rcu_head_after_call_rcu(). */
+	WRITE_ONCE(head->func, func);
+	entry = rcu_defer_entry_alloc(this_cpu_ptr(&rcu_defer_pool), head);
+	if (entry) {
+		if (llist_add(&entry->node, &rdp->defer_entry_head))
+			irq_work_queue(&rdp->defer_work);
+		return;
+	}
 	if (llist_add((struct llist_node *)head, &rdp->defer_head))
 		irq_work_queue(&rdp->defer_work);
 }
@@ -4345,6 +4362,7 @@ rcu_boot_init_percpu_data(int cpu)
 	rdp->last_sched_clock = jiffies;
 	rdp->cpu = cpu;
 	init_llist_head(&rdp->defer_head);
+	init_llist_head(&rdp->defer_entry_head);
 	raw_spin_lock_init(&rdp->defer_lock);
 	rdp->defer_work = IRQ_WORK_INIT_HARD(rcu_defer_drain);
 	rcu_boot_init_nocb_percpu_data(rdp);
@@ -4646,8 +4664,9 @@ void rcutree_migrate_callbacks(int cpu)
 
 	/*
 	 * Callbacks deferred past the point the outgoing CPU's irq_work can run
-	 * sit on ->defer_head, which the ->cblist migration below does not
-	 * cover.  Drain them here, before the early returns.
+	 * sit on ->defer_head and ->defer_entry_head, which the ->cblist
+	 * migration below does not cover.  Drain them here, before the early
+	 * returns.
 	 */
 	__rcu_defer_drain(rdp);
 	/* Likewise for the outgoing CPU's deferred call_srcu() callbacks. */
diff --git a/kernel/rcu/tree.h b/kernel/rcu/tree.h
index b7cac7a13b4f2..6d905d8653be0 100644
--- a/kernel/rcu/tree.h
+++ b/kernel/rcu/tree.h
@@ -231,6 +231,7 @@ struct rcu_data {
 
 	/* Deferral of an NMI/reentrant call_rcu(); see __call_rcu_common(). */
 	struct llist_head defer_head;
+	struct llist_head defer_entry_head;
 	struct irq_work defer_work;
 	raw_spinlock_t defer_lock;
 	bool defer_draining;
-- 
2.53.1-Meta

