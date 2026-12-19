Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695562;
	b=5PV3pYEK5tW0KCKEFfMuJOhbFQueIk1h2WWRV0PRbaWpS7tdnlRn85JnKAToWmvxJTYL
	 tz2T4wICPS6wsMfTwBw13EQxdbThBxQuMi8zT/ou1ck0macGla7A/0O+BayeFIXtxnTfH
	 kvsk1rbh4YjDYiiocRftXGg6HXNkWXReTizpSEenhRavAL0GAFaO4lQgrJBMsjRW27JdP
	 bRJf3D7vJr/tgw2uXOBvCN+VKlME9NyQiQ8v3OS+2Ju6kJgR40lRiS83JY2aUUx768MAv
	 VHmAfbzM2r3KJx9KVETlAETzfxDwO6QVwUnpJiHGQqfe9SyTL4bTbr3/sq0rnXnoWlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695562;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Zw3LJsub8zrNI6TJ7vViE4SkFl9nFuX/3FEBkQkaAA=;
	b=vS/cbFMSi/TqjAdvb0NoofhCaTT/zo794+DrOfqtVfJYf3mHv71AWtK9EPj9xk9ShEXP
	 m7K0oT7KyJhaETW82CqniDMSsF0qES6+GfHcNY+bBEQUrtQCSQjkGuQpd7aiDJbeODNCI
	 eq58WpbiC5jR3L+OzryOpq0lZmLodvQ6Qq+pw5J6pN15XZIATQ9jHO6jTfOsGvN/DTYCP
	 FcpnoqEtT517J8FUNDSndUeSRdDthRrXG39F6sEj8NdcxDaI7s4Ed/mhSk6ShBM861HDy
	 MDNxy5/rXRzDtZrTcm4qGrVqiOH+/Sf2kQOmgBz60SaKhQxImHjRoNo2qa0gfZq0rPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=d5Pv1sAa;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A89606A6A2;
	Sat, 19 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A89606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=d5Pv1sAa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695553;
	bh=8Zw3LJsub8zrNI6TJ7vViE4SkFl9nFuX/3FEBkQkaAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=d5Pv1sAaYkEVQqVAw2DRt3k6wy3DydBK/atJesRZSmBEWUxhQwrZrsCsxJkevenFG
	 J92grNfIBS83Y33weO7/EtHcxJUza7qmOYx4fL0lYVp0aVCSxBj7SO12Lt2F4m2GlB
	 XeSraWY5b+oMkK9yXYDzG+BA8E0wEfMkMF0LImH/XL1ToUcoBoK3Imul1EHCjyZ7Qg
	 n+cYvzG7VDDSyJ3fUegLK7Z+hfkqXWsI/HTzqwWvDCzjuYXG6ljgo75vG2Oq6WeXJw
	 qBfMM8qbwzxlZztQOdx5gC6huw/Zypre799qXwLNCtny4D43cmeOVgeNkTcpuWblWA
	 R35KSIT/biepA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DK3CwZzjLY;
	Sat, 19 Dec 2026 10:52:33 -0500 (EST)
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
Subject: [RFC PATCH v2 06/15] rcu_txn: Add local transactions, from a per-CPU pool of descriptors
Date: Sat, 19 Dec 2026 10:52:19 -0500
Message-ID: <20261219155230.1085431-7-mathieu.desnoyers@efficios.com>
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

A transaction allocates its descriptor.  So rcu_txn_record() can fail,
and rcu_txn_commit() then returns -ENOMEM.  Some updates must not fail
for want of memory.  An example is a removal on a teardown path, which
cannot handle the failure.  Reserving the descriptor first only moves
the failure.

Add local transactions.  rcu_txn_init_local() initializes a local
handle.  Its descriptor comes from a static pool of its CPU, so nothing
is allocated.  rcu_txn_record() then cannot fail, and rcu_txn_commit()
returns 0.  A local transaction has these limits:

 - It holds at most RCU_TXN_LOCAL_CAP records, which is 8.
 - Preemption stays disabled from rcu_txn_init_local() until the commit
   or the cancel.  So the writer must not sleep in between.  The task
   also stays on its CPU, so the handle gives its descriptor back to
   the pool it came from.
 - The task, softirq and hardirq contexts of a CPU may each hold one
   local handle at a time.  Open handles then hold at most three
   descriptors of a pool.  CONFIG_DEBUG_RCU_TXN warns about a second
   handle in one context.
 - It cannot be used from NMI.

These bugs of the caller warn, and put the handle in the OOM state.
Its commit then publishes nothing and returns -ENOMEM:

 - a record or a reserve past RCU_TXN_LOCAL_CAP;
 - an rcu_txn_init_local() from NMI;
 - an rcu_txn_init_local() on a CPU whose open local handles hold its
   whole pool.  Only a caller that keeps many more handles open than
   one per context gets there.

A cancel puts its descriptor back in the pool at once.  So does a commit
that installed no proxy.  After a commit that installed proxies, a
reader may still hold a proxy, which points into the descriptor.  So
the descriptor waits for a grace period before it is reused.

The descriptors wait in batches.  A descriptor is settled once its
commit has settled every slot, until it enters a batch.  A batch holds
any number of descriptors, so one grace period and one callback serve
all of them.  A pool has two batches, as kfree_rcu() has: settled
descriptors can start their grace period while an earlier batch still
waits for its own.  A batch waits through call_rcu_hurry(), rather than
one of these:

 - call_rcu() can delay a callback for up to 10 seconds with
   CONFIG_RCU_LAZY.
 - start_poll_synchronize_rcu() takes the lock of a leaf rcu_node at
   each call.

The pool calls call_rcu_hurry() only once it has restored the caller's
interrupt state.  With interrupts disabled and CONFIG_RCU_DEFER, the
call only stages the callback for an irq_work, which costs an interrupt.
A caller that runs with interrupts disabled, as under
raw_spin_lock_irqsave(), still pays that.  The comment of
rcu_txn_local_call_rcu() says why this order is safe.

Only the pool's CPU moves descriptors, with interrupts disabled.  The
callback of a batch only marks the batch done.  The pool's CPU takes
the descriptors back at a later take or retire.  So no descriptor is
ever between two lists, and a steal finds every descriptor that no
handle holds.  This holds even when the callback runs on another CPU,
or when a hardirq interrupts it.

The free list is a stack: a handle gets the descriptor that came back
last, which is likely still in the cache of its CPU.  The comment "Local
transactions" in lib/rcu_txn.c has the states of a descriptor and the
functions that move it.

A CPU that commits faster than grace periods end runs its pool dry.  The
next rcu_txn_init_local() then steals.  A reader follows a proxy only
inside a resolve section, and it loads the slot again there.  So once
the resolve sections in flight on every CPU are over, no reader can
reach a descriptor settled before them.  The steal waits for this in
__rcu_txn_synchronize_resolve().  Then it takes back the settled
descriptors and those of both batches, without waiting for an RCU grace
period.  The wait spins with interrupts disabled, so a local transaction
works under a raw spinlock.  The steal bounds the memory of the pool: a
fast writer waits in the steal, rather than allocating more descriptors.
How often a pool steals:

 - A CPU that commits without a pause steals about once per 64
   commits that install proxies.
 - Repeated bursts of up to half a pool, 32 commits, do not steal if a
   grace period separates them.  Early in a burst, both batches get
   queued.  The other descriptors of the burst then stay settled.  The
   next burst queues them, and they are free one burst after that.  So
   a descriptor comes back two bursts after its use, and the pool
   serves two bursts at a time.  The test local_recycle checks this.

The wait of a steal sums the counters of every possible CPU, so it
grows with their number.  The resolve sections share one atomic SRCU
domain, so the steals of all CPUs take turns.  A steal may first wait
for an SRCU grace period of that domain, which a steal of another CPU
drives.  If a resolve section that began before it is still in flight,
the steal also spins in steps of 5 us, the default
srcu_retry_check_delay.  These cases were not measured.

So a descriptor first waits for a grace period, and a pool steals only
when it runs dry.  At a low update rate, a batch costs less.  One grace
period serves many descriptors, and the writer does not wait for it.  A
steal costs more, but it caps the memory of the pool.  Without the cap,
a high update rate would need more and more descriptors.  They would no
longer fit in the L2 cache, and the cache misses would cost more than
the steals.

A pool takes 27776 bytes per possible CPU on x86_64, without
CONFIG_DEBUG_RCU_TXN.  Its two sizes have these reasons:

 - 8 records per descriptor.  The largest operation of rcu_txn_list,
   which a later commit adds, is a move.  It records 6.  The 2 spare
   records let a caller add one more edit, such as an add.
 - 64 descriptors per pool.  A benchmark capped pools at 16, 64 and 256
   descriptors, with bursts of 32 and of 512 updates.  A cap of 64 was
   faster than a cap of 16, by 20 to 50 ns per add and delete pair.  A
   cap of 256 was no faster, for four times the memory.

The figures below were measured in a KVM guest on an AMD EPYC 9654, with
16 CPUs.  The kernel has the default mitigations, no lockdep and no
CONFIG_DEBUG_RCU_TXN.  One writer runs bursts of 16 adds and 16 deletes
on rcu_txn_list.  Each update is one local transaction.  Two grace
periods separate the bursts, and no reader runs.  An update then takes
97 ns, the median of three boots.  With list_add_rcu() and
list_del_rcu(), it takes 6.3 ns.  A steal takes about 180 ns, with a
writer that never pauses.

These nine KUnit tests are added:

 - local_commit, local_over_cap and local_debug_second: the limits
   above, and the warnings.
 - local_recycle: three bursts of half a pool do not steal.
 - local_order: a handle gets the descriptor that came back last.
 - local_steal: 512 commits in a row, eight times the pool, steal.
 - local_steal_waits: a reader on another CPU holds a proxy of a local
   descriptor in an open resolve section.  The writer then commits
   enough to steal that descriptor.  The reader must still resolve the
   proxy to the first commit's new target.  The comment of the test has
   the diagram.
 - local_reuse (slow): as resolve_reuse, with the descriptors of a pool,
   against four readers.  It uses the harness of resolve_reuse.
 - local_atomic: bursts under a raw spinlock with interrupts off, and
   under a bit spinlock, steals included.

Each of these bugs was injected on its own, and the suite run three
times:

 - A steal that does not wait.  local_steal_waits fails each time: its
   reader resolves the proxy to a later round's target.  local_reuse
   passes.
 - A commit that puts its descriptor back in the free list at once.
   local_reuse fails each time: its readers read a reused record.
   local_steal_waits fails too, because the pool never runs dry, so no
   steal happens.
 - A batch reused before its callback ran.  local_steal_waits and
   local_reuse fail, because no steal happens.

The KUnit suite has 46 cases at this commit.  It passes on x86_64 under
QEMU/KVM with 4 CPUs.  The kernel has PROVE_LOCKING,
PROVE_RAW_LOCK_NESTING, DEBUG_ATOMIC_SLEEP and DEBUG_RCU_TXN.  It passes
with and without PREEMPT_RT.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/rcu_txn.h   |  96 +++++--
 lib/Kconfig.debug         |   7 +-
 lib/rcu_txn.c             | 556 ++++++++++++++++++++++++++++++++++++-
 lib/rcu_txn_internal.h    |  17 ++
 lib/tests/rcu_txn_kunit.c | 565 ++++++++++++++++++++++++++++++++++++++
 5 files changed, 1208 insertions(+), 33 deletions(-)

diff --git a/include/linux/rcu_txn.h b/include/linux/rcu_txn.h
index 8bd87cac5235..e9496ab8decd 100644
--- a/include/linux/rcu_txn.h
+++ b/include/linux/rcu_txn.h
@@ -69,8 +69,11 @@
  * load.  On weakly-ordered hardware, its two loads may be reordered.  It
  * can find the new target in N->prev, and then the old target in N->next.
  *
- * The selector never goes back from 1 to 0.  It is one word, written once
- * (0 -> 1).
+ * The selector never goes back from 1 to 0 for the readers of a
+ * transaction.  It is one word, written once (0 -> 1).  A descriptor of a
+ * pool is reused, and its selector is then set to 0 again.  No reader of the
+ * earlier transaction can still reach it by then: see "Readers and reclaim".
+ * To readers, it is a new object.
  *
  * Store-release / load-acquire pairs
  * ----------------------------------
@@ -131,15 +134,22 @@
  * Once a commit has settled every slot it installed a proxy in, its descriptor
  * can be reclaimed in either of two ways:
  *
- *   - After a grace period, as rcu_txn_commit() does with kfree_rcu().  The
- *     grace period waits for the resolve sections in flight, because each is
- *     an RCU read-side critical section.
- *
- *   - Once a call to __rcu_txn_synchronize_resolve() made after the settle
- *     returns, without a grace period.  It waits for the resolve sections in
- *     flight with synchronize_srcu_atomic().  The sections are short, so this
- *     wait spins and its caller need not sleep.  This function is internal
- *     to lib/: see lib/rcu_txn_internal.h and lib/rcu_txn.c.
+ *   - After a grace period.  rcu_txn_commit() frees an allocated descriptor
+ *     with kfree_rcu().  A local handle's descriptor goes back to its pool.
+ *     The pool reuses it once a callback queued with call_rcu_hurry() ran.  In
+ *     both cases, the grace period waits for the resolve sections in flight,
+ *     because each is an RCU read-side critical section.
+ *
+ *   - Without an RCU grace period, by a steal.  A pool with no free
+ *     descriptor takes back the descriptors that wait for a grace period.
+ *     It reuses them once a call to __rcu_txn_synchronize_resolve(), made
+ *     after their settle, returns.  That call waits for a grace period of the
+ *     SRCU domain of the resolve sections, with synchronize_srcu_atomic().
+ *     The sections are short, so this grace period ends much sooner than an
+ *     RCU one, and its caller spins without sleeping.  The function is
+ *     internal to lib/: see lib/rcu_txn_internal.h.  See "Local
+ *     transactions" in lib/rcu_txn.c for the steal and for what its wait
+ *     costs.
  *
  * Allocation
  * ----------
@@ -162,6 +172,10 @@
  * the allocator cannot be called there.  On PREEMPT_RT, this also holds
  * under a bit spinlock.  So code that may run on PREEMPT_RT also reserves
  * before it takes a bit spinlock.
+ *
+ * A transaction of at most RCU_TXN_LOCAL_CAP records that must not fail is
+ * initialized with rcu_txn_init_local() instead.  Its descriptor comes from
+ * its CPU's pool.  See rcu_txn_init_local() in lib/rcu_txn.c for its limits.
  */
 
 #include <linux/bug.h>
@@ -239,6 +253,14 @@
  *   - test the return value of each record(), and stop at the first failure;
  *   - update its own data only after commit() has returned 0.
  *
+ * A local handle allocates nothing.  It still enters the OOM state on a bug of
+ * its caller, with a warning: see rcu_txn_init_local().  The bugs are:
+ *
+ *   - a record or a reserve beyond RCU_TXN_LOCAL_CAP;
+ *   - an rcu_txn_init_local() from NMI;
+ *   - an rcu_txn_init_local() on a CPU whose open local handles hold its
+ *     whole pool.
+ *
  * Each record carries its own tag: see rcu_txn_record().
  */
 
@@ -314,6 +336,7 @@ struct rcu_txn {
 	gfp_t gfp;			/* for the descriptor */
 	enum rcu_txn_state state;
 	bool disjoint;			/* declared slot-disjoint */
+	bool local;			/* see rcu_txn_init_local() */
 #ifdef CONFIG_DEBUG_RCU_TXN
 	/* Task and context level that initialized and must drive the handle. */
 	struct task_struct *owner;
@@ -664,6 +687,12 @@ static inline void rcu_txn_init(struct rcu_txn *t, gfp_t gfp)
 	__rcu_txn_excl_claim(t);
 }
 
+/* A local transaction holds at most this many records. */
+#define RCU_TXN_LOCAL_CAP	8
+
+/* See lib/rcu_txn.c. */
+void rcu_txn_init_local(struct rcu_txn *t);
+
 /*
  * Move the handle's records to a new descriptor holding at least @cap of them.
  * PREPARE only.  Return false if it cannot allocate.  The handle is then in
@@ -710,20 +739,28 @@ static inline bool rcu_txn_reserve(struct rcu_txn *t, unsigned int cap)
 /* Free a descriptor that installed no proxy: see lib/rcu_txn.c. */
 void __rcu_txn_free_desc(struct rcu_txn_desc *desc);
 
+/* Put a local descriptor that installed no proxy back in its pool. */
+void __rcu_txn_local_put(struct rcu_txn_desc *desc);
+
 /*
  * Release the handle's descriptor, if it has one.  None of its proxies was
- * installed, so no grace period is owed.  The free is still deferred: see
- * __rcu_txn_free_desc().
+ * installed, so no grace period is owed.  A local handle puts its
+ * descriptor back in its pool at once.  Any other descriptor is still
+ * freed late: see __rcu_txn_free_desc().
  */
 static inline void __rcu_txn_release_desc(struct rcu_txn *t)
 {
-	if (t->desc)
+	if (!t->desc)
+		return;
+	if (t->local)
+		__rcu_txn_local_put(t->desc);
+	else
 		__rcu_txn_free_desc(t->desc);
 }
 
 /*
  * Mark the handle consumed by commit() or by cancel().  It no longer owns a
- * descriptor.  It must be initialized again before it is reused.
+ * descriptor.  A local handle enables preemption again.
  */
 static inline void __rcu_txn_done(struct rcu_txn *t)
 {
@@ -731,6 +768,8 @@ static inline void __rcu_txn_done(struct rcu_txn *t)
 	t->records = NULL;
 	t->nr = 0;
 	t->state = RCU_TXN_DONE;
+	if (t->local)
+		preempt_enable();
 }
 
 /*
@@ -1018,8 +1057,9 @@ static inline bool __rcu_txn_oom(const struct rcu_txn *t)
  * @t: the handle
  *
  * Drop the records.  Nothing is published.  The descriptor is freed as
- * described at __rcu_txn_free_desc(), in lib/rcu_txn.c.  cancel() consumes
- * the handle.
+ * described at __rcu_txn_free_desc(), in lib/rcu_txn.c.  A local handle's
+ * descriptor goes back to its pool instead, and preemption is enabled again.
+ * cancel() consumes the handle.
  *
  * A handle must end in commit() or in cancel().  A handle that is merely
  * dropped leaks its descriptor.  A handle in the OOM state may be cancelled
@@ -1042,11 +1082,13 @@ static inline void rcu_txn_cancel(struct rcu_txn *t)
 }
 
 /*
- * Install, commit and settle the first @nr records of @desc.  Then free @desc
- * after a grace period.  This is the commit of a transaction of two records
- * or more, which installs proxies.
+ * Install, commit and settle the first @nr records of @desc.  Then free
+ * @desc after a grace period.  This is the commit of a transaction of two
+ * records or more, which installs proxies.  If @local, @desc is a local
+ * handle's, and goes back to its pool instead.
  */
-void __rcu_txn_commit_desc(struct rcu_txn_desc *desc, unsigned int nr);
+void __rcu_txn_commit_desc(struct rcu_txn_desc *desc, unsigned int nr,
+			   bool local);
 
 /**
  * rcu_txn_commit() - commit a transaction
@@ -1057,15 +1099,17 @@ void __rcu_txn_commit_desc(struct rcu_txn_desc *desc, unsigned int nr);
  * the whole commit.  An empty transaction publishes nothing.  commit()
  * consumes the handle.
  *
- * The descriptor is always freed with kfree_rcu().  With two or more records,
- * a reader may still hold a proxy until then.
+ * The descriptor is freed with kfree_rcu(), whatever the number of records.
+ * A local handle's descriptor goes back to its pool instead: see
+ * rcu_txn_init_local().
  *
  * Context: The caller excludes other writers of the recorded slots.  Does not
  * sleep, and may be called under a raw or a bit spinlock.  Any context but
  * NMI: it may call kfree_rcu().
  * Return: 0 on success.  -ENOMEM if a reserve() or a record() of this
- * transaction failed: nothing is published then.  -EINVAL, with a warning,
- * if the handle was already consumed.
+ * transaction failed: nothing is published then.  A local handle also
+ * returns -ENOMEM after one of the bugs listed at rcu_txn_init_local().
+ * -EINVAL, with a warning, if the handle was already consumed.
  */
 static inline int rcu_txn_commit(struct rcu_txn *t)
 {
@@ -1089,7 +1133,7 @@ static inline int rcu_txn_commit(struct rcu_txn *t)
 		}
 		__rcu_txn_release_desc(t);
 	} else {
-		__rcu_txn_commit_desc(t->desc, nr);
+		__rcu_txn_commit_desc(t->desc, nr, t->local);
 	}
 	__rcu_txn_done(t);
 	return 0;
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index c85886fcf287..0930efedaea9 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2902,9 +2902,10 @@ config DEBUG_RCU_TXN
 	  comment in that header.
 
 	  This adds two owner fields to every transaction handle.  It adds a
-	  pairwise scan of the records to every commit of two records or more.
-	  On a handle declared disjoint, it also scans the records at every
-	  load and record_chain.
+	  pairwise scan of the records to every commit of two records or
+	  more.  On a handle declared disjoint, it also scans the records at
+	  every load and record_chain.  It counts the open local handles of
+	  each context on each CPU.
 
 	  Say N unless you are debugging a user of RCU pseudo-transactions.
 
diff --git a/lib/rcu_txn.c b/lib/rcu_txn.c
index d395cd51f70b..34f67dd19347 100644
--- a/lib/rcu_txn.c
+++ b/lib/rcu_txn.c
@@ -5,24 +5,31 @@
  * Copyright (C) 2026 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
  *
  * The inline paths are in <linux/rcu_txn.h>.  This file holds the code that
- * allocates a transaction's descriptor.  It also holds the commit that installs
- * proxies, and the resolve sections in which readers read them.
+ * allocates a transaction's descriptor or takes it from a pool.  It also holds
+ * the commit that installs proxies, and the resolve sections in which readers
+ * read them.
  */
 
 #include <kunit/visibility.h>
 #include <linux/align.h>
 #include <linux/bug.h>
 #include <linux/cache.h>
+#include <linux/container_of.h>
+#include <linux/cpumask.h>
 #include <linux/delay.h>
 #include <linux/export.h>
 #include <linux/hardirq.h>
 #include <linux/irqflags.h>
 #include <linux/math.h>
 #include <linux/overflow.h>
+#include <linux/percpu.h>
+#include <linux/preempt.h>
 #include <linux/rcu_txn.h>
 #include <linux/rcupdate.h>
 #include <linux/slab.h>
+#include <linux/smp.h>
 #include <linux/srcu.h>
+#include <linux/stddef.h>
 #include <linux/string.h>
 
 #include "rcu_txn_internal.h"
@@ -130,6 +137,540 @@ void __rcu_txn_synchronize_resolve(void)
 }
 EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_synchronize_resolve);
 
+/*
+ * Local transactions
+ * ==================
+ *
+ * A local transaction allocates nothing, so its commit cannot fail for want
+ * of memory.  Its handle, initialized by rcu_txn_init_local(), takes its
+ * descriptor from its CPU's pool of RCU_TXN_LOCAL_POOL descriptors.  It
+ * stays on that CPU until its commit or cancel, which gives the descriptor
+ * back to the same pool.  The descriptors of a pool are static, in the
+ * per-CPU data.  rcu_txn_local_build() links them the first time that the
+ * CPU uses its pool.
+ *
+ * A commit that installed proxies cannot give its descriptor back for reuse
+ * at once: a reader in a resolve section may still read it.  The descriptor
+ * comes back a grace period later, in a batch.  A handle that finds no free
+ * descriptor steals instead: it waits for the resolve sections in flight,
+ * then takes back every descriptor that waits.  See "Readers and reclaim" in
+ * <linux/rcu_txn.h>.
+ *
+ * A descriptor of a pool is free, held by a handle, settled, or in a batch.
+ * A batch is a set of settled descriptors that wait for one grace period.
+ * These functions move a descriptor:
+ *
+ *   free -> held       rcu_txn_init_local().
+ *   held -> free       __rcu_txn_local_put(), for a cancel or a commit that
+ *                      installed no proxy.
+ *   held -> settled    __rcu_txn_local_retire(), for a commit that installed
+ *                      proxies, once it settled them.
+ *   settled -> batch   rcu_txn_local_queue(), if a batch is idle or done.  Its
+ *                      caller then queues the batch with call_rcu_hurry().
+ *   batch -> free      rcu_txn_local_reap(), once the callback marked the
+ *                      batch done.  This is a grace period after the settles.
+ *   settled -> free,   rcu_txn_local_steal(), when a handle finds no free
+ *   batch -> free      descriptor and no done batch holds one.  It waits in
+ *                      __rcu_txn_synchronize_resolve().
+ *
+ * Only the pool's CPU moves a descriptor, with interrupts disabled.  So these
+ * four states always hold the whole pool.  The callback of a batch moves no
+ * descriptor: it only marks the batch done.  It may run on another CPU, as
+ * with rcu_nocbs, and a hardirq may interrupt it.  Neither leaves a descriptor
+ * in transit.
+ *
+ * A pool has RCU_TXN_LOCAL_BATCHES batches.  A batch holds any number of
+ * descriptors.  While every batch is queued, settled descriptors stay
+ * settled.  The next retire or take then tries again.
+ *
+ * The pool relies on the callback of each batch to run.  A batch whose
+ * callback never runs stays queued, and its descriptors come back only
+ * through steals.  call_rcu_hurry() drops a callback in one case:
+ * instrumentation on its enqueue path calls it again from within the drain
+ * of deferred callbacks (call_rcu_defer() in kernel/rcu/tree.c).  No
+ * descriptor is lost then, but the CPU steals more often.
+ *
+ * A batch stolen from stays queued until its callback runs, because its
+ * rcu_head is still queued.  The batch is then found done and empty.
+ *
+ * The free list is a stack: rcu_txn_init_local() takes the descriptor on top.
+ * So a CPU keeps using the descriptors that it used last, and the bottom of
+ * the stack stays untouched.  Descriptors enter the stack as follows:
+ *
+ * - A cancel, or a commit that installed no proxy, puts its descriptor on
+ *   top.
+ * - rcu_txn_local_reap() puts the descriptors of a done batch on top, as a
+ *   block.  The descriptor that was settled last is on top of the block.
+ * - rcu_txn_local_steal() puts what it takes back on top.  The settled list
+ *   ends above the batches.  Within each list, the descriptor that was
+ *   settled last stays on top.
+ *
+ * A done batch is taken back when its pool reuses it to queue settled
+ * descriptors, or when the stack is empty.  Until then, a take uses the
+ * descriptors that are already in the stack.
+ *
+ * The lists are singly linked.  Each list also points to its last descriptor,
+ * so that a whole list moves in constant time.  A move writes to the last
+ * descriptor of the list that moves.  It reads no other descriptor.  A push
+ * or a pop writes only to its own descriptor and to the list.
+ *
+ * A caller must hold at most one local handle per context: task, softirq and
+ * hardirq.  CONFIG_DEBUG_RCU_TXN checks this: a second handle in one context
+ * warns.  Handles then hold at most three descriptors of a pool, and a steal
+ * finds the rest.  A handle that finds nothing is past that bound: it warns,
+ * and its commit fails.
+ *
+ * Steals
+ * ------
+ * A pool steals when its CPU takes descriptors faster than its batches come
+ * back:
+ *
+ * - A CPU that commits without a pause steals about once per
+ *   RCU_TXN_LOCAL_POOL commits that installed proxies.
+ * - Bursts of at most half a pool do not steal, if a grace period separates
+ *   them.  Early in a burst, both batches get queued.  The other
+ *   descriptors of the burst then stay settled.  The next burst queues
+ *   them, and they are free one burst after that.  So a descriptor comes
+ *   back two bursts after its use, and the pool serves two bursts at a
+ *   time.
+ *
+ * The cost of a steal is its wait, with interrupts disabled.  The wait lasts
+ * until the resolve sections in flight on every CPU are over.  Steals of
+ * several CPUs take turns: see synchronize_srcu_atomic().  So the wait grows
+ * with three things:
+ *
+ * - The number of possible CPUs.  With no section in flight, the wait sums
+ *   the counters of every possible CPU four times.
+ * - The steals of other CPUs.  A steal may wait for the end of a grace period
+ *   that another CPU drives, then drive one of its own.
+ * - The sections in flight.  If one began before the grace period, the wait
+ *   flips the index and checks the counters again.  It spins with udelay()
+ *   between checks: srcu_retry_check_delay, 5 us by default.
+ */
+
+/*
+ * A descriptor of a pool, with room for RCU_TXN_LOCAL_CAP records.  The fields
+ * that the lists of the pool use come first.  The records are aligned on
+ * RCU_TXN_RECORD_ALIGN, because a proxy is the address of a record plus a tag.
+ */
+struct rcu_txn_local_desc {
+	struct rcu_txn_local_desc *next;	/* in a list of its CPU */
+	unsigned int cpu;			/* the CPU of the pool */
+#ifdef CONFIG_DEBUG_RCU_TXN
+	unsigned char ctx;	/* enum rcu_txn_ctx of its handle */
+#endif
+	TRAILING_OVERLAP(struct rcu_txn_desc, desc, records,
+		struct rcu_txn_record __records[RCU_TXN_LOCAL_CAP];
+	);
+};
+
+static_assert(offsetof(struct rcu_txn_local_desc, __records) ==
+	      offsetof(struct rcu_txn_local_desc, desc.records));
+/* @desc is not first: its records must still be aligned. */
+static_assert(!(offsetof(struct rcu_txn_local_desc, desc.records) %
+		RCU_TXN_RECORD_ALIGN));
+
+/*
+ * A list of descriptors.  @tail is the last one.  It is valid only while the
+ * list is not empty.
+ */
+struct rcu_txn_local_list {
+	struct rcu_txn_local_desc *head;
+	struct rcu_txn_local_desc *tail;
+};
+
+enum rcu_txn_batch_state {
+	RCU_TXN_BATCH_IDLE,		/* may be queued */
+	RCU_TXN_BATCH_QUEUED,		/* its callback is pending */
+	RCU_TXN_BATCH_DONE,		/* its callback ran */
+};
+
+/* The batches of a pool.  Each one waits for its own grace period. */
+#define RCU_TXN_LOCAL_BATCHES	2
+
+/* Settled descriptors that wait for one grace period. */
+struct rcu_txn_local_batch {
+	struct rcu_head rcu;
+	struct rcu_txn_local_list descs;	/* changed by its CPU only */
+	int state;			/* the callback only stores DONE */
+};
+
+/*
+ * A CPU's pool.  It is static: RCU_TXN_LOCAL_POOL descriptors of
+ * RCU_TXN_LOCAL_CAP records, and RCU_TXN_LOCAL_BATCHES batches.  That is
+ * 27776 bytes per possible CPU on x86_64, without CONFIG_DEBUG_RCU_TXN.
+ */
+struct rcu_txn_local_cpu {
+	struct rcu_txn_local_list free;	/* a stack: see "Local transactions" */
+	/* In no batch yet.  The descriptor that was settled last is first. */
+	struct rcu_txn_local_list settled;
+	unsigned long steals;
+	bool ready;			/* rcu_txn_local_build() ran */
+#ifdef CONFIG_DEBUG_RCU_TXN
+	/* Open local handles of this CPU, per context level. */
+	unsigned int open[RCU_TXN_NR_CTX];
+#endif
+	struct rcu_txn_local_batch batch[RCU_TXN_LOCAL_BATCHES];
+	struct rcu_txn_local_desc descs[RCU_TXN_LOCAL_POOL];
+};
+
+static DEFINE_PER_CPU(struct rcu_txn_local_cpu, rcu_txn_local_cpu);
+
+/* Put @ld on top of @list. */
+static void rcu_txn_local_push(struct rcu_txn_local_list *list,
+			       struct rcu_txn_local_desc *ld)
+{
+	if (!list->head)
+		list->tail = ld;
+	ld->next = list->head;
+	list->head = ld;
+}
+
+/* Take the descriptor on top of @list.  Return NULL if @list is empty. */
+static struct rcu_txn_local_desc *
+rcu_txn_local_pop(struct rcu_txn_local_list *list)
+{
+	struct rcu_txn_local_desc *ld = list->head;
+
+	if (ld)
+		list->head = ld->next;
+	return ld;
+}
+
+/*
+ * Move every descriptor of @from to the top of @to, in the same order.  This
+ * takes constant time.
+ */
+static void rcu_txn_local_splice(struct rcu_txn_local_list *to,
+				 struct rcu_txn_local_list *from)
+{
+	if (!from->head)
+		return;
+	if (!to->head)
+		to->tail = from->tail;
+	from->tail->next = to->head;
+	to->head = from->head;
+	from->head = NULL;
+}
+
+/*
+ * Link the descriptors of this CPU's pool in its free list.  This runs once
+ * per CPU, the first time that the CPU uses its pool.  The descriptor of the
+ * lowest address ends on top.
+ */
+static void rcu_txn_local_build(struct rcu_txn_local_cpu *lc)
+{
+	unsigned int i;
+
+	for (i = RCU_TXN_LOCAL_POOL; i-- > 0; ) {
+		struct rcu_txn_local_desc *ld = &lc->descs[i];
+
+		ld->desc.cap = RCU_TXN_LOCAL_CAP;
+		ld->cpu = smp_processor_id();
+		rcu_txn_local_push(&lc->free, ld);
+	}
+	lc->ready = true;
+}
+
+static void rcu_txn_local_batch_done(struct rcu_head *rcu)
+{
+	struct rcu_txn_local_batch *b =
+			container_of(rcu, struct rcu_txn_local_batch, rcu);
+
+	/*
+	 * This runs a grace period after the settles of the batch's
+	 * descriptors.  Store-release (D) pairs with the load-acquire (C) of
+	 * rcu_txn_local_reap().
+	 */
+	smp_store_release(&b->state, RCU_TXN_BATCH_DONE);
+}
+
+/*
+ * If the callback of @b ran, move its descriptors to the top of the free list
+ * and make @b idle.  Return true if @b is idle.
+ */
+static bool rcu_txn_local_reap(struct rcu_txn_local_cpu *lc,
+			       struct rcu_txn_local_batch *b)
+{
+	/* Load-acquire (C) pairs with (D) of rcu_txn_local_batch_done(). */
+	switch (smp_load_acquire(&b->state)) {
+	case RCU_TXN_BATCH_IDLE:
+		return true;
+	case RCU_TXN_BATCH_DONE:
+		rcu_txn_local_splice(&lc->free, &b->descs);
+		WRITE_ONCE(b->state, RCU_TXN_BATCH_IDLE);
+		return true;
+	}
+	return false;
+}
+
+/*
+ * Move every settled descriptor to one batch, if a batch is idle, and mark
+ * that batch queued.  Return the batch.  The caller must then pass it to
+ * rcu_txn_local_call_rcu().  Return NULL if no batch is idle.  The descriptors
+ * then stay settled: the next retire or take tries again.
+ */
+static noinline struct rcu_txn_local_batch *
+__rcu_txn_local_queue(struct rcu_txn_local_cpu *lc)
+{
+	unsigned int i;
+
+	for (i = 0; i < RCU_TXN_LOCAL_BATCHES; i++) {
+		struct rcu_txn_local_batch *b = &lc->batch[i];
+
+		if (!rcu_txn_local_reap(lc, b))
+			continue;
+		rcu_txn_local_splice(&b->descs, &lc->settled);
+		WRITE_ONCE(b->state, RCU_TXN_BATCH_QUEUED);
+		return b;
+	}
+	return NULL;
+}
+
+/*
+ * Call __rcu_txn_local_queue() unless every batch is queued.  In a burst of
+ * commits, every batch is queued for most calls.  This test then saves a
+ * function call.
+ *
+ * A batch whose callback runs right after the test is not seen as done.  Its
+ * descriptors stay where they are: the next retire or take tries again.
+ */
+static inline struct rcu_txn_local_batch *
+rcu_txn_local_queue(struct rcu_txn_local_cpu *lc)
+{
+	unsigned int i;
+
+	for (i = 0; i < RCU_TXN_LOCAL_BATCHES; i++) {
+		if (READ_ONCE(lc->batch[i].state) != RCU_TXN_BATCH_QUEUED)
+			return __rcu_txn_local_queue(lc);
+	}
+	return NULL;
+}
+
+/*
+ * Queue the callback of @b, which rcu_txn_local_queue() returned, once the
+ * caller has restored the interrupt state.  With interrupts disabled and
+ * CONFIG_RCU_DEFER, call_rcu_hurry() only stages the callback for an
+ * irq_work, which costs an interrupt.  A caller that was entered with
+ * interrupts disabled still pays that.  @b may be NULL.
+ *
+ * So an interrupt may run on this CPU between rcu_txn_local_queue() and this
+ * call.  That is safe:
+ *
+ * - The interrupt does not queue @b again: it finds @b queued.  It may steal
+ *   the descriptors of @b, but a steal does not use the rcu_head of @b.
+ * - @b is not marked done before a grace period covers each of its
+ *   descriptors.  Its callback cannot run before this call.  And no
+ *   descriptor enters @b while it is queued, so each one was settled before
+ *   this call.
+ * - The task does not leave the pool's CPU before this call.  The handle
+ *   keeps preemption disabled until its commit or cancel returns.
+ */
+static void rcu_txn_local_call_rcu(struct rcu_txn_local_batch *b)
+{
+	/* Not lazy: a pool waits for these. */
+	if (b)
+		call_rcu_hurry(&b->rcu, rcu_txn_local_batch_done);
+}
+
+/*
+ * Take back every descriptor that waits for a grace period, without waiting
+ * for one.  Wait for the resolve sections in flight instead.  Each descriptor
+ * was settled on this CPU before that wait.
+ */
+static void rcu_txn_local_steal(struct rcu_txn_local_cpu *lc)
+{
+	struct rcu_txn_local_list stolen = { };
+	unsigned int i;
+
+	/* The settled list goes last, so that it ends on top. */
+	for (i = 0; i < RCU_TXN_LOCAL_BATCHES; i++)
+		rcu_txn_local_splice(&stolen, &lc->batch[i].descs);
+	rcu_txn_local_splice(&stolen, &lc->settled);
+	if (!stolen.head)
+		return;
+	__rcu_txn_synchronize_resolve();
+	rcu_txn_local_splice(&lc->free, &stolen);
+	WRITE_ONCE(lc->steals, lc->steals + 1);
+}
+
+/*
+ * Take a descriptor from this CPU's pool.  The caller disables interrupts.
+ * Return NULL if handles hold the whole pool.  Set @queued to the batch that
+ * this queued, or to NULL: see rcu_txn_local_queue().
+ */
+static struct rcu_txn_local_desc *
+rcu_txn_local_take(struct rcu_txn_local_cpu *lc,
+		   struct rcu_txn_local_batch **queued)
+{
+	unsigned int i;
+
+	*queued = NULL;
+	if (unlikely(!lc->ready))
+		rcu_txn_local_build(lc);
+	/* Descriptors settled while every batch was queued. */
+	if (lc->settled.head)
+		*queued = rcu_txn_local_queue(lc);
+	for (i = 0; !lc->free.head && i < RCU_TXN_LOCAL_BATCHES; i++)
+		rcu_txn_local_reap(lc, &lc->batch[i]);
+	if (!lc->free.head)
+		rcu_txn_local_steal(lc);
+	/* The top of the stack: the descriptor that came back last. */
+	return rcu_txn_local_pop(&lc->free);
+}
+
+#ifdef CONFIG_DEBUG_RCU_TXN
+/*
+ * Count the handle that takes @ld, at its context level.  Warn if that level
+ * already holds a local handle on this CPU.  The caller disables interrupts.
+ */
+static void rcu_txn_local_debug_open(struct rcu_txn_local_cpu *lc,
+				     struct rcu_txn_local_desc *ld)
+{
+	ld->ctx = __rcu_txn_ctx();
+	WARN(lc->open[ld->ctx]++,
+	     "rcu_txn: second local handle in one context on CPU %u -- task, softirq and hardirq may each hold one\n",
+	     ld->cpu);
+}
+
+/* The handle that took @ld gives it back.  The caller disables interrupts. */
+static void rcu_txn_local_debug_close(struct rcu_txn_local_cpu *lc,
+				      struct rcu_txn_local_desc *ld)
+{
+	lc->open[ld->ctx]--;
+}
+#else
+static void rcu_txn_local_debug_open(struct rcu_txn_local_cpu *lc,
+				     struct rcu_txn_local_desc *ld)
+{
+}
+
+static void rcu_txn_local_debug_close(struct rcu_txn_local_cpu *lc,
+				      struct rcu_txn_local_desc *ld)
+{
+}
+#endif
+
+/**
+ * rcu_txn_init_local() - initialize a transaction handle that allocates nothing
+ * @t: the handle
+ *
+ * Use it for a transaction that must not fail for want of memory, such as a
+ * removal on a teardown path.  Nothing is allocated: the descriptor comes
+ * from this CPU's pool, and rcu_txn_commit() or rcu_txn_cancel() gives it
+ * back.  So rcu_txn_record() cannot fail, and rcu_txn_commit() cannot return
+ * -ENOMEM, except after one of the bugs listed below.  The transaction holds
+ * at most RCU_TXN_LOCAL_CAP records.
+ *
+ * rcu_txn_init_local() may spin with interrupts disabled.  When its pool has
+ * no free descriptor, it steals.  It waits until the resolve sections in
+ * flight are over.  Then it takes back the descriptors that wait for a grace
+ * period.  See "Steals", under "Local transactions" in rcu_txn.c.
+ *
+ * Preemption stays disabled until the commit or the cancel.  The writer must
+ * not sleep before then.  It may take or hold a lock that never sleeps, such
+ * as a raw spinlock or a bit spinlock.  A CPU's task, softirq and hardirq
+ * contexts may each hold one local handle at a time.  CONFIG_DEBUG_RCU_TXN
+ * warns about a second one.
+ *
+ * Each of these is a bug.  It warns and puts the handle in the OOM state.
+ * Its commit then publishes nothing, and returns -ENOMEM:
+ *
+ * - a record or a reserve beyond RCU_TXN_LOCAL_CAP;
+ * - a call from NMI;
+ * - a CPU whose open local handles hold its whole pool.
+ *
+ * Context: Any but NMI.  Disables preemption until commit or cancel.
+ */
+void rcu_txn_init_local(struct rcu_txn *t)
+{
+	struct rcu_txn_local_batch *queued;
+	struct rcu_txn_local_cpu *lc;
+	struct rcu_txn_local_desc *ld;
+	unsigned long flags;
+
+	rcu_txn_init(t, GFP_NOWAIT);	/* unused: the handle never grows */
+	t->local = true;
+	preempt_disable();		/* commit or cancel enables it again */
+	/* An NMI may have interrupted a change to this CPU's pool. */
+	if (WARN_ON_ONCE(in_nmi())) {
+		t->state = RCU_TXN_OOM;
+		return;
+	}
+	local_irq_save(flags);
+	lc = this_cpu_ptr(&rcu_txn_local_cpu);
+	ld = rcu_txn_local_take(lc, &queued);
+	if (ld)
+		rcu_txn_local_debug_open(lc, ld);
+	local_irq_restore(flags);
+	rcu_txn_local_call_rcu(queued);
+	/* This CPU's handles hold its whole pool. */
+	if (WARN_ON_ONCE(!ld)) {
+		t->state = RCU_TXN_OOM;
+		return;
+	}
+	__rcu_txn_group_init(&ld->desc.group);
+	t->desc = &ld->desc;
+	t->records = ld->desc.records;
+	t->cap = RCU_TXN_LOCAL_CAP;
+}
+EXPORT_SYMBOL_GPL(rcu_txn_init_local);
+
+static struct rcu_txn_local_desc *rcu_txn_local_of(struct rcu_txn_desc *desc)
+{
+	struct rcu_txn_local_desc *ld =
+			container_of(desc, struct rcu_txn_local_desc, desc);
+
+	/* Its handle kept preemption disabled since it took the descriptor. */
+	RCU_TXN_WARN_ON(ld->cpu != smp_processor_id());
+	return ld;
+}
+
+/* See <linux/rcu_txn.h>. */
+void __rcu_txn_local_put(struct rcu_txn_desc *desc)
+{
+	struct rcu_txn_local_desc *ld = rcu_txn_local_of(desc);
+	struct rcu_txn_local_cpu *lc;
+	unsigned long flags;
+
+	local_irq_save(flags);
+	lc = this_cpu_ptr(&rcu_txn_local_cpu);
+	rcu_txn_local_debug_close(lc, ld);
+	rcu_txn_local_push(&lc->free, ld);
+	local_irq_restore(flags);
+}
+EXPORT_SYMBOL_GPL(__rcu_txn_local_put);
+
+/* See rcu_txn_internal.h. */
+void __rcu_txn_local_retire(struct rcu_txn_desc *desc)
+{
+	struct rcu_txn_local_desc *ld = rcu_txn_local_of(desc);
+	struct rcu_txn_local_batch *queued;
+	struct rcu_txn_local_cpu *lc;
+	unsigned long flags;
+
+	local_irq_save(flags);
+	lc = this_cpu_ptr(&rcu_txn_local_cpu);
+	rcu_txn_local_debug_close(lc, ld);
+	rcu_txn_local_push(&lc->settled, ld);
+	queued = rcu_txn_local_queue(lc);
+	local_irq_restore(flags);
+	rcu_txn_local_call_rcu(queued);
+}
+EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_local_retire);
+
+/* The steals of every pool so far. */
+unsigned long __rcu_txn_local_steals(void)
+{
+	unsigned long steals = 0;
+	int cpu;
+
+	for_each_possible_cpu(cpu)
+		steals += READ_ONCE(per_cpu_ptr(&rcu_txn_local_cpu, cpu)->steals);
+	return steals;
+}
+EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_local_steals);
+
 /*
  * Allocate a transaction descriptor for at least @cap records, with its flip
  * group initialized.  Its capacity is what the allocation holds, which may be
@@ -195,6 +736,9 @@ bool __rcu_txn_resize(struct rcu_txn *t, unsigned int cap)
 {
 	struct rcu_txn_desc *desc;
 
+	/* A local handle has RCU_TXN_LOCAL_CAP records, and no more. */
+	if (WARN_ON_ONCE(t->local))
+		goto fail;
 	desc = rcu_txn_desc_alloc(cap, t->gfp);
 	if (!desc)
 		goto fail;
@@ -222,7 +766,8 @@ bool __rcu_txn_grow(struct rcu_txn *t)
 EXPORT_SYMBOL_GPL(__rcu_txn_grow);
 
 /* See <linux/rcu_txn.h>. */
-void __rcu_txn_commit_desc(struct rcu_txn_desc *desc, unsigned int nr)
+void __rcu_txn_commit_desc(struct rcu_txn_desc *desc, unsigned int nr,
+			   bool local)
 {
 	struct rcu_txn_record *records = desc->records;
 	unsigned int i;
@@ -241,6 +786,9 @@ void __rcu_txn_commit_desc(struct rcu_txn_desc *desc, unsigned int nr)
 		__rcu_txn_record_settle(&records[i]);
 	}
 	/* A reader may still hold a proxy, which points into the descriptor. */
-	kfree_rcu(desc, rcu_head);
+	if (local)
+		__rcu_txn_local_retire(desc);
+	else
+		kfree_rcu(desc, rcu_head);
 }
 EXPORT_SYMBOL_GPL(__rcu_txn_commit_desc);
diff --git a/lib/rcu_txn_internal.h b/lib/rcu_txn_internal.h
index f34ed384e5c9..7c5b1dc9f424 100644
--- a/lib/rcu_txn_internal.h
+++ b/lib/rcu_txn_internal.h
@@ -74,6 +74,23 @@ void __rcu_txn_set_resolve_delay(unsigned int us);
  */
 void __rcu_txn_synchronize_resolve(void);
 
+/*
+ * The number of descriptors in a CPU's pool, for local transactions.  It
+ * covers the open handles of every context of that CPU, and the descriptors
+ * that wait for a grace period.  See "Local transactions" in lib/rcu_txn.c.
+ */
+#define RCU_TXN_LOCAL_POOL	64
+
+/*
+ * Give a local handle's descriptor back to its pool.  All its proxies must be
+ * settled.  The descriptor is free again a grace period later, or earlier if a
+ * steal takes it back.
+ */
+void __rcu_txn_local_retire(struct rcu_txn_desc *desc);
+
+/* Return the number of steals so far, summed over every CPU. */
+unsigned long __rcu_txn_local_steals(void);
+
 static inline void __rcu_txn_group_init(struct rcu_txn_group *group)
 {
 	group->selector = 0;
diff --git a/lib/tests/rcu_txn_kunit.c b/lib/tests/rcu_txn_kunit.c
index 479043c08b28..89a3ab75db89 100644
--- a/lib/tests/rcu_txn_kunit.c
+++ b/lib/tests/rcu_txn_kunit.c
@@ -1487,6 +1487,562 @@ static void rcu_txn_test_resolve_reuse_delayed(struct kunit *test)
 	KUNIT_EXPECT_GT(test, proxies, 0);
 }
 
+/*
+ * Local transactions
+ * ==================
+ *
+ * A local handle takes its descriptor from its CPU's pool.  After a commit
+ * that installed proxies, the descriptor is free again a grace period
+ * later, or earlier if a steal takes it back.  After a cancel, it is free
+ * at once.  See lib/rcu_txn.c.
+ */
+
+/* In a local handle, commit slot i from REUSE_V(i, k - 1) to REUSE_V(i, k). */
+static void local_commit(void __rcu **slot, unsigned long k)
+{
+	struct rcu_txn txn;
+	int i;
+
+	rcu_txn_init_local(&txn);
+	/* Each round records the slots the other way round. */
+	for (i = 0; i < 2; i++) {
+		int j = (k & 1) ? 1 - i : i;
+
+		rcu_txn_record(&txn, &slot[j], REUSE_V(j, k - 1),
+			       REUSE_V(j, k), TAG);
+	}
+	rcu_txn_commit(&txn);
+}
+
+/*
+ * Leave this CPU's pool with each descriptor free, or in a batch whose callback
+ * ran.  Earlier tests may have left settled descriptors in no batch: a commit
+ * queues them, with its own.  The caller keeps to its CPU.
+ */
+static void local_drain(void)
+{
+	void __rcu *d[2];
+
+	RCU_INIT_POINTER(d[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(d[1], REUSE_V(1, 0));
+	rcu_barrier();
+	local_commit(d, 1);
+	rcu_barrier();
+}
+
+/*
+ * A local handle runs with preemption disabled, and its commit or cancel
+ * enables it again.  RCU_TXN_LOCAL_CAP records fit.  The address of each
+ * record has the tag bits clear.
+ */
+static void rcu_txn_test_local_commit(struct kunit *test)
+{
+	void __rcu *slots[RCU_TXN_LOCAL_CAP];
+	void __rcu *s[2];
+	int count = preempt_count(), within[3];
+	struct rcu_txn txn;
+	bool all_recorded, aligned;
+	int err[3];
+
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+
+	/* Two records: the descriptor waits for the readers of its proxies. */
+	rcu_txn_init_local(&txn);
+	within[0] = preempt_count();
+	rcu_txn_record(&txn, &s[0], REUSE_V(0, 0), REUSE_V(0, 1), TAG);
+	rcu_txn_record(&txn, &s[1], REUSE_V(1, 0), REUSE_V(1, 1), TAG);
+	err[0] = rcu_txn_commit(&txn);
+	KUNIT_EXPECT_EQ(test, preempt_count(), count);
+
+	/* One record, then a cancel: the descriptor goes back at once. */
+	rcu_txn_init_local(&txn);
+	within[1] = preempt_count();
+	rcu_txn_record(&txn, &s[0], REUSE_V(0, 1), REUSE_V(0, 2), TAG);
+	err[1] = rcu_txn_commit(&txn);
+	KUNIT_EXPECT_EQ(test, preempt_count(), count);
+	rcu_txn_init_local(&txn);
+	rcu_txn_record(&txn, &s[1], REUSE_V(1, 1), T(0), TAG);
+	rcu_txn_cancel(&txn);
+	KUNIT_EXPECT_EQ(test, preempt_count(), count);
+
+	/* As many records as a local handle holds. */
+	rcu_txn_init_local(&txn);
+	within[2] = preempt_count();
+	aligned = txn.cap == RCU_TXN_LOCAL_CAP && records_aligned(&txn);
+	all_recorded = record_all(&txn, slots, RCU_TXN_LOCAL_CAP);
+	err[2] = rcu_txn_commit(&txn);
+	KUNIT_EXPECT_EQ(test, preempt_count(), count);
+
+	KUNIT_EXPECT_EQ(test, err[0], 0);
+	KUNIT_EXPECT_EQ(test, err[1], 0);
+	KUNIT_EXPECT_EQ(test, err[2], 0);
+	KUNIT_EXPECT_TRUE(test, all_recorded);
+	KUNIT_EXPECT_TRUE(test, aligned);
+	KUNIT_EXPECT_TRUE(test, all_settled(slots, RCU_TXN_LOCAL_CAP));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]), REUSE_V(0, 2));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]), REUSE_V(1, 1));
+	if (IS_ENABLED(CONFIG_PREEMPT_COUNT)) {
+		KUNIT_EXPECT_EQ(test, within[0], count + 1);
+		KUNIT_EXPECT_EQ(test, within[1], count + 1);
+		KUNIT_EXPECT_EQ(test, within[2], count + 1);
+	}
+}
+
+/*
+ * A local handle does not grow.  A record past RCU_TXN_LOCAL_CAP warns and
+ * makes the handle OOM, and so does a reserve.  Its commit then publishes
+ * nothing.
+ */
+static void rcu_txn_test_local_over_cap(struct kunit *test)
+{
+	void __rcu *slots[RCU_TXN_LOCAL_CAP + 1];
+	int count = preempt_count(), err[2];
+	struct rcu_txn txn;
+	bool recorded, reserved;
+	unsigned int i;
+
+	kunit_warning_suppress(test) {
+		rcu_txn_init_local(&txn);
+		recorded = record_all(&txn, slots, RCU_TXN_LOCAL_CAP + 1);
+		err[0] = rcu_txn_commit(&txn);
+		EXPECT_ONE_WARNING(test);
+	}
+	KUNIT_EXPECT_FALSE(test, recorded);
+	KUNIT_EXPECT_EQ(test, err[0], -ENOMEM);
+	for (i = 0; i <= RCU_TXN_LOCAL_CAP; i++)
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(slots[i]), T(i));
+	KUNIT_EXPECT_EQ(test, preempt_count(), count);
+
+	kunit_warning_suppress(test) {
+		rcu_txn_init_local(&txn);
+		reserved = rcu_txn_reserve(&txn, RCU_TXN_LOCAL_CAP + 1);
+		err[1] = rcu_txn_commit(&txn);
+		EXPECT_ONE_WARNING(test);
+	}
+	KUNIT_EXPECT_FALSE(test, reserved);
+	KUNIT_EXPECT_EQ(test, err[1], -ENOMEM);
+	KUNIT_EXPECT_EQ(test, preempt_count(), count);
+}
+
+/*
+ * A context may hold one local handle at a time.  CONFIG_DEBUG_RCU_TXN warns
+ * when the task opens a second one.  Both handles still commit.  A handle
+ * opened after both commits does not warn.
+ */
+static void rcu_txn_test_local_debug_second(struct kunit *test)
+{
+	struct rcu_txn txn[2];
+	void __rcu *s[2];
+	int err[2];
+
+	need_debug(test);
+	RCU_INIT_POINTER(s[0], T(0));
+	RCU_INIT_POINTER(s[1], T(1));
+	kunit_warning_suppress(test) {
+		rcu_txn_init_local(&txn[0]);
+		rcu_txn_init_local(&txn[1]);
+		rcu_txn_record(&txn[0], &s[0], T(0), T(10), TAG);
+		rcu_txn_record(&txn[1], &s[1], T(1), T(11), TAG);
+		err[1] = rcu_txn_commit(&txn[1]);
+		err[0] = rcu_txn_commit(&txn[0]);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	kunit_warning_suppress(test) {
+		rcu_txn_init_local(&txn[0]);
+		rcu_txn_cancel(&txn[0]);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_EQ(test, err[0], 0);
+	KUNIT_EXPECT_EQ(test, err[1], 0);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]), T(10));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]), T(11));
+}
+
+/*
+ * Commits spaced by grace periods find their descriptors back without a
+ * steal.  Each burst takes half its CPU's pool.  A burst leaves most of its
+ * descriptors settled, in no batch.  The next burst queues them, so they are
+ * free one burst after that.  Before each burst, rcu_barrier() has run the
+ * callbacks of the previous one.
+ */
+static void rcu_txn_test_local_recycle(struct kunit *test)
+{
+	unsigned long k = 0, steals;
+	void __rcu *s[2];
+	int round, i;
+
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+
+	migrate_disable();
+	local_drain();
+	steals = __rcu_txn_local_steals();
+	for (round = 0; round < 3; round++) {
+		for (i = 0; i < RCU_TXN_LOCAL_POOL / 2; i++)
+			local_commit(s, ++k);
+		rcu_barrier();
+	}
+	steals = __rcu_txn_local_steals() - steals;
+	migrate_enable();
+
+	KUNIT_EXPECT_EQ(test, steals, 0);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]), REUSE_V(0, k));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]), REUSE_V(1, k));
+}
+
+/* Record both slots in @txn, an open local handle, and commit it. */
+static void local_commit_open(struct rcu_txn *txn, void __rcu **slot,
+			      unsigned long k)
+{
+	int i;
+
+	for (i = 0; i < 2; i++)
+		rcu_txn_record(txn, &slot[i], REUSE_V(i, k - 1), REUSE_V(i, k),
+			       TAG);
+	rcu_txn_commit(txn);
+}
+
+/*
+ * The free list of a pool is a stack.  rcu_txn_init_local() takes the
+ * descriptor that came back last:
+ *
+ * - Two cancels put back A, then B.  The next two handles get B, then A.
+ * - The batch of B is done, and the pool takes it back.  The next handle gets
+ *   B, before the older free descriptors.
+ * - C, then D, are settled and go in one batch.  The batch is done, and the
+ *   pool takes it back.  The next two handles get D, then C.
+ *
+ * The task holds two local handles at a time, to take two descriptors.
+ * CONFIG_DEBUG_RCU_TXN warns about each second handle: four times.
+ */
+static void rcu_txn_test_local_order(struct kunit *test)
+{
+	unsigned int warnings = IS_ENABLED(CONFIG_DEBUG_RCU_TXN) ? 4 : 0;
+	struct rcu_txn_desc *a, *b, *c, *d, *got[5];
+	unsigned long flags, k = 0;
+	struct rcu_txn txn[2];
+	void __rcu *s[2];
+
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+
+	migrate_disable();
+	local_drain();
+	kunit_warning_suppress(test) {
+		rcu_txn_init_local(&txn[0]);
+		rcu_txn_init_local(&txn[1]);
+		a = txn[0].desc;
+		b = txn[1].desc;
+		rcu_txn_cancel(&txn[0]);
+		rcu_txn_cancel(&txn[1]);
+		rcu_txn_init_local(&txn[0]);
+		rcu_txn_init_local(&txn[1]);
+		got[0] = txn[0].desc;
+		got[1] = txn[1].desc;
+
+		/*
+		 * No grace period ends while interrupts are disabled.  So B
+		 * and A each go in a batch, and both batches stay queued.  C
+		 * and D then stay settled.
+		 */
+		local_irq_save(flags);
+		local_commit_open(&txn[0], s, ++k);
+		local_commit_open(&txn[1], s, ++k);
+		rcu_txn_init_local(&txn[0]);
+		rcu_txn_init_local(&txn[1]);
+		c = txn[0].desc;
+		d = txn[1].desc;
+		local_commit_open(&txn[0], s, ++k);
+		local_commit_open(&txn[1], s, ++k);
+		local_irq_restore(flags);
+		rcu_barrier();
+
+		/* This queues C and D in the batch of B, and takes B back. */
+		rcu_txn_init_local(&txn[0]);
+		got[2] = txn[0].desc;
+		rcu_txn_cancel(&txn[0]);
+		rcu_barrier();
+
+		/* This commit queues B in the batch of C and D. */
+		rcu_txn_init_local(&txn[0]);
+		local_commit_open(&txn[0], s, ++k);
+		rcu_txn_init_local(&txn[0]);
+		rcu_txn_init_local(&txn[1]);
+		got[3] = txn[0].desc;
+		got[4] = txn[1].desc;
+		rcu_txn_cancel(&txn[0]);
+		rcu_txn_cancel(&txn[1]);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, warnings);
+	}
+	migrate_enable();
+
+	KUNIT_EXPECT_PTR_NE(test, a, b);
+	KUNIT_EXPECT_PTR_NE(test, c, d);
+	KUNIT_EXPECT_PTR_EQ(test, got[0], b);
+	KUNIT_EXPECT_PTR_EQ(test, got[1], a);
+	KUNIT_EXPECT_PTR_EQ(test, got[2], b);
+	KUNIT_EXPECT_PTR_EQ(test, got[3], d);
+	KUNIT_EXPECT_PTR_EQ(test, got[4], c);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]), REUSE_V(0, k));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]), REUSE_V(1, k));
+}
+
+/*
+ * A burst of commits on one CPU, faster than grace periods end, steals the
+ * descriptors back.  It steals about once per pool's worth.
+ */
+static void rcu_txn_test_local_steal(struct kunit *test)
+{
+	unsigned long k, steals;
+	void __rcu *s[2];
+
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+
+	migrate_disable();
+	steals = __rcu_txn_local_steals();
+	for (k = 1; k <= 8 * RCU_TXN_LOCAL_POOL; k++)
+		local_commit(s, k);
+	steals = __rcu_txn_local_steals() - steals;
+	migrate_enable();
+
+	kunit_info(test, "%lu steals\n", steals);
+	KUNIT_EXPECT_GT(test, steals, 0);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]),
+			    REUSE_V(0, 8 * RCU_TXN_LOCAL_POOL));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]),
+			    REUSE_V(1, 8 * RCU_TXN_LOCAL_POOL));
+}
+
+/*
+ * A steal waits for a resolve section that holds a proxy of the descriptor
+ * it takes back.  If the pool reused the descriptor before the section ends,
+ * the proxy would resolve to a target of a later round.  A steal that does
+ * not wait would do that, and so would a reuse before the grace period.
+ *
+ * CPU 0 is the CPU of rcu_txn_test_local_steal_waits(), the writer.  CPU 1
+ * is another CPU, where steal_park_fn() runs as the reader.  D is the local
+ * descriptor of round 1, and s[0] is one of its two slots.  The writer first
+ * runs local_drain(), so that no batch is queued.  __rcu_txn_local_retire()
+ * then moves D to a batch of its own.  The reader runs its section with
+ * interrupts disabled, so the section also holds off the grace period that D
+ * waits for.  So the writer can only get D back by a steal.
+ *
+ *   CPU 0 (writer)                                CPU 1 (reader)
+ *   rcu_txn_init_local(): takes D
+ *   __rcu_txn_record_install()
+ *     s[0] = proxy to a record of D
+ *                                                 __rcu_txn_resolve_enter()
+ *                                                 v = smp_load_acquire(&s[0])
+ *                                                   v is the proxy
+ *   __rcu_txn_group_commit()
+ *   __rcu_txn_record_settle()
+ *     s[0] = REUSE_V(0, 1)
+ *   __rcu_txn_local_retire(D)
+ *   local_commit(), 2 * RCU_TXN_LOCAL_POOL times
+ *     rcu_txn_local_steal(): takes D back
+ *       __rcu_txn_synchronize_resolve()
+ *         spins
+ *                                                 __rcu_txn_proxy_resolve(v)
+ *                                                   returns REUSE_V(0, 1)
+ *                                                 __rcu_txn_resolve_exit()
+ *         returns
+ *     the next commits reuse D
+ */
+struct steal_park {
+	void __rcu **slot;
+	int holding;		/* the section is open, the proxy loaded */
+	void *loaded;
+	void *resolved;
+};
+
+static int steal_park_fn(void *arg)
+{
+	struct steal_park *sp = arg;
+	unsigned long flags;
+	int idx;
+	u64 start;
+	void *v;
+
+	local_irq_save(flags);
+	idx = __rcu_txn_resolve_enter();
+	/* A load-acquire, as in __rcu_txn_resolve_slow(). */
+	v = unrcu_pointer(smp_load_acquire(sp->slot));
+	/* Pairs with the test's load-acquire. */
+	smp_store_release(&sp->holding, 1);
+	start = local_clock();
+	while (local_clock() - start < PARK_HOLD_NS)
+		cpu_relax();
+	sp->loaded = v;
+	if (rcu_txn_is_proxy(v, TAG))
+		v = __rcu_txn_proxy_resolve(__rcu_txn_untag(v, TAG));
+	sp->resolved = v;
+	__rcu_txn_resolve_exit(idx);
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
+static void rcu_txn_test_local_steal_waits(struct kunit *test)
+{
+	struct steal_park sp = { };
+	struct task_struct *task;
+	unsigned long k, steals;
+	struct rcu_txn txn;
+	void __rcu *s[2];
+	void *proxy;
+	unsigned int cpu;
+	int i;
+
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+	sp.slot = &s[0];
+
+	/* The test commits here, the reader on another CPU. */
+	migrate_disable();
+	cpu = cpumask_any_but(cpu_online_mask, smp_processor_id());
+	if (cpu >= nr_cpu_ids) {
+		migrate_enable();
+		kunit_skip(test, "needs two CPUs online");
+	}
+	task = kthread_create(steal_park_fn, &sp, "rcu_txn_park");
+	if (IS_ERR(task)) {
+		migrate_enable();
+		KUNIT_FAIL(test, "cannot create the kthread");
+		return;
+	}
+	kthread_bind(task, cpu);
+	/* Round 1's descriptor then goes into a batch of its own. */
+	local_drain();
+
+	/* Round 1, by hand: keep the proxies until the reader holds one. */
+	rcu_txn_init_local(&txn);
+	rcu_txn_record(&txn, &s[0], REUSE_V(0, 0), REUSE_V(0, 1), TAG);
+	rcu_txn_record(&txn, &s[1], REUSE_V(1, 0), REUSE_V(1, 1), TAG);
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_install(&txn.desc->group, &txn.records[i]);
+	proxy = rcu_access_pointer(s[0]);
+	wake_up_process(task);
+	/* Pairs with the store-release of steal_park_fn(). */
+	while (!smp_load_acquire(&sp.holding))
+		cpu_relax();
+	__rcu_txn_group_commit(&txn.desc->group);
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_settle(&txn.records[i]);
+	__rcu_txn_local_retire(txn.desc);
+	__rcu_txn_done(&txn);
+
+	/* Then commit twice what the pool holds: steal, and reuse each one. */
+	steals = __rcu_txn_local_steals();
+	for (k = 2; k < 2 + 2 * RCU_TXN_LOCAL_POOL; k++)
+		local_commit(s, k);
+	steals = __rcu_txn_local_steals() - steals;
+	migrate_enable();
+	kthread_stop(task);
+
+	KUNIT_EXPECT_GT(test, steals, 0);
+	KUNIT_EXPECT_PTR_EQ(test, sp.loaded, proxy);
+	/* Selector flipped: round 1's new target, not a later round's. */
+	KUNIT_EXPECT_PTR_EQ(test, sp.resolved, REUSE_V(0, 1));
+}
+
+/*
+ * Commit as local_commit() does, but by hand.  Keep each round's proxies
+ * installed for a while before and after the flip, as reuse_round() does.  The
+ * readers then resolve many of them.  The descriptor then goes back to its
+ * pool, as rcu_txn_commit() would put it there.
+ */
+static void local_round(struct reuse *ru, unsigned long k)
+{
+	struct rcu_txn txn;
+	int i;
+
+	rcu_txn_init_local(&txn);
+	for (i = 0; i < 2; i++) {
+		int j = (k & 1) ? 1 - i : i;
+
+		rcu_txn_record(&txn, &ru->slot[j], REUSE_V(j, k - 1),
+			       REUSE_V(j, k), TAG);
+	}
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_install(&txn.desc->group, &txn.records[i]);
+	udelay(1);
+	__rcu_txn_group_commit(&txn.desc->group);
+	udelay(1);
+	for (i = 0; i < 2; i++)
+		__rcu_txn_record_settle(&txn.records[i]);
+	__rcu_txn_local_retire(txn.desc);
+	__rcu_txn_done(&txn);
+}
+
+/*
+ * Reuse descriptors stolen back, against concurrent readers.  This is
+ * rcu_txn_test_resolve_reuse() through a pool.  It runs more commits within a
+ * grace period than the pool holds.
+ */
+#define LOCAL_REUSE_ROUNDS	REUSE_ROUNDS
+
+static void rcu_txn_test_local_reuse(struct kunit *test)
+{
+	unsigned long steals = __rcu_txn_local_steals();
+	long proxies;
+
+	if (num_online_cpus() < 2)
+		kunit_skip(test, "needs two CPUs online");
+	proxies = reuse_test(test, local_round, LOCAL_REUSE_ROUNDS);
+	steals = __rcu_txn_local_steals() - steals;
+	kunit_info(test, "%lu steals\n", steals);
+	/* The readers raced the commits, and descriptors stolen back. */
+	KUNIT_EXPECT_GT(test, proxies, 0);
+	KUNIT_EXPECT_GT(test, steals, 0);
+}
+
+/*
+ * Run local handles under a raw spinlock with interrupts off, and under a bit
+ * spinlock.  The run must steal at least once.  Check that neither
+ * call_rcu_hurry() nor the steal's busy-wait takes a sleeping lock.  On
+ * PREEMPT_RT, lockdep would report one.
+ */
+static void rcu_txn_test_local_atomic(struct kunit *test)
+{
+	static DEFINE_RAW_SPINLOCK(raw_lock);
+	bool tainted = test_taint(TAINT_WARN);
+	unsigned long k = 0, steals;
+	struct hlist_bl_head bucket;
+	int locks = debug_locks;
+	unsigned long flags;
+	void __rcu *s[2];
+	int i;
+
+	INIT_HLIST_BL_HEAD(&bucket);
+	RCU_INIT_POINTER(s[0], REUSE_V(0, 0));
+	RCU_INIT_POINTER(s[1], REUSE_V(1, 0));
+
+	steals = __rcu_txn_local_steals();
+	raw_spin_lock_irqsave(&raw_lock, flags);
+	for (i = 0; i < 4 * RCU_TXN_LOCAL_POOL; i++)
+		local_commit(s, ++k);
+	raw_spin_unlock_irqrestore(&raw_lock, flags);
+	expect_no_report(test, tainted, locks);
+
+	hlist_bl_lock(&bucket);
+	for (i = 0; i < 4 * RCU_TXN_LOCAL_POOL; i++)
+		local_commit(s, ++k);
+	hlist_bl_unlock(&bucket);
+	expect_no_report(test, tainted, locks);
+
+	KUNIT_EXPECT_GT(test, __rcu_txn_local_steals() - steals, 0);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[0]), REUSE_V(0, k));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s[1]), REUSE_V(1, k));
+}
+
 static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_single_record),
 	KUNIT_CASE(rcu_txn_test_multi_record),
@@ -1525,6 +2081,15 @@ static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_resolve_wait),
 	KUNIT_CASE_SLOW(rcu_txn_test_resolve_reuse),
 	KUNIT_CASE_SLOW(rcu_txn_test_resolve_reuse_delayed),
+	KUNIT_CASE(rcu_txn_test_local_commit),
+	KUNIT_CASE(rcu_txn_test_local_over_cap),
+	KUNIT_CASE(rcu_txn_test_local_debug_second),
+	KUNIT_CASE(rcu_txn_test_local_recycle),
+	KUNIT_CASE(rcu_txn_test_local_order),
+	KUNIT_CASE(rcu_txn_test_local_steal),
+	KUNIT_CASE(rcu_txn_test_local_steal_waits),
+	KUNIT_CASE_SLOW(rcu_txn_test_local_reuse),
+	KUNIT_CASE(rcu_txn_test_local_atomic),
 	{}
 };
 
-- 
2.47.3

