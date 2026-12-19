Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695561;
	b=WiqwN0LoAc1888Tu2pGSuQH9yjxG1mfELiQV5i1SOSywt7wONAdNX3gURI2bvcCjfku5
	 P9NXkZyr15kymdCJPtU4SFasetbARdL1UqEEImF/xACDuqE9avlJhJayeDVBnGWsaQSIo
	 N6cZ9cqVLmlBZKs+5NTGL1Y5DPIjeQVCF9S54oUfbWJjA/+KIbgcHGLPVyyblDTLZGGm0
	 MdRiFGsuLbHIKZV2Di7CeSkfLr6SSpCY7ukGrXJWdUPIF1uFzzgO7Z9yYwD5HrKVGUV5Y
	 vBrVncvxASgL10qlonthExrkyspqzpE2HwOYntuWcVUnDhYADiEsWmT0JScYdBOyYjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695561;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AX0QQngadSpEBhtTAabRLxgsmPdMr5GdYxg74y7giQU=;
	b=uI+G0TyzpmlqqvfalRaY+DGp1lRmu6RuMxZeL57U8GCj0LI2EW0CQMZhxRXUnSGeAw4k
	 AcI+YTmTROrbytTiK9VGoU5Il3I821GYRPWmZbwwgP4NZfUutgxDlB8b9chsvNyuoKmB6
	 K5hv+5TAJ8yrf2q0aG8lEOKbsImm5kr1PWXrWGQ0PxpDVbuZSNf3QwIN/x5V+dQo4vfYz
	 wyvq26ydcuM/VUOKc2N3Lf3z6fSKFdXKBjLz7QNq/vePNMbHShu2/nH3rxuPHpT81jyQy
	 Oy7ji+VYpA2Y0iGyiqAGM8Nb5uUjVpMeHJrhQkkQPpqBDA3Hx5oCRfrMxB14EurC5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vgSGUk2N;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66896606A6A5;
	Sat, 19 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66896606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=vgSGUk2N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695553;
	bh=AX0QQngadSpEBhtTAabRLxgsmPdMr5GdYxg74y7giQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=vgSGUk2NL0k45qc2HaDs1QlX2R+VrwWckYTCEnuma3PYXMAfBnRZLYb7u8XZrPnTC
	 /EC9pW8AWeHuagBWVKwVrKXZkhV5BWLAL8eUCO2hDMC7iQfx4yrqMybUDKxNEEKtv9
	 9K5413nEx8qpWuarhmgqKF+3AdbmFXy1A2Pea1M6tEzpyMe5NHnIGn32uu42NN1eTc
	 npo5BcT1wAvY/Syd7nuRioSLnRQezvqhk8G75zb5abxYogrDGwUjs7m2L4dp3ozPX2
	 EVTDOKB204Pa0sQVYlocdxBsivmadnfF8DHRQhachREGoZYiATkTEjP/psRCr8lIJK
	 6d+NlPn/eOrjA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DJ6pblzjLX;
	Sat, 19 Dec 2026 10:52:32 -0500 (EST)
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
Subject: [RFC PATCH v2 05/15] rcu_txn: Resolve proxies within resolve sections
Date: Sat, 19 Dec 2026 10:52:18 -0500
Message-ID: <20261219155230.1085431-6-mathieu.desnoyers@efficios.com>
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

A reader may still read a proxy after its commit.  So rcu_txn_commit()
frees the descriptor a grace period later, with kfree_rcu().

A later patch adds local transactions: "rcu_txn: Add local transactions,
from a per-CPU pool of descriptors".  They take their descriptor from a
per-CPU pool, in any context but NMI.  When its pool is empty, the
writer must reuse a descriptor before a grace period has ended.  So it
must wait for the readers of that descriptor without sleeping, which
synchronize_rcu() cannot do.

Readers now dereference a proxy only within a resolve section.  This is
a read-side critical section of an atomic SRCU domain, with interrupts
disabled.  __rcu_txn_synchronize_resolve() waits for the sections in
flight with synchronize_srcu_atomic(), which spins.  Once it returns, a
descriptor whose slots were all settled before the call can be reused.
rcu_txn could count its readers in per-CPU counters of its own.  Atomic
SRCU already does this, and it is a maintained kernel API.

The reader's RCU read-side critical section does not stop such a reuse.
So a proxy that the reader loaded before its resolve section may be
stale.  In the diagram, CPU 0 runs a reader on slot S1.  It resolves the
proxy it loaded, which this patch no longer does.  CPU 1 runs a writer
that reuses descriptors, as local transactions will.  Record R of
descriptor D holds the writer's change to S1.

    CPU 0 (reader)                CPU 1 (writer)

                                  __rcu_txn_record_set()
                                    R = {old, new} of S1
                                  __rcu_txn_record_install()
                                    S1 = proxy R
    rcu_dereference(S1)
      returns proxy R
                                  __rcu_txn_group_commit()
                                    the flip: selector of D = 1
                                  __rcu_txn_record_settle()
                                    S1 = new target
                                  __rcu_txn_synchronize_resolve()
                                    no section in flight: returns
                                  __rcu_txn_record_set()
                                    D is reused: R = {old, new} of S2
    srcu_read_lock_atomic_irqsave()
    __rcu_txn_proxy_resolve()
      reads R: returns a target of S2

So rcu_txn_resolve() does not resolve the proxy that it is given.  It
enters a resolve section and loads the slot again.  Then it resolves
what the slot holds.  This slow path is out of line, in
__rcu_txn_resolve_slow().

The second load is a load-acquire, for rcu_txn_dereference_acquire().
That macro orders the reader's later loads after its load of the slot.
Its own load-acquire is the first load, which found the proxy.  But the
value it returns comes from the second load.  When the second load finds
the slot settled, its own load-acquire gives the order.  When it finds a
proxy, the load-acquire of the selector gives it.  The second load also
orders the loads through the proxy.  So the loads of the record's group
and target stay plain.

Every resolve section disables interrupts.  Atomic SRCU then allows the
wait to run with interrupts disabled, under a raw spinlock, or in an
interrupt handler.  When a wait may run in an interrupt handler, atomic
SRCU requires every wait on the domain to disable interrupts.  So
__rcu_txn_synchronize_resolve() disables them around its call.  It
warns in NMI, where it would wait for the section it interrupted.

Atomic SRCU readers are NMI-safe, so a reader may resolve in any
context, NMI included.  A resolve section disables interrupts, so it is
also an RCU read-side critical section.  So the grace period of
kfree_rcu() still waits for the sections in flight, and nothing reuses
a descriptor early yet.  This needs RCU to watch the CPU: with
CONFIG_PROVE_RCU, __rcu_txn_resolve_slow() warns when it does not.
"Readers and reclaim" in <linux/rcu_txn.h> has the rules.

The SRCU domain adds a struct srcu_data per possible CPU: 448 bytes on
x86_64, in a defconfig build without lockdep.

rcu_txn_resolve() now takes the slot as well as the value, so that it
can load the slot again.  rcu_txn_dereference_check() and
rcu_txn_dereference_acquire() pass it.  The other new functions are
internal, in lib/rcu_txn_internal.h.  Only the tests call them for now.

This depends on the atomic SRCU series.  It uses its NMI-safe readers
and srcu_read_lock_atomic_irqsave().

Four KUnit tests cover the resolve sections:

- resolve_nest resolves a proxy within two nested sections, as an NMI
  would nest them.
- resolve_wait checks that the wait outlasts one section, then two
  nested ones, held open on another CPU.
- resolve_reuse reuses the same records round after round, and poisons
  them after each wait.  Four kthreads check that they never read a
  record once it is reused.
- resolve_reuse_delayed runs resolve_reuse with each reader delayed by
  5 microseconds before it enters its section.  The delay exists only
  with CONFIG_KUNIT.  No other test sets it.

Two bugs were injected one at a time: the wait removed, and the slot
loaded before the section.  Each made resolve_reuse or
resolve_reuse_delayed fail.

The KUnit suite has 37 cases at this commit.  It passes on x86_64 under
QEMU/KVM with 4 CPUs.  The kernel has PROVE_LOCKING,
PROVE_RAW_LOCK_NESTING, DEBUG_ATOMIC_SLEEP and DEBUG_RCU_TXN.  It passes
with and without PREEMPT_RT.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/rcu_txn.h   | 112 +++++++-----
 lib/Kconfig.debug         |   8 +-
 lib/rcu_txn.c             | 113 ++++++++++++-
 lib/rcu_txn_internal.h    |  71 +++++++-
 lib/tests/rcu_txn_kunit.c | 347 +++++++++++++++++++++++++++++++++++++-
 5 files changed, 601 insertions(+), 50 deletions(-)

diff --git a/include/linux/rcu_txn.h b/include/linux/rcu_txn.h
index 7540e8f98b38..8bd87cac5235 100644
--- a/include/linux/rcu_txn.h
+++ b/include/linux/rcu_txn.h
@@ -79,13 +79,15 @@
  *
  *   - Install.  A reader that finds the proxy sees the new data initialized,
  *     whatever the selector holds.  The store-release of the tagged proxy
- *     into the slot (rcu_assign_pointer()) pairs with the reader's
- *     rcu_dereference() of that slot.  It orders the writer's earlier stores
- *     before the reader's loads through the proxy:
+ *     into the slot (rcu_assign_pointer()) pairs with the load-acquire of
+ *     that slot in __rcu_txn_resolve_slow().  It orders the writer's earlier
+ *     stores before the reader's loads through the proxy:
  *       - the record's {old, new, group};
  *       - the selector's initialization to 0;
  *       - the new data being published, which the embedder builds before
  *         the commit.
+ *     The reader dereferences only the proxy that this load returns: see
+ *     "Readers and reclaim" below.
  *
  *   - Commit.  The flip is ordered after every install of the transaction.
  *     The store-release of the selector (0 -> 1) pairs with the load-acquire
@@ -94,15 +96,50 @@
  *
  *   - Settle.  A reader that finds the new target settled gets the usual RCU
  *     publication guarantee.  The store-release of the new target into the
- *     slot pairs with the reader's rcu_dereference() of that slot.
+ *     slot pairs with the reader's load that finds this target.  That is its
+ *     first load of the slot, or, when that load found a proxy, the
+ *     load-acquire of the slot in __rcu_txn_resolve_slow().
  *
  * A single-record commit installs no proxy: it is the settle store alone.
  *
  * Readers and reclaim
  * -------------------
- * rcu_txn_commit() reclaims the transaction descriptor with kfree_rcu().  A
- * reader must therefore load a slot and resolve what it loaded within one RCU
- * read-side critical section.
+ * A reader dereferences a proxy only within a resolve section.
+ * rcu_txn_resolve() enters one when the value it is given is a proxy.  Three
+ * rules say what protects the memory that the reader then reads.
+ *
+ * 1. The resolve section protects the descriptor.  The section is an atomic
+ *    SRCU read-side critical section.  It disables interrupts when it begins
+ *    and restores them when it ends, so it is also an RCU read-side critical
+ *    section.  The reader reads the descriptor only within the section.  So
+ *    the protection of the descriptor does not depend on the caller's own
+ *    critical section.
+ *    This needs RCU to watch the CPU: a reader must not resolve from the idle
+ *    loop, or from a CPU that RCU sees as offline.  Any other context may
+ *    resolve, NMI included.
+ *
+ * 2. The proxy is loaded and dereferenced within that section.  The section
+ *    loads the slot again and resolves what the slot holds then.  A proxy
+ *    loaded before the section is never dereferenced: it may be stale.  Its
+ *    descriptor may already be reclaimed, and serve another transaction.
+ *
+ * 3. The caller's own RCU read-side critical section protects the target.
+ *    The targets are the embedder's nodes.  The embedder reclaims them after
+ *    a grace period.  So a reader must load a slot and use the target it
+ *    resolves within one RCU read-side critical section.
+ *
+ * Once a commit has settled every slot it installed a proxy in, its descriptor
+ * can be reclaimed in either of two ways:
+ *
+ *   - After a grace period, as rcu_txn_commit() does with kfree_rcu().  The
+ *     grace period waits for the resolve sections in flight, because each is
+ *     an RCU read-side critical section.
+ *
+ *   - Once a call to __rcu_txn_synchronize_resolve() made after the settle
+ *     returns, without a grace period.  It waits for the resolve sections in
+ *     flight with synchronize_srcu_atomic().  The sections are short, so this
+ *     wait spins and its caller need not sleep.  This function is internal
+ *     to lib/: see lib/rcu_txn_internal.h and lib/rcu_txn.c.
  *
  * Allocation
  * ----------
@@ -288,8 +325,8 @@ struct rcu_txn {
  * Reader side
  * ===========
  *
- * A reader loads a transacted slot with rcu_dereference() and passes the value
- * to rcu_txn_resolve().  rcu_txn_dereference() does both.
+ * A reader loads a transacted slot with rcu_dereference() and passes the slot
+ * and the value to rcu_txn_resolve().  rcu_txn_dereference() does both.
  */
 
 /**
@@ -334,45 +371,36 @@ static inline struct rcu_txn_record *__rcu_txn_untag(void *v, unsigned long tag)
 }
 
 /*
- * Resolve a proxy to its current target.
- *
- * The selector is read with a load-acquire, even though it indexes
- * proxy->ptr[] directly and so gives an address dependency.  The dependency
- * is not enough, for two reasons.  The reader's later loads need not depend
- * on the target.  And as the selector is 0 or 1, a compiler may turn the
- * index into a branch.
- *
- * @proxy must come from an rcu_dereference() of the slot that holds it.  What
- * orders the loads below is described under "Store-release / load-acquire
- * pairs" at the top of this file.
+ * Resolve the value @slot holds, within a resolve section.  See "Readers and
+ * reclaim" above, and lib/rcu_txn.c.  This is out of line because a reader
+ * only gets here while a commit is in flight on the slot.
  */
-static inline void *__rcu_txn_proxy_resolve(const struct rcu_txn_record *proxy)
-{
-	/*
-	 * Load-acquire (A) pairs with the store-release (B) of
-	 * __rcu_txn_group_commit().
-	 */
-	return proxy->ptr[smp_load_acquire(&proxy->group->selector)];
-}
+void *__rcu_txn_resolve_slow(void __rcu **slot, unsigned long tag);
 
 /**
  * rcu_txn_resolve() - resolve a value loaded from a transacted slot
- * @v: value returned by rcu_dereference() on the slot
+ * @slot: the slot
+ * @v: value returned by rcu_dereference() on @slot
  * @tag: the slot's proxy tag
  *
  * Return the target that @v stands for: @v itself for a plain value.  An
- * installed proxy stands for the slot's old target until the flip, and for
- * its new target from then on.  It is resolved through its flip group's
- * selector.
+ * installed proxy stands for the slot's old target before the flip, and for
+ * its new target after it.
+ *
+ * For a proxy, load @slot again within a resolve section, and resolve what it
+ * holds then.  A target settled in the meantime is returned as is.  See the
+ * top of <linux/rcu_txn.h>.
  *
- * Context: RCU read-side critical section, the one @v was loaded in.
+ * Context: Within the RCU read-side critical section that loaded @v, in any
+ * context, NMI included.  RCU must watch the CPU.
  * Return: the slot's target.
  */
-static inline void *rcu_txn_resolve(void *v, unsigned long tag)
+static inline void *rcu_txn_resolve(void __rcu **slot, void *v,
+				    unsigned long tag)
 {
 	if (likely(!rcu_txn_is_proxy(v, tag)))
 		return v;
-	return __rcu_txn_proxy_resolve(__rcu_txn_untag(v, tag));
+	return __rcu_txn_resolve_slow(slot, tag);
 }
 
 /**
@@ -386,9 +414,11 @@ static inline void *rcu_txn_resolve(void *v, unsigned long tag)
  */
 #define rcu_txn_dereference_check(p, tag, c)				\
 ({									\
-	void *__rcu_txn_v = rcu_dereference_check(p, c);		\
+	void __rcu **__rcu_txn_s = rcu_txn_slot(&(p));			\
+	void *__rcu_txn_v = rcu_dereference_check(*__rcu_txn_s, c);	\
 									\
-	(typeof(*(p)) __force __kernel *)rcu_txn_resolve(__rcu_txn_v, tag); \
+	__rcu_txn_v = rcu_txn_resolve(__rcu_txn_s, __rcu_txn_v, tag);	\
+	(typeof(*(p)) __force __kernel *)__rcu_txn_v;			\
 })
 
 /**
@@ -432,7 +462,7 @@ static inline void *rcu_txn_resolve(void *v, unsigned long tag)
 			 "suspicious rcu_txn_dereference_acquire() usage"); \
 	/* Order the reader's later loads after this one. */		\
 	__rcu_txn_v = unrcu_pointer(smp_load_acquire(__rcu_txn_s));	\
-	__rcu_txn_v = rcu_txn_resolve(__rcu_txn_v, tag);		\
+	__rcu_txn_v = rcu_txn_resolve(__rcu_txn_s, __rcu_txn_v, tag);	\
 	(typeof(*(p)) __force __kernel *)__rcu_txn_v;			\
 })
 
@@ -481,7 +511,11 @@ static inline void __rcu_txn_record_set(struct rcu_txn_record *r,
  */
 static inline void __rcu_txn_record_settle(struct rcu_txn_record *r)
 {
-	/* Store-release of slot pairs with rcu_dereference(). */
+	/*
+	 * Store-release of slot pairs with the reader's load that finds the
+	 * target.  This is its first load of the slot, or the load-acquire of
+	 * the slot in __rcu_txn_resolve_slow().
+	 */
 	rcu_assign_pointer(*r->slot, r->ptr[1]);
 }
 
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 0a4ec296cff0..c85886fcf287 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2915,10 +2915,10 @@ config RCU_TXN_KUNIT_TEST
 	default KUNIT_ALL_TESTS
 	help
 	  This builds the KUnit test suite of the single-writer RCU
-	  pseudo-transactions defined in include/linux/rcu_txn.h.  It tests
-	  the commit of a transaction as readers observe it, and the
-	  lifecycle of a transaction handle, including the use of a consumed
-	  handle.
+	  pseudo-transactions defined in include/linux/rcu_txn.h.  It tests the
+	  commit of a transaction as readers observe it, and the lifecycle of
+	  a transaction handle, including the use of a consumed handle.  Its
+	  slow cases run readers and writers on several CPUs.
 
 	  If unsure, say N.
 
diff --git a/lib/rcu_txn.c b/lib/rcu_txn.c
index d5cbeca201de..d395cd51f70b 100644
--- a/lib/rcu_txn.c
+++ b/lib/rcu_txn.c
@@ -4,23 +4,132 @@
  *
  * Copyright (C) 2026 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
  *
- * The inline paths are in <linux/rcu_txn.h>.  What lives here is what
- * allocates a transaction's descriptor, and the commit that installs proxies.
+ * The inline paths are in <linux/rcu_txn.h>.  This file holds the code that
+ * allocates a transaction's descriptor.  It also holds the commit that installs
+ * proxies, and the resolve sections in which readers read them.
  */
 
+#include <kunit/visibility.h>
 #include <linux/align.h>
 #include <linux/bug.h>
 #include <linux/cache.h>
+#include <linux/delay.h>
 #include <linux/export.h>
+#include <linux/hardirq.h>
+#include <linux/irqflags.h>
 #include <linux/math.h>
 #include <linux/overflow.h>
 #include <linux/rcu_txn.h>
 #include <linux/rcupdate.h>
 #include <linux/slab.h>
+#include <linux/srcu.h>
 #include <linux/string.h>
 
 #include "rcu_txn_internal.h"
 
+/*
+ * Resolve sections
+ * ================
+ *
+ * The resolve sections have their own atomic SRCU domain.  With it, a wait
+ * for the sections in flight can run with interrupts disabled, or under a raw
+ * spinlock.  synchronize_srcu_atomic() allows this because every section
+ * disables interrupts.  The wait also disables interrupts itself: see
+ * __rcu_txn_synchronize_resolve().  The readers of the domain are NMI-safe.
+ *
+ * What a section protects is in "Readers and reclaim", in <linux/rcu_txn.h>.
+ */
+DEFINE_STATIC_SRCU_ATOMIC(rcu_txn_resolve_srcu);
+
+/* See rcu_txn_internal.h. */
+int __rcu_txn_resolve_enter(void)
+{
+	lockdep_assert_irqs_disabled();
+	return srcu_read_lock_atomic(&rcu_txn_resolve_srcu);
+}
+EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_resolve_enter);
+
+/* See rcu_txn_internal.h. */
+void __rcu_txn_resolve_exit(int idx)
+{
+	lockdep_assert_irqs_disabled();
+	srcu_read_unlock_atomic(&rcu_txn_resolve_srcu, idx);
+}
+EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_resolve_exit);
+
+#if IS_ENABLED(CONFIG_KUNIT)
+/* A KUnit test may delay a reader before it enters its resolve section. */
+static unsigned int rcu_txn_resolve_delay_us;
+
+/* See rcu_txn_internal.h. */
+void __rcu_txn_set_resolve_delay(unsigned int us)
+{
+	WRITE_ONCE(rcu_txn_resolve_delay_us, us);
+}
+EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_set_resolve_delay);
+
+static void rcu_txn_resolve_delay(void)
+{
+	unsigned int us = READ_ONCE(rcu_txn_resolve_delay_us);
+
+	if (unlikely(us))
+		udelay(us);
+}
+#else
+static void rcu_txn_resolve_delay(void)
+{
+}
+#endif
+
+/* See <linux/rcu_txn.h>. */
+void *__rcu_txn_resolve_slow(void __rcu **slot, unsigned long tag)
+{
+	unsigned long flags;
+	void *v;
+	int idx;
+
+	RCU_LOCKDEP_WARN(!rcu_is_watching(),
+			 "rcu_txn: resolve while RCU is not watching");
+	rcu_txn_resolve_delay();
+	idx = srcu_read_lock_atomic_irqsave(&rcu_txn_resolve_srcu, flags);
+	/*
+	 * The caller's proxy may be stale: see "Readers and reclaim" in
+	 * <linux/rcu_txn.h>.  Load the slot again, and resolve what it holds.
+	 *
+	 * The load is an acquire for rcu_txn_dereference_acquire().  Its own
+	 * load-acquire was of the first load, which found the proxy.  If the
+	 * slot is settled now, this load-acquire orders the caller's later
+	 * loads after it.  A proxy gets the same from the load-acquire (A) of
+	 * its selector.
+	 */
+	v = unrcu_pointer(smp_load_acquire(slot));
+	if (rcu_txn_is_proxy(v, tag))
+		v = __rcu_txn_proxy_resolve(__rcu_txn_untag(v, tag));
+	srcu_read_unlock_atomic_irqrestore(&rcu_txn_resolve_srcu, idx, flags);
+	return v;
+}
+EXPORT_SYMBOL_GPL(__rcu_txn_resolve_slow);
+
+/* See rcu_txn_internal.h. */
+void __rcu_txn_synchronize_resolve(void)
+{
+	unsigned long flags;
+
+	/* An NMI would wait for the section it interrupted. */
+	WARN_ON_ONCE(in_nmi());
+	/*
+	 * The callers of synchronize_srcu_atomic() on one domain take turns.
+	 * One drives a grace period, and the others spin until it ends.  This
+	 * wait may be called from an interrupt handler.  A handler that
+	 * interrupted the driving caller on its own CPU would spin forever.
+	 * So every wait runs with interrupts disabled.
+	 */
+	local_irq_save(flags);
+	synchronize_srcu_atomic(&rcu_txn_resolve_srcu);
+	local_irq_restore(flags);
+}
+EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_synchronize_resolve);
+
 /*
  * Allocate a transaction descriptor for at least @cap records, with its flip
  * group initialized.  Its capacity is what the allocation holds, which may be
diff --git a/lib/rcu_txn_internal.h b/lib/rcu_txn_internal.h
index d2ea62aded2a..f34ed384e5c9 100644
--- a/lib/rcu_txn_internal.h
+++ b/lib/rcu_txn_internal.h
@@ -8,13 +8,72 @@
 #define _LIB_RCU_TXN_INTERNAL_H
 
 /*
- * The steps of a commit that installs proxies: see __rcu_txn_commit_desc() in
- * rcu_txn.c.  The KUnit tests include this as well, to stage a transaction
- * between two steps.
+ * The steps of a commit that installs proxies, and the resolve sections that
+ * proxies are read in.  See __rcu_txn_commit_desc() in rcu_txn.c.  The KUnit
+ * tests include this as well.  They stage a transaction between two steps,
+ * and hold resolve sections open.
  */
 
 #include <linux/rcu_txn.h>
 
+/*
+ * Resolve a proxy to its current target.
+ *
+ * The selector is read with a load-acquire, even though it indexes
+ * proxy->ptr[] directly and so gives an address dependency.  The dependency
+ * is not enough, for two reasons.  The reader's later loads need not depend
+ * on the target.  And as the selector is 0 or 1, a compiler may turn the
+ * index into a branch.
+ *
+ * @proxy must come from a load-acquire of its slot, within the same resolve
+ * section as this call.  That load orders the loads below after it.  What
+ * else orders them is described under "Store-release / load-acquire pairs" at
+ * the top of <linux/rcu_txn.h>.
+ */
+static inline void *__rcu_txn_proxy_resolve(const struct rcu_txn_record *proxy)
+{
+	unsigned long sel;
+
+	/*
+	 * Load-acquire (A) pairs with the store-release (B) of
+	 * __rcu_txn_group_commit().  It also orders the load of the target.
+	 */
+	sel = smp_load_acquire(&proxy->group->selector);
+	return proxy->ptr[sel];
+}
+
+/*
+ * Resolve sections: see lib/rcu_txn.c.  The KUnit tests hold sections open
+ * with these two.
+ */
+
+/*
+ * Enter a resolve section.  Interrupts must be disabled.  Return its SRCU
+ * index.
+ */
+int __rcu_txn_resolve_enter(void);
+
+/* Leave the section of @idx, which __rcu_txn_resolve_enter() returned. */
+void __rcu_txn_resolve_exit(int idx);
+
+/*
+ * Make every reader that resolves a proxy wait @us microseconds before it
+ * enters its resolve section.  This widens the window between the reader's
+ * first load of the slot and its section.  A reader that resolved a value
+ * loaded in that window would then often read a reused record.  0 removes
+ * the delay.  This exists only with CONFIG_KUNIT.
+ */
+void __rcu_txn_set_resolve_delay(unsigned int us);
+
+/*
+ * Wait for the resolve sections in flight, without sleeping.  On return, no
+ * reader still reads a record whose slot was settled before the call.  A
+ * reader may still hold the tagged pointer it loaded earlier.  It never
+ * dereferences it.  Call this from any context except NMI and a resolve
+ * section.  It disables interrupts while it waits.
+ */
+void __rcu_txn_synchronize_resolve(void);
+
 static inline void __rcu_txn_group_init(struct rcu_txn_group *group)
 {
 	group->selector = 0;
@@ -54,7 +113,11 @@ static inline void __rcu_txn_record_install(struct rcu_txn_group *group,
 	 */
 	RCU_TXN_WARN_ON((unsigned long)r & r->tag);
 	r->group = group;
-	/* Store-release of slot pairs with rcu_dereference(). */
+	/*
+	 * Store-release of slot pairs with the load-acquire of the slot in
+	 * __rcu_txn_resolve_slow().  A reader dereferences only the proxy
+	 * that this load returns.
+	 */
 	rcu_assign_pointer(*r->slot, (void *)((unsigned long)r | r->tag));
 }
 
diff --git a/lib/tests/rcu_txn_kunit.c b/lib/tests/rcu_txn_kunit.c
index 7f55359c60ac..479043c08b28 100644
--- a/lib/tests/rcu_txn_kunit.c
+++ b/lib/tests/rcu_txn_kunit.c
@@ -9,11 +9,18 @@
 #include <linux/align.h>
 #include <linux/bug.h>
 #include <linux/cache.h>
+#include <linux/cpumask.h>
 #include <linux/debug_locks.h>
+#include <linux/delay.h>
+#include <linux/irqflags.h>
+#include <linux/kthread.h>
 #include <linux/list_bl.h>
+#include <linux/module.h>
 #include <linux/panic.h>
 #include <linux/rcu_txn.h>
 #include <linux/rcupdate.h>
+#include <linux/sched.h>
+#include <linux/sched/clock.h>
 #include <linux/sched/task.h>
 #include <linux/string.h>
 
@@ -56,7 +63,7 @@ static void *read_slot(void __rcu **slot)
 	void *v;
 
 	rcu_read_lock();
-	v = rcu_txn_resolve(rcu_dereference(*slot), TAG);
+	v = rcu_txn_resolve(slot, rcu_dereference(*slot), TAG);
 	rcu_read_unlock();
 	return v;		/* a test value: never dereferenced */
 }
@@ -1147,6 +1154,339 @@ static void rcu_txn_test_commit_atomic(struct kunit *test)
 	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s2), T(21));
 }
 
+/*
+ * Resolve sections
+ * ================
+ *
+ * See "Readers and reclaim" in <linux/rcu_txn.h>, and lib/rcu_txn.c.
+ */
+
+/*
+ * A slot holds a proxy whose transaction has not flipped.  Two resolve
+ * sections are nested, as an NMI would nest them.  A resolve within both
+ * enters a third section and returns the slot's old target.  Once all
+ * sections are left, a wait returns.
+ */
+static void rcu_txn_test_resolve_nest(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	int outer, inner;
+	struct rcu_txn_group group;
+	struct rcu_txn_record rec;
+	unsigned long flags;
+	void *v;
+
+	__rcu_txn_group_init(&group);
+	__rcu_txn_record_set(&rec, &slot, T(0), T(1), TAG);
+	__rcu_txn_record_install(&group, &rec);
+
+	local_irq_save(flags);
+	outer = __rcu_txn_resolve_enter();
+	inner = __rcu_txn_resolve_enter();
+	v = rcu_txn_resolve(&slot, rcu_dereference_raw(slot), TAG);
+	__rcu_txn_resolve_exit(inner);
+	__rcu_txn_resolve_exit(outer);
+	local_irq_restore(flags);
+
+	KUNIT_EXPECT_PTR_EQ(test, v, T(0));
+
+	__rcu_txn_group_commit(&group);
+	__rcu_txn_record_settle(&rec);
+	/* No section in flight here: the wait returns. */
+	__rcu_txn_synchronize_resolve();
+	KUNIT_EXPECT_PTR_EQ(test, read_slot(&slot), T(1));
+}
+
+/*
+ * A kthread holds @levels nested resolve sections open on another CPU, as an
+ * NMI would nest them.  It leaves them innermost first, each after spinning
+ * for PARK_HOLD_NS.  Just before it leaves the outermost, it sets @done.
+ */
+#define PARK_HOLD_NS	(20 * NSEC_PER_MSEC)
+
+struct park {
+	int levels;
+	int entered;	/* every section is open */
+	int done;
+};
+
+static int park_fn(void *arg)
+{
+	struct park *p = arg;
+	int idx[2];
+	unsigned long flags;
+	int i;
+
+	local_irq_save(flags);
+	for (i = 0; i < p->levels; i++)
+		idx[i] = __rcu_txn_resolve_enter();
+	/* Pairs with the test's load-acquire. */
+	smp_store_release(&p->entered, 1);
+	for (i = p->levels - 1; i >= 0; i--) {
+		u64 start = local_clock();
+
+		while (local_clock() - start < PARK_HOLD_NS)
+			cpu_relax();
+		if (!i)
+			WRITE_ONCE(p->done, 1);
+		__rcu_txn_resolve_exit(idx[i]);
+	}
+	local_irq_restore(flags);
+
+	set_current_state(TASK_INTERRUPTIBLE);
+	while (!kthread_should_stop()) {
+		schedule();
+		set_current_state(TASK_INTERRUPTIBLE);
+	}
+	__set_current_state(TASK_RUNNING);
+	return 0;
+}
+
+/*
+ * The wait outlasts a section in flight.  park_fn() sets @done just before it
+ * leaves its outermost section, so the test reads @done set once the wait
+ * returns.  With two nested sections, the inner one ends first, and the wait
+ * still outlasts the outer one.
+ */
+static void rcu_txn_test_resolve_wait(struct kunit *test)
+{
+	struct task_struct *task;
+	struct park p;
+	int levels, done;
+	unsigned int cpu;
+
+	for (levels = 1; levels <= 2; levels++) {
+		p = (struct park){ .levels = levels };
+
+		/* The test spins on its CPU, the kthread on another. */
+		migrate_disable();
+		cpu = cpumask_any_but(cpu_online_mask, smp_processor_id());
+		if (cpu >= nr_cpu_ids) {
+			migrate_enable();
+			kunit_skip(test, "needs two CPUs online");
+		}
+		task = kthread_create(park_fn, &p, "rcu_txn_park");
+		if (IS_ERR(task)) {
+			migrate_enable();
+			KUNIT_FAIL(test, "cannot create the kthread");
+			return;
+		}
+		kthread_bind(task, cpu);
+		wake_up_process(task);
+		/* Pairs with the store-release of park_fn(). */
+		while (!smp_load_acquire(&p.entered))
+			cpu_relax();
+		__rcu_txn_synchronize_resolve();
+		done = READ_ONCE(p.done);
+		migrate_enable();
+		kthread_stop(task);
+
+		KUNIT_EXPECT_EQ_MSG(test, done, 1, "%d nested section(s)",
+				    levels);
+	}
+}
+
+/*
+ * Check that the records can be reused as soon as the wait for the resolve
+ * sections in flight returns, against concurrent readers.
+ *
+ * The writer commits two slots, round after round.  It uses the same two
+ * records and the same flip group each time, as a descriptor reused at once
+ * would.  Once it has settled both slots, it waits for the resolve sections in
+ * flight.  Then it poisons the records, as the next transaction to use the
+ * descriptor may.
+ *
+ * Each round swaps which record serves which slot.  So a stale proxy, if one
+ * were resolved, would read the other slot's values.  Slot i holds
+ * REUSE_V(i, k) after round k.  A reader checks that every target it
+ * resolves:
+ *
+ *   - is not the poison,
+ *   - is a value of its slot,
+ *   - is of no older round than the last one it read there.
+ */
+#define REUSE_READERS	4
+#define REUSE_ROUNDS	20000
+#define REUSE_V(i, k)	T(2 * (k) + (i))
+/* Bit 1 is set: no T() value has it.  Bit 0, the tag, is clear. */
+#define REUSE_POISON	((void *)0xdead02UL)
+
+struct reuse_desc {
+	struct rcu_txn_group group;
+	struct rcu_txn_record rec[2];
+};
+
+struct reuse {
+	void __rcu *slot[2];
+	struct reuse_desc desc;
+	struct rcu_txn_group poison_group;	/* selector 1: reads ptr[1] */
+};
+
+struct reuse_reader {
+	struct reuse *reuse;
+	struct task_struct *task;
+	long reads;
+	long proxies;		/* loads that found a proxy */
+	long violations;
+};
+
+static int reuse_reader_fn(void *arg)
+{
+	struct reuse_reader *r = arg;
+	struct reuse *ru = r->reuse;
+	unsigned long last[2] = { 0, 0 };
+	int i;
+
+	while (!kthread_should_stop()) {
+		for (i = 0; i < 2; i++) {
+			unsigned long n;
+			void *v, *t;
+
+			rcu_read_lock();
+			v = rcu_dereference(ru->slot[i]);
+			if (rcu_txn_is_proxy(v, TAG))
+				r->proxies++;
+			t = rcu_txn_resolve(&ru->slot[i], v, TAG);
+			rcu_read_unlock();
+
+			n = ((unsigned long)t >> 8) - 1;	/* T(n) */
+			if (t == REUSE_POISON || (n & 1) != i ||
+			    n / 2 < last[i])
+				r->violations++;
+			else
+				last[i] = n / 2;
+			r->reads++;
+		}
+		if (!(r->reads & 1023))
+			cond_resched();
+	}
+	return 0;
+}
+
+static void reuse_round(struct reuse *ru, unsigned long k)
+{
+	struct reuse_desc *d = &ru->desc;
+	struct rcu_txn_record *r0 = &d->rec[k & 1];
+	struct rcu_txn_record *r1 = &d->rec[!(k & 1)];
+	int i;
+
+	__rcu_txn_group_init(&d->group);
+	__rcu_txn_record_set(r0, &ru->slot[0], REUSE_V(0, k - 1),
+			     REUSE_V(0, k), TAG);
+	__rcu_txn_record_set(r1, &ru->slot[1], REUSE_V(1, k - 1),
+			     REUSE_V(1, k), TAG);
+	__rcu_txn_record_install(&d->group, r0);
+	__rcu_txn_record_install(&d->group, r1);
+	/*
+	 * Hold the proxies installed for a while, before and after the flip,
+	 * so that the readers resolve many of them.
+	 */
+	udelay(1);
+	__rcu_txn_group_commit(&d->group);
+	udelay(1);
+	__rcu_txn_record_settle(r0);
+	__rcu_txn_record_settle(r1);
+
+	__rcu_txn_synchronize_resolve();
+	for (i = 0; i < 2; i++) {
+		d->rec[i].ptr[0] = REUSE_POISON;
+		d->rec[i].ptr[1] = REUSE_POISON;
+		d->rec[i].group = &ru->poison_group;
+	}
+}
+
+/*
+ * Run the readers against @rounds rounds of @round, then check what they read.
+ * Returns how many of their loads found a proxy.
+ */
+static long reuse_test(struct kunit *test,
+		       void (*round)(struct reuse *ru, unsigned long k),
+		       unsigned long rounds)
+{
+	struct reuse_reader *readers;
+	long reads = 0, proxies = 0, violations = 0;
+	struct reuse *ru;
+	unsigned long k;
+	int i;
+
+	/* kmalloc() aligns the records as a descriptor's: see rcu_txn.c. */
+	ru = kunit_kzalloc(test, sizeof(*ru), GFP_KERNEL);
+	readers = kunit_kcalloc(test, REUSE_READERS, sizeof(*readers),
+				GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ru);
+	KUNIT_ASSERT_NOT_NULL(test, readers);
+	RCU_INIT_POINTER(ru->slot[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(ru->slot[1], REUSE_V(1, 0));
+	ru->poison_group.selector = 1;
+
+	for (i = 0; i < REUSE_READERS; i++) {
+		readers[i].reuse = ru;
+		readers[i].task = kthread_run(reuse_reader_fn, &readers[i],
+					      "rcu_txn_reuse/%d", i);
+		if (IS_ERR(readers[i].task))
+			readers[i].task = NULL;
+	}
+
+	for (k = 1; k <= rounds; k++) {
+		round(ru, k);
+		if (!(k & 255))
+			cond_resched();
+	}
+
+	for (i = 0; i < REUSE_READERS; i++) {
+		if (readers[i].task)
+			kthread_stop(readers[i].task);
+		reads += readers[i].reads;
+		proxies += readers[i].proxies;
+		violations += readers[i].violations;
+	}
+
+	kunit_info(test, "%ld reads, %ld through a proxy\n", reads, proxies);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(ru->slot[0]),
+			    REUSE_V(0, rounds));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(ru->slot[1]),
+			    REUSE_V(1, rounds));
+	/* No reader read a record once it was reused. */
+	KUNIT_EXPECT_EQ(test, violations, 0);
+	return proxies;
+}
+
+static void rcu_txn_test_resolve_reuse(struct kunit *test)
+{
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "needs two CPUs online");
+	/* The readers raced the commits. */
+	KUNIT_EXPECT_GT(test, reuse_test(test, reuse_round, REUSE_ROUNDS), 0);
+}
+
+/*
+ * The same, with each reader delayed before it enters its resolve section.  A
+ * reader that loaded the slot again before the section would then often
+ * resolve a proxy whose records were already poisoned.
+ */
+#define REUSE_DELAY_US		5
+
+static void reuse_no_delay(void *arg)
+{
+	__rcu_txn_set_resolve_delay(0);
+}
+
+static void rcu_txn_test_resolve_reuse_delayed(struct kunit *test)
+{
+	long proxies;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "needs two CPUs online");
+	__rcu_txn_set_resolve_delay(REUSE_DELAY_US);
+	/* A failed assertion must not leave the delay to later tests. */
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, reuse_no_delay,
+							NULL), 0);
+	proxies = reuse_test(test, reuse_round, REUSE_ROUNDS);
+	kunit_release_action(test, reuse_no_delay, NULL);
+	/* The readers raced the commits. */
+	KUNIT_EXPECT_GT(test, proxies, 0);
+}
+
 static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_single_record),
 	KUNIT_CASE(rcu_txn_test_multi_record),
@@ -1181,6 +1521,10 @@ static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_debug_stale_chain),
 	KUNIT_CASE(rcu_txn_test_debug_load_proxy),
 	KUNIT_CASE(rcu_txn_test_commit_atomic),
+	KUNIT_CASE(rcu_txn_test_resolve_nest),
+	KUNIT_CASE(rcu_txn_test_resolve_wait),
+	KUNIT_CASE_SLOW(rcu_txn_test_resolve_reuse),
+	KUNIT_CASE_SLOW(rcu_txn_test_resolve_reuse_delayed),
 	{}
 };
 
@@ -1193,3 +1537,4 @@ kunit_test_suite(rcu_txn_test_suite);
 
 MODULE_DESCRIPTION("KUnit tests of the single-writer RCU pseudo-transactions");
 MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
-- 
2.47.3

