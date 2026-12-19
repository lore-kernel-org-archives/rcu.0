Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695559;
	b=BD5ycv1xAP+2I8/kaH6WUkXZyH0ytCrtqS4YWowmJX6XtJiu9bVvjoHs7zjt9N50DxCR
	 4q6es5QAbOVb/QQGP0ZtFharKmAFBXvryTO1WM6lxI8FwdptSlu/J8uOkw5+GQdVxl0sV
	 Hpw4jT0F4ZEQ+oWubKclSrX84BVopkwLftJ9DjEIPqB76zwOM4MRDjDZT6ZoPIIgsi5GU
	 /iDqvNUVMlsaa+44afPsW9/aD8dG25XJr8NJFVZpWvsmeFNBOtYYhPyQKpPO7fNMgQUyY
	 wnoCYghQ8tb62b82p5184flcNfa+tgXjzLt9t6zZDyJE+p01uuOApKwsucfTWPrCoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695559;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XlGIQK29aWj115en/T4y9r0xqJGQMMWp8iakS7ddtvs=;
	b=1SjxzfqXIYNYOHhX/JI9eZbpuifto/toRDZV7Wms6y+v4VNsY8DC6jkkDjA2eXFjLcgp
	 RuGyvbaJc71dYPaCDgmXvkJxM96KQzlZbeb3lDXgWiq7wkX+e8aJmgIAAk7HgOac7Xk5t
	 F7qfpQ0XDYy6ZwWLNsoE4CEDW1pkp0tEUE/SlVypWuiUAhfu+P4OAmX5vS5awfavB15l0
	 YG50R4sIirRn8hXZ5vdRxFccXse8ypbXRiYxF8X9P3RUcFjyO0C5tZDQjUnkhr0TEVOUD
	 C6P0HCnjWytzAggxigCrTs0Z24TR1fx0Ch3qHjO6ermEvL4E7SZBt04aQ4Xda2T1Cvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b="q/czmpRq";
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95127606A337;
	Sat, 19 Dec 2026 15:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95127606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=q/czmpRq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695552;
	bh=XlGIQK29aWj115en/T4y9r0xqJGQMMWp8iakS7ddtvs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=q/czmpRqAGCe7Gd+YS6wA7iGhnBPEkANxoozI+AmJmtSPFEop/DWxOihcyhjTi1+8
	 tXVivOFjjizgryEhGjbfLFoSNe/EflA2jUCbxN0wLC2s0PUOOcOsKSxkwBXjjRjn5i
	 Bnh5xgcmImrjnpenjWMmRTuVDtm6yLFVc5Nq11t03rXP9RKtSxyU9+dWyKNJe3V2RZ
	 brDqMPDSwoEibK59QeWoQC06JqkYxdc1bpvieXxW5FaqL3IByz2bPH4oQNDc/ZLQY4
	 bQepXBBlEa3MDVnt4m6JO4fSmdYxBNuKAD0owbEWVL86i2YMSbya1TE5CMX663DJqa
	 3m3RpeTECpE5A==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DH71DnzjLW;
	Sat, 19 Dec 2026 10:52:31 -0500 (EST)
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
Subject: [RFC PATCH v2 03/15] rcu_txn: Add CONFIG_DEBUG_RCU_TXN
Date: Sat, 19 Dec 2026 10:52:16 -0500
Message-ID: <20261219155230.1085431-4-mathieu.desnoyers@efficios.com>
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

A pseudo-transaction relies on its caller to exclude other writers.  It
cannot notice when the caller does not.  Two writers racing on a slot
corrupt it silently.  Add an option that checks this contract.

The engine does not know how the caller excludes writers.  It has no
object per data structure in which to record an owner.  So the checks
use the two objects that exist: the handle and the slot.

The handle records the task that initialized it.  It also records the
context level of that call: task, softirq, hardirq or NMI.  Every later
call on the handle must come from that task, at that level.  The level
catches an interrupt handler that drives the handle of the task it
interrupted: current is the same task there.

A transaction is part of the work of one thread, or of one interrupt
handler.  No user needs to hand it over to another context.  The rule
also keeps the reclaim of descriptors simple.  The per-CPU pools of
local transactions, later in this series, rely on it.  A local handle
gives its descriptor back to the pool of its CPU.  Each context level of
a CPU holds at most one local handle, so a steal finds all the other
descriptors of the pool.

A second writer leaves a trace in the slot.  The option warns when:

 - a slot being recorded or installed to holds a proxy;
 - rcu_txn_load() finds a proxy in a slot that the transaction has not
   recorded;
 - at install, and at the commit of a single record, a slot no longer
   holds the recorded old value;
 - at settle, a slot no longer holds the proxy that was installed.

The slot checks are best effort.  A store by another writer between the
check's load and the commit's own store is not reported.  The option
does not turn the commit's stores into compare-and-swaps.  A debug build
would then order them more strongly than a default build, and could hide
an ordering bug.

The option also checks how one writer uses the API.  It warns about:

 - a slot recorded twice in one transaction;
 - on a handle declared disjoint, an rcu_txn_load() or an
   rcu_txn_record_chain() of a slot that is already recorded;
 - an old value given to rcu_txn_record_chain() that is not the pending
   value of the slot's record.  The caller computed the new value from a
   stale read;
 - a tag given to rcu_txn_record_chain() that differs from the tag of
   the slot's record;
 - a value given to rcu_txn_record() or rcu_txn_record_chain() that
   carries the slot's tag;
 - at install, a tag that is zero or outside RCU_TXN_TAG_MASK;
 - at install, a record whose address has a bit of the tag set.

Each check reports every occurrence.  A once-only warning would hide the
violations of every user but the first.  The cost is in the help text:
two fields per handle, and scans of the records.

Each check has a KUnit case that trips it.  One more case runs correct
transactions and expects no warning.  The cases stage the other writer
or the other owner by hand, in one task.

The KUnit suite has 32 cases at this commit.  It passes on x86_64 under
QEMU/KVM with 4 CPUs.  The kernel has PROVE_LOCKING,
PROVE_RAW_LOCK_NESTING, DEBUG_ATOMIC_SLEEP and DEBUG_RCU_TXN.  It passes
with and without PREEMPT_RT.  Without DEBUG_RCU_TXN, the 18 new cases
are skipped.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/rcu_txn.h   | 211 ++++++++++++++++-
 lib/Kconfig.debug         |  16 ++
 lib/rcu_txn.c             |   9 +-
 lib/rcu_txn_internal.h    |  82 +++++++
 lib/tests/rcu_txn_kunit.c | 473 ++++++++++++++++++++++++++++++++++++++
 5 files changed, 784 insertions(+), 7 deletions(-)

diff --git a/include/linux/rcu_txn.h b/include/linux/rcu_txn.h
index dee16ee74ce2..7540e8f98b38 100644
--- a/include/linux/rcu_txn.h
+++ b/include/linux/rcu_txn.h
@@ -132,11 +132,27 @@
 #include <linux/compiler.h>
 #include <linux/errno.h>
 #include <linux/gfp_types.h>
+#include <linux/preempt.h>
 #include <linux/rcupdate.h>
 #include <linux/stddef.h>
 #include <linux/string.h>
 #include <linux/types.h>
 
+#ifdef CONFIG_DEBUG_RCU_TXN
+#include <asm/current.h>
+#endif
+
+/*
+ * RCU_TXN_WARN_ON() is a WARN_ON() that is built with CONFIG_DEBUG_RCU_TXN
+ * only, like the other contract checks below.  It reports every occurrence.  A
+ * once-only warning would hide the violations of every user but the first.
+ */
+#ifdef CONFIG_DEBUG_RCU_TXN
+# define RCU_TXN_WARN_ON(cond)	WARN_ON(cond)
+#else
+# define RCU_TXN_WARN_ON(cond)	BUILD_BUG_ON_INVALID(cond)
+#endif
+
 /*
  * First capacity of an unreserved handle.  With its header, such a descriptor
  * fits a 256-byte allocation.  A transaction that records more should
@@ -261,6 +277,11 @@ struct rcu_txn {
 	gfp_t gfp;			/* for the descriptor */
 	enum rcu_txn_state state;
 	bool disjoint;			/* declared slot-disjoint */
+#ifdef CONFIG_DEBUG_RCU_TXN
+	/* Task and context level that initialized and must drive the handle. */
+	struct task_struct *owner;
+	unsigned char owner_ctx;	/* an enum rcu_txn_ctx */
+#endif
 };
 
 /*
@@ -286,6 +307,19 @@ static inline bool rcu_txn_is_proxy(const void *v, unsigned long tag)
 	return ((unsigned long)v & tag) == tag;
 }
 
+/*
+ * Return true if @v, loaded from a slot transacted under @tag, holds an
+ * installed proxy.  Unlike rcu_txn_is_proxy(), return false under a zero
+ * tag.  Every value carries all the bits of a zero tag, so no value can
+ * be told apart as a proxy.  A zero tag is legal on a slot that no proxy
+ * is installed to, such as the slot of a single-record commit.  The
+ * checks must not warn there.
+ */
+static inline bool __rcu_txn_holds_proxy(const void *v, unsigned long tag)
+{
+	return tag && rcu_txn_is_proxy(v, tag);
+}
+
 /*
  * Recover the record's address from a slot value that holds an installed proxy.
  *
@@ -451,6 +485,128 @@ static inline void __rcu_txn_record_settle(struct rcu_txn_record *r)
 	rcu_assign_pointer(*r->slot, r->ptr[1]);
 }
 
+/*
+ * CONFIG_DEBUG_RCU_TXN: checks of the single-writer contract.
+ *
+ * Writers must exclude each other.  The commit has no compare-and-swap at
+ * install, no conflict detection and no abort.  So two writers on one slot
+ * corrupt it, and a default build does not detect it.  There is also no
+ * per-structure object in which to record an owner.  So the checks use the
+ * two objects that exist:
+ *
+ *   - the handle.  Its owner is the task and the context level that
+ *     initialized it.  The levels are task, softirq, hardirq and NMI.
+ *     Every later call must run in that task, at that level: reserve,
+ *     record, record_chain, load, commit and cancel.  So an interrupt
+ *     handler must not drive the handle of the task that it interrupted.
+ *
+ *   - the slot.  Another writer shows in what the slot holds.  The comment
+ *     of each __rcu_txn_excl_slot_*() helper says what the slot must hold
+ *     at its step.  The helpers of install and settle are in
+ *     lib/rcu_txn_internal.h.
+ *
+ *     The slot checks are best effort.  A check only sees what the slot
+ *     holds when it loads the slot.  A store by another writer after that
+ *     load, and before the commit's own store, is not reported.  The option
+ *     does not turn the commit's stores into compare-and-swaps.  A debug
+ *     build would then order them more strongly than a default build, and
+ *     could hide an ordering bug.
+ *
+ * A violation warns.  The owner check and most slot checks name the handle
+ * or the slot in their report.  The other checks are plain WARN_ON()s, which
+ * give the file and line only.  Without the option there is no check, and
+ * the handle has no owner fields.
+ */
+
+#ifdef CONFIG_DEBUG_RCU_TXN
+
+/* The context levels of a CPU.  Each one can interrupt those before it. */
+enum rcu_txn_ctx {
+	RCU_TXN_CTX_TASK,
+	RCU_TXN_CTX_SOFTIRQ,
+	RCU_TXN_CTX_HARDIRQ,
+	RCU_TXN_CTX_NMI,
+	RCU_TXN_NR_CTX
+};
+
+/* Return the context level of the caller. */
+static inline enum rcu_txn_ctx __rcu_txn_ctx(void)
+{
+	if (in_nmi())
+		return RCU_TXN_CTX_NMI;
+	if (in_hardirq())
+		return RCU_TXN_CTX_HARDIRQ;
+	if (in_serving_softirq())
+		return RCU_TXN_CTX_SOFTIRQ;
+	return RCU_TXN_CTX_TASK;
+}
+
+static inline void __rcu_txn_excl_claim(struct rcu_txn *t)
+{
+	t->owner = current;
+	t->owner_ctx = __rcu_txn_ctx();
+}
+
+static inline void __rcu_txn_excl_owner(const struct rcu_txn *t,
+					const char *what)
+{
+	WARN(t->owner != current || t->owner_ctx != __rcu_txn_ctx(),
+	     "rcu_txn %p: %s in a task or at a context level other than the one that initialized the handle -- one transaction is driven end to end by one task, at one context level\n",
+	     t, what);
+}
+
+/*
+ * @slot must hold no proxy when it is recorded or installed to.  A proxy there
+ * is another writer's, in the middle of its commit.  At install, it can also
+ * be this transaction's own: it then recorded the slot twice.
+ */
+static inline void __rcu_txn_excl_slot_free(void __rcu **slot,
+					    unsigned long tag, const char *what)
+{
+	void *v = rcu_access_pointer(*slot);
+
+	WARN(__rcu_txn_holds_proxy(v, tag),
+	     "rcu_txn: slot %p already holds an installed proxy (%p) at %s: another writer is mid-transaction on it, or this transaction recorded the slot twice\n",
+	     slot, v, what);
+}
+
+/*
+ * @r's slot must still hold the recorded old value.  A single-record commit
+ * installs no proxy, so this is its only slot check at commit.
+ */
+static inline void __rcu_txn_excl_slot_unchanged(struct rcu_txn_record *r,
+						 const char *what)
+{
+	void *v = rcu_access_pointer(*r->slot);
+
+	WARN(v != r->ptr[0],
+	     "rcu_txn: slot %p holds %p at %s, but %p was recorded as its old value: a concurrent writer changed it, or this transaction recorded the slot twice\n",
+	     r->slot, v, what, r->ptr[0]);
+}
+
+#else	/* !CONFIG_DEBUG_RCU_TXN */
+
+static inline void __rcu_txn_excl_claim(struct rcu_txn *t)
+{
+}
+
+static inline void __rcu_txn_excl_owner(const struct rcu_txn *t,
+					const char *what)
+{
+}
+
+static inline void __rcu_txn_excl_slot_free(void __rcu **slot,
+					    unsigned long tag, const char *what)
+{
+}
+
+static inline void __rcu_txn_excl_slot_unchanged(struct rcu_txn_record *r,
+						 const char *what)
+{
+}
+
+#endif	/* CONFIG_DEBUG_RCU_TXN */
+
 /*
  * Writer side
  * ===========
@@ -471,6 +627,7 @@ static inline void rcu_txn_init(struct rcu_txn *t, gfp_t gfp)
 	memset(t, 0, sizeof(*t));
 	t->state = RCU_TXN_PREPARE;
 	t->gfp = gfp;
+	__rcu_txn_excl_claim(t);
 }
 
 /*
@@ -510,6 +667,7 @@ static inline bool rcu_txn_reserve(struct rcu_txn *t, unsigned int cap)
 		WARN_ON_ONCE(t->state != RCU_TXN_OOM);
 		return false;
 	}
+	__rcu_txn_excl_owner(t, "reserve()");
 	if (t->records && cap <= t->cap)
 		return true;		/* already large enough */
 	return __rcu_txn_resize(t, cap);
@@ -597,7 +755,7 @@ bool __rcu_txn_grow(struct rcu_txn *t);
  * back from its final target to an intermediate one.  After the flip, the
  * first settle stores the first record's new target over the second proxy.
  * If the second record was computed from the committed value, the first edit
- * is also lost.
+ * is also lost.  CONFIG_DEBUG_RCU_TXN warns about it at commit.
  *
  * Call this before commit().  On a handle in the OOM state it does nothing.
  *
@@ -616,6 +774,11 @@ static inline bool rcu_txn_record(struct rcu_txn *t, void __rcu **slot,
 		WARN_ON_ONCE(t->state != RCU_TXN_OOM);
 		return false;
 	}
+	/* Neither value may look like a proxy under @tag. */
+	RCU_TXN_WARN_ON(__rcu_txn_holds_proxy(old_ptr, tag));
+	RCU_TXN_WARN_ON(__rcu_txn_holds_proxy(new_ptr, tag));
+	__rcu_txn_excl_owner(t, "record()");
+	__rcu_txn_excl_slot_free(slot, tag, "record()");
 	if (unlikely(t->nr == t->cap) && !__rcu_txn_grow(t))
 		return false;			/* OOM, now sticky */
 	r = &t->records[t->nr++];
@@ -670,7 +833,8 @@ static inline bool rcu_txn_record(struct rcu_txn *t, void __rcu **slot,
  * adjacent nodes of a list does.
  *
  * Recording a slot twice on such a handle breaks the rule of rcu_txn_record(),
- * with the consequence stated there.
+ * with the consequence stated there.  CONFIG_DEBUG_RCU_TXN warns about it at
+ * the offending rcu_txn_load() or rcu_txn_record_chain().
  *
  * Call after init and before the first record().  On a handle whose reserve()
  * failed it does nothing: the failure is sticky, and commit() reports it.
@@ -685,17 +849,41 @@ static inline void rcu_txn_declare_disjoint(struct rcu_txn *t)
 	t->disjoint = true;
 }
 
+/*
+ * On a handle declared disjoint, warn when a load or a record targets a slot
+ * that the transaction has already recorded.  The load would return the
+ * committed value where its caller expects the pending one, and the record
+ * would install a second proxy on the slot.
+ */
+#ifdef CONFIG_DEBUG_RCU_TXN
+static inline void __rcu_txn_disjoint_check(const struct rcu_txn *t,
+					    void __rcu **slot, const char *what)
+{
+	WARN(t->disjoint && __rcu_txn_scan(t, slot),
+	     "rcu_txn %p: slot %p is already recorded at %s, on a handle declared disjoint\n",
+	     t, slot, what);
+}
+#else
+static inline void __rcu_txn_disjoint_check(const struct rcu_txn *t,
+					    void __rcu **slot, const char *what)
+{
+}
+#endif
+
 /**
  * rcu_txn_load() - load a slot as the transaction will leave it
  * @t: the handle
  * @slot: the slot
- * @tag: the slot's proxy tag.  Not used: the caller excludes other writers, so
- *       the slot holds no proxy to recognize.
+ * @tag: the slot's proxy tag, used by the debug checks only
  *
  * Return the pending new value of the transaction's record for @slot, if it
  * has one.  Otherwise return the slot's current value.  A handle declared
  * disjoint always returns the current value.
  *
+ * CONFIG_DEBUG_RCU_TXN checks that an unrecorded slot holds no proxy under
+ * @tag.  A proxy there is another writer's.  This writer's earlier
+ * transactions settled before their commit() returned.
+ *
  * Context: The caller excludes other writers of @slot.
  * Return: the pending or the current value of @slot, as described above.
  */
@@ -705,6 +893,7 @@ static inline void *rcu_txn_load(struct rcu_txn *t, void __rcu **slot,
 	struct rcu_txn_record *r;
 	void *v;
 
+	__rcu_txn_excl_owner(t, "load()");
 	/* A consumed handle has no record left: it reads committed values. */
 	WARN_ON_ONCE(t->state == RCU_TXN_DONE);
 	if (!t->disjoint) {
@@ -712,7 +901,9 @@ static inline void *rcu_txn_load(struct rcu_txn *t, void __rcu **slot,
 		if (r)
 			return r->ptr[1];	/* our own pending write */
 	}
+	__rcu_txn_disjoint_check(t, slot, "load()");
 	v = rcu_dereference_protected(*slot, 1);
+	RCU_TXN_WARN_ON(__rcu_txn_holds_proxy(v, tag));
 	return v;
 }
 
@@ -729,6 +920,11 @@ static inline bool __rcu_txn_chain(struct rcu_txn *t, void __rcu **slot,
 	r = __rcu_txn_scan(t, slot);
 	if (!r)
 		return rcu_txn_record(t, slot, old_ptr, new_ptr, tag);
+	RCU_TXN_WARN_ON(r->tag != tag);
+	/* The caller must have read its own write. */
+	RCU_TXN_WARN_ON(r->ptr[1] != old_ptr);
+	/* A tagged value would pass for a proxy once committed. */
+	RCU_TXN_WARN_ON(__rcu_txn_holds_proxy(new_ptr, tag));
 	r->ptr[1] = new_ptr;		/* committed old preserved */
 	return true;
 }
@@ -749,7 +945,7 @@ static inline bool __rcu_txn_chain(struct rcu_txn *t, void __rcu **slot,
  *
  * When it updates a record, @old_ptr should be that record's pending value.
  * A different @old_ptr means that the caller computed @new_ptr from a stale
- * read.
+ * read.  CONFIG_DEBUG_RCU_TXN warns about it.
  *
  * Context: As rcu_txn_record().
  * Return: As rcu_txn_record().
@@ -763,7 +959,9 @@ static inline bool rcu_txn_record_chain(struct rcu_txn *t, void __rcu **slot,
 		WARN_ON_ONCE(t->state != RCU_TXN_OOM);
 		return false;
 	}
+	__rcu_txn_excl_owner(t, "record_chain()");
 	if (t->disjoint) {		/* no slot repeats: skip the lookup */
+		__rcu_txn_disjoint_check(t, slot, "record_chain()");
 		return rcu_txn_record(t, slot, old_ptr, new_ptr, tag);
 	}
 	return __rcu_txn_chain(t, slot, old_ptr, new_ptr, tag);
@@ -801,6 +999,7 @@ static inline bool __rcu_txn_oom(const struct rcu_txn *t)
  */
 static inline void rcu_txn_cancel(struct rcu_txn *t)
 {
+	__rcu_txn_excl_owner(t, "cancel()");
 	/* A consumed handle must be initialized again before reuse. */
 	if (WARN_ON_ONCE(t->state == RCU_TXN_DONE))
 		return;
@@ -838,6 +1037,7 @@ static inline int rcu_txn_commit(struct rcu_txn *t)
 {
 	const unsigned int nr = t->nr;
 
+	__rcu_txn_excl_owner(t, "commit()");
 	/* A consumed handle must be initialized again before reuse. */
 	if (WARN_ON_ONCE(t->state == RCU_TXN_DONE))
 		return -EINVAL;
@@ -850,6 +1050,7 @@ static inline int rcu_txn_commit(struct rcu_txn *t)
 			struct rcu_txn_record *r = &t->records[0];
 
 			/* One record: its settle store is the whole commit. */
+			__rcu_txn_excl_slot_unchanged(r, "commit");
 			__rcu_txn_record_settle(r);
 		}
 		__rcu_txn_release_desc(t);
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index e196a385fc66..0a4ec296cff0 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2892,6 +2892,22 @@ config LIST_PRIVATE_KUNIT_TEST
 
 	  If unsure, say N.
 
+config DEBUG_RCU_TXN
+	bool "Debug checks for single-writer RCU pseudo-transactions"
+	depends on DEBUG_KERNEL && RCU_TXN
+	help
+	  Check at run time that the users of <linux/rcu_txn.h> follow its
+	  contract.  A violation warns.  The main checks look for two writers
+	  on the same slot.  They are best effort: see the CONFIG_DEBUG_RCU_TXN
+	  comment in that header.
+
+	  This adds two owner fields to every transaction handle.  It adds a
+	  pairwise scan of the records to every commit of two records or more.
+	  On a handle declared disjoint, it also scans the records at every
+	  load and record_chain.
+
+	  Say N unless you are debugging a user of RCU pseudo-transactions.
+
 config RCU_TXN_KUNIT_TEST
 	tristate "KUnit Test for single-writer RCU pseudo-transactions" if !KUNIT_ALL_TESTS
 	depends on KUNIT
diff --git a/lib/rcu_txn.c b/lib/rcu_txn.c
index efb53d75f161..d5cbeca201de 100644
--- a/lib/rcu_txn.c
+++ b/lib/rcu_txn.c
@@ -118,14 +118,19 @@ void __rcu_txn_commit_desc(struct rcu_txn_desc *desc, unsigned int nr)
 	struct rcu_txn_record *records = desc->records;
 	unsigned int i;
 
+	__rcu_txn_assert_distinct_slots(records, nr);
 	/* Install: readers still resolve to old, the selector being 0. */
-	for (i = 0; i < nr; i++)
+	for (i = 0; i < nr; i++) {
+		__rcu_txn_excl_slot_installable(&records[i]);
 		__rcu_txn_record_install(&desc->group, &records[i]);
+	}
 	/* Commit: the flip.  Every proxy resolves to new. */
 	__rcu_txn_group_commit(&desc->group);
 	/* Settle. */
-	for (i = 0; i < nr; i++)
+	for (i = 0; i < nr; i++) {
+		__rcu_txn_excl_slot_ours(&records[i]);
 		__rcu_txn_record_settle(&records[i]);
+	}
 	/* A reader may still hold a proxy, which points into the descriptor. */
 	kfree_rcu(desc, rcu_head);
 }
diff --git a/lib/rcu_txn_internal.h b/lib/rcu_txn_internal.h
index 3f095d49bd7d..d2ea62aded2a 100644
--- a/lib/rcu_txn_internal.h
+++ b/lib/rcu_txn_internal.h
@@ -41,9 +41,91 @@ static inline void __rcu_txn_group_commit(struct rcu_txn_group *group)
 static inline void __rcu_txn_record_install(struct rcu_txn_group *group,
 					    struct rcu_txn_record *r)
 {
+	/*
+	 * The tag must be non-zero and within RCU_TXN_TAG_MASK.  Every value
+	 * matches a zero tag: see __rcu_txn_holds_proxy().  Readers would
+	 * then resolve plain values as proxies.
+	 */
+	RCU_TXN_WARN_ON(!r->tag || (r->tag & ~RCU_TXN_TAG_MASK));
+	/*
+	 * No bit of the tag may be set in the record's address.  The OR would
+	 * leave such a bit as it is.  __rcu_txn_untag() would then subtract
+	 * to a wrong address.
+	 */
+	RCU_TXN_WARN_ON((unsigned long)r & r->tag);
 	r->group = group;
 	/* Store-release of slot pairs with rcu_dereference(). */
 	rcu_assign_pointer(*r->slot, (void *)((unsigned long)r | r->tag));
 }
 
+/*
+ * The install and settle checks of CONFIG_DEBUG_RCU_TXN: see
+ * <linux/rcu_txn.h>.
+ */
+#ifdef CONFIG_DEBUG_RCU_TXN
+
+/* At settle, @r's slot must still hold the proxy this writer installed. */
+static inline void __rcu_txn_excl_slot_ours(struct rcu_txn_record *r)
+{
+	void *want = (void *)((unsigned long)r | r->tag);
+	void *v = rcu_access_pointer(*r->slot);
+
+	WARN(v != want,
+	     "rcu_txn: slot %p holds %p at settle, expected our installed proxy %p: a concurrent writer overwrote it, or this transaction recorded the slot twice\n",
+	     r->slot, v, want);
+}
+
+/*
+ * At the multi-record install, @r's slot must hold no proxy.  It must also
+ * still hold the recorded old value.
+ *
+ * The value check catches a lost update.  Another writer committed on the
+ * slot after this transaction's record() and before its install.  It left a
+ * plain value, so the no-proxy check passes.  Installing would make readers
+ * see the recorded old value again.  The settle would then overwrite the
+ * other writer's value.
+ *
+ * A correct single-writer program never trips it.  This transaction has not
+ * written the slot yet.  The writer's earlier transactions settled before
+ * they returned.  Chaining keeps the committed old value in ptr[0].
+ */
+static inline void __rcu_txn_excl_slot_installable(struct rcu_txn_record *r)
+{
+	__rcu_txn_excl_slot_free(r->slot, r->tag, "install");
+	__rcu_txn_excl_slot_unchanged(r, "install");
+}
+
+/*
+ * Records must target pairwise-distinct slots: see rcu_txn_record().  They are
+ * in record order, not sorted by slot, so check every pair.
+ */
+static inline void
+__rcu_txn_assert_distinct_slots(const struct rcu_txn_record *records,
+				unsigned int nr)
+{
+	unsigned int i, j;
+
+	for (i = 1; i < nr; i++)
+		for (j = 0; j < i; j++)
+			WARN_ON(records[i].slot == records[j].slot);
+}
+
+#else	/* !CONFIG_DEBUG_RCU_TXN */
+
+static inline void __rcu_txn_excl_slot_ours(struct rcu_txn_record *r)
+{
+}
+
+static inline void __rcu_txn_excl_slot_installable(struct rcu_txn_record *r)
+{
+}
+
+static inline void
+__rcu_txn_assert_distinct_slots(const struct rcu_txn_record *records,
+				unsigned int nr)
+{
+}
+
+#endif	/* CONFIG_DEBUG_RCU_TXN */
+
 #endif /* _LIB_RCU_TXN_INTERNAL_H */
diff --git a/lib/tests/rcu_txn_kunit.c b/lib/tests/rcu_txn_kunit.c
index 7b8aee2eef9f..652f7ea07a35 100644
--- a/lib/tests/rcu_txn_kunit.c
+++ b/lib/tests/rcu_txn_kunit.c
@@ -11,6 +11,7 @@
 #include <linux/cache.h>
 #include <linux/rcu_txn.h>
 #include <linux/rcupdate.h>
+#include <linux/sched/task.h>
 #include <linux/string.h>
 
 #include "../rcu_txn_internal.h"	/* the steps of a commit */
@@ -549,6 +550,460 @@ static void rcu_txn_test_consumed_handle(struct kunit *test)
 	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(slot), T(1));
 }
 
+/*
+ * CONFIG_DEBUG_RCU_TXN
+ *
+ * The cases below check that the debug checks report each way to break the
+ * contract.  They also check that a correct transaction does not warn.
+ *
+ * Each violation is staged in one task.  For a writer/writer race, the test
+ * stores by hand what a real race would leave in the slot: the other
+ * writer's proxy or its committed value.  For the owner checks, it sets the
+ * owner fields of the handle by hand.
+ *
+ * Three cases trip their checks through rcu_txn_commit():
+ *
+ * - debug_single_record_changed: the check of a single-record commit;
+ * - debug_commit_install_changed: the install check;
+ * - debug_commit_duplicate_slot: the duplicate-slot, install and settle
+ *   checks.
+ *
+ * The other cases on install, settle and a duplicate slot call the check
+ * helper of that step directly.  The two tag cases call
+ * __rcu_txn_record_install() directly.
+ */
+
+static void need_debug(struct kunit *test)
+{
+	if (!IS_ENABLED(CONFIG_DEBUG_RCU_TXN))
+		kunit_skip(test, "CONFIG_DEBUG_RCU_TXN is off");
+}
+
+#ifdef CONFIG_DEBUG_RCU_TXN
+static void set_owner(struct rcu_txn *t, struct task_struct *task)
+{
+	t->owner = task;
+}
+
+/* Set the context level of @t's owner: hardirq, or task. */
+static void set_owner_ctx(struct rcu_txn *t, bool hardirq)
+{
+	t->owner_ctx = hardirq ? RCU_TXN_CTX_HARDIRQ : RCU_TXN_CTX_TASK;
+}
+#else
+static void set_owner(struct rcu_txn *t, struct task_struct *task)
+{
+}
+
+static void set_owner_ctx(struct rcu_txn *t, bool hardirq)
+{
+}
+#endif
+
+/*
+ * Install a proxy into @slot by hand, as a writer stopped between its install
+ * and its flip leaves it.
+ */
+static void install_by_hand(struct rcu_txn_group *group,
+			    struct rcu_txn_record *rec, void __rcu **slot,
+			    void *old_ptr, void *new_ptr)
+{
+	__rcu_txn_group_init(group);
+	__rcu_txn_record_set(rec, slot, old_ptr, new_ptr, TAG);
+	__rcu_txn_record_install(group, rec);
+}
+
+/* A well-formed single-writer transaction trips nothing. */
+static void rcu_txn_test_debug_control(struct kunit *test)
+{
+	void __rcu *a = RCU_INITIALIZER(T(0));
+	void __rcu *b = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+	unsigned int i;
+
+	need_debug(test);
+	kunit_warning_suppress(test) {
+		for (i = 0; i < 100; i++) {
+			void *to = T(1 + i), *from = T(i);
+
+			rcu_txn_init(&txn, GFP_KERNEL);
+			rcu_txn_record(&txn, &a, from, to, TAG);
+			rcu_txn_record_chain(&txn, &b,
+					     rcu_txn_load(&txn, &b, TAG), to,
+					     TAG);
+			KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+		}
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(a), T(100));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(b), T(100));
+}
+
+/* A handle driven by a task other than the one that initialized it. */
+static void rcu_txn_test_debug_owner(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	need_debug(test);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	set_owner(&txn, &init_task);	/* as if another task initialized it */
+	kunit_warning_suppress(test) {
+		rcu_txn_record(&txn, &slot, T(0), T(1), TAG);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	set_owner(&txn, current);
+	rcu_txn_cancel(&txn);
+}
+
+/*
+ * A handle driven at a context level other than the one that initialized it.
+ * The task is the same.
+ */
+static void rcu_txn_test_debug_owner_ctx(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	need_debug(test);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	set_owner_ctx(&txn, true);	/* as if a hardirq initialized it */
+	kunit_warning_suppress(test) {
+		rcu_txn_record(&txn, &slot, T(0), T(1), TAG);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	set_owner_ctx(&txn, false);
+	rcu_txn_cancel(&txn);
+}
+
+/* Record a slot that holds another writer's proxy. */
+static void rcu_txn_test_debug_record_over_proxy(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn_group group;
+	struct rcu_txn_record rec;
+	struct rcu_txn txn;
+
+	need_debug(test);
+	install_by_hand(&group, &rec, &slot, T(0), T(1));
+	rcu_txn_init(&txn, GFP_KERNEL);
+	kunit_warning_suppress(test) {
+		rcu_txn_record(&txn, &slot, T(1), T(2), TAG);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+}
+
+/*
+ * Install onto a slot that holds another writer's proxy.  The slot was
+ * recorded before that proxy was installed.  Both install checks warn: the
+ * slot holds a proxy, and not the recorded old value.
+ */
+static void rcu_txn_test_debug_install_over_proxy(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn_record rec, other;
+	struct rcu_txn_group group;
+
+	need_debug(test);
+	__rcu_txn_record_set(&rec, &slot, T(0), T(2), TAG);
+	install_by_hand(&group, &other, &slot, T(0), T(1));
+	kunit_warning_suppress(test) {
+		__rcu_txn_excl_slot_installable(&rec);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 2);
+	}
+}
+
+/*
+ * Another writer committed on the slot between our record() and our install:
+ * see __rcu_txn_excl_slot_installable().
+ */
+static void rcu_txn_test_debug_install_over_settled(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn_record rec;
+
+	need_debug(test);
+	__rcu_txn_record_set(&rec, &slot, T(0), T(1), TAG);
+	rcu_assign_pointer(slot, T(2));	/* another writer committed 0 -> 2 */
+	kunit_warning_suppress(test) {
+		__rcu_txn_excl_slot_installable(&rec);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+}
+
+/* Our proxy is gone by the time we settle: another writer overwrote it. */
+static void rcu_txn_test_debug_settle_clobbered(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn_group group;
+	struct rcu_txn_record rec;
+
+	need_debug(test);
+	/* Stands for our install. */
+	install_by_hand(&group, &rec, &slot, T(0), T(1));
+	rcu_assign_pointer(slot, T(2));	/* another writer overwrites it */
+	kunit_warning_suppress(test) {
+		__rcu_txn_excl_slot_ours(&rec);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+}
+
+/*
+ * Another writer changed the slot between our record() and our single-record
+ * commit: see __rcu_txn_excl_slot_unchanged().
+ */
+static void rcu_txn_test_debug_single_record_changed(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	need_debug(test);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record(&txn, &slot, T(0), T(1), TAG);
+	rcu_assign_pointer(slot, T(2));	/* another writer changed it */
+	kunit_warning_suppress(test) {
+		rcu_txn_commit(&txn);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+}
+
+/*
+ * As debug_install_over_settled, but through rcu_txn_commit().  Another writer
+ * committed on the first of two recorded slots.  The install check warns once.
+ * The commit still publishes both records.
+ */
+static void rcu_txn_test_debug_commit_install_changed(struct kunit *test)
+{
+	void __rcu *a = RCU_INITIALIZER(T(0));
+	void __rcu *b = RCU_INITIALIZER(T(1));
+	struct rcu_txn txn;
+
+	need_debug(test);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record(&txn, &a, T(0), T(10), TAG);
+	rcu_txn_record(&txn, &b, T(1), T(11), TAG);
+	rcu_assign_pointer(a, T(2));	/* another writer committed 0 -> 2 */
+	kunit_warning_suppress(test) {
+		KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(a), T(10));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(b), T(11));
+}
+
+/* One slot recorded twice, not adjacently: see rcu_txn_record(). */
+static void rcu_txn_test_debug_duplicate_slot(struct kunit *test)
+{
+	void __rcu *a = RCU_INITIALIZER(T(0));
+	void __rcu *b = RCU_INITIALIZER(T(1));
+	struct rcu_txn_record recs[3];
+
+	need_debug(test);
+	__rcu_txn_record_set(&recs[0], &a, T(0), T(10), TAG);
+	__rcu_txn_record_set(&recs[1], &b, T(1), T(11), TAG);
+	__rcu_txn_record_set(&recs[2], &a, T(10), T(12), TAG);
+	kunit_warning_suppress(test) {
+		__rcu_txn_assert_distinct_slots(recs, ARRAY_SIZE(recs));
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+}
+
+/*
+ * As debug_duplicate_slot, but through rcu_txn_commit().  rcu_txn_record()
+ * accepts a second record of slot a.  The commit warns five times:
+ *
+ * - The duplicate-slot check warns once.
+ * - The install of the second record finds the proxy of the first one.  Both
+ *   install checks warn.
+ * - The settle of the first record finds the proxy of the second one.  The
+ *   settle of the second record finds the new value of the first one.  The
+ *   settle check warns both times.
+ *
+ * The slots are settled in record order, so slot a ends with the new value of
+ * its second record.
+ */
+static void rcu_txn_test_debug_commit_duplicate_slot(struct kunit *test)
+{
+	void __rcu *a = RCU_INITIALIZER(T(0));
+	void __rcu *b = RCU_INITIALIZER(T(1));
+	struct rcu_txn txn;
+
+	need_debug(test);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record(&txn, &a, T(0), T(10), TAG);
+	rcu_txn_record(&txn, &b, T(1), T(11), TAG);
+	rcu_txn_record(&txn, &a, T(10), T(12), TAG);
+	kunit_warning_suppress(test) {
+		KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 5);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(a), T(12));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(b), T(11));
+}
+
+/* record() warns about an old or a new value that carries the slot's tag. */
+static void rcu_txn_test_debug_tagged_value(struct kunit *test)
+{
+	void *tagged = (void *)((unsigned long)T(1) | TAG);
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	need_debug(test);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	kunit_warning_suppress(test) {
+		rcu_txn_record(&txn, &slot, T(0), tagged, TAG);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	kunit_warning_suppress(test) {
+		rcu_txn_record(&txn, &slot, tagged, T(2), TAG);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+}
+
+/* A proxy cannot be installed under a zero tag: nothing would mark it. */
+static void rcu_txn_test_debug_install_zero_tag(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn_group group;
+	struct rcu_txn_record rec;
+
+	need_debug(test);
+	__rcu_txn_group_init(&group);
+	__rcu_txn_record_set(&rec, &slot, T(0), T(1), 0);
+	kunit_warning_suppress(test) {
+		__rcu_txn_record_install(&group, &rec);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+}
+
+/*
+ * A tag must be within RCU_TXN_TAG_MASK.  No bit of it may be set in the
+ * record's address.
+ */
+static void rcu_txn_test_debug_install_bad_tag(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn_group group;
+	struct rcu_txn_record rec;
+	unsigned long addr = (unsigned long)&rec;
+	unsigned long bit;
+
+	need_debug(test);
+	__rcu_txn_group_init(&group);
+
+	/* A bit above the mask, clear in the record's address. */
+	for (bit = RCU_TXN_TAG_MASK + 1; addr & bit; bit <<= 1)
+		;
+	KUNIT_ASSERT_NE(test, bit, 0);
+	__rcu_txn_record_set(&rec, &slot, T(0), T(1), bit);
+	kunit_warning_suppress(test) {
+		__rcu_txn_record_install(&group, &rec);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+
+	/*
+	 * The lowest bit set in the record's address.  A record is aligned,
+	 * so this bit is above the mask as well: both checks warn.
+	 */
+	bit = addr & -addr;
+	__rcu_txn_record_set(&rec, &slot, T(0), T(1), bit);
+	kunit_warning_suppress(test) {
+		__rcu_txn_record_install(&group, &rec);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 2);
+	}
+}
+
+/*
+ * record_chain() updates a record.  It warns about a tag other than the
+ * record's, and about a new value that carries the tag.
+ */
+static void rcu_txn_test_debug_chain_tag(struct kunit *test)
+{
+	void *tagged = (void *)((unsigned long)T(2) | TAG);
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	need_debug(test);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record_chain(&txn, &slot, T(0), T(1), TAG);
+	kunit_warning_suppress(test) {
+		rcu_txn_record_chain(&txn, &slot, T(1), T(2), 2UL);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record_chain(&txn, &slot, T(0), T(1), TAG);
+	kunit_warning_suppress(test) {
+		rcu_txn_record_chain(&txn, &slot, T(1), tagged, TAG);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+}
+
+/*
+ * On a handle declared disjoint, load and record a slot that is already
+ * recorded.  Both warn: see __rcu_txn_disjoint_check().
+ */
+static void rcu_txn_test_debug_disjoint(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	need_debug(test);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_declare_disjoint(&txn);
+	rcu_txn_record_chain(&txn, &slot, T(0), T(1), TAG);
+	kunit_warning_suppress(test) {
+		KUNIT_EXPECT_PTR_EQ(test, rcu_txn_load(&txn, &slot, TAG), T(0));
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	kunit_warning_suppress(test) {
+		rcu_txn_record_chain(&txn, &slot, T(0), T(2), TAG);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+}
+
+/* record_chain() warns about an old value that is not the pending one. */
+static void rcu_txn_test_debug_stale_chain(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	need_debug(test);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record_chain(&txn, &slot, T(0), T(1), TAG);
+	kunit_warning_suppress(test) {
+		rcu_txn_record_chain(&txn, &slot, T(0), T(2), TAG);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+}
+
+/* load() finds another writer's proxy in a slot it has not recorded. */
+static void rcu_txn_test_debug_load_proxy(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn_group group;
+	struct rcu_txn_record rec;
+	struct rcu_txn txn;
+
+	need_debug(test);
+	install_by_hand(&group, &rec, &slot, T(0), T(1));
+	rcu_txn_init(&txn, GFP_KERNEL);
+	kunit_warning_suppress(test) {
+		rcu_txn_load(&txn, &slot, TAG);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+}
+
 static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_single_record),
 	KUNIT_CASE(rcu_txn_test_multi_record),
@@ -564,6 +1019,24 @@ static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_ryw_chain),
 	KUNIT_CASE(rcu_txn_test_disjoint),
 	KUNIT_CASE(rcu_txn_test_consumed_handle),
+	KUNIT_CASE(rcu_txn_test_debug_control),
+	KUNIT_CASE(rcu_txn_test_debug_owner),
+	KUNIT_CASE(rcu_txn_test_debug_owner_ctx),
+	KUNIT_CASE(rcu_txn_test_debug_record_over_proxy),
+	KUNIT_CASE(rcu_txn_test_debug_install_over_proxy),
+	KUNIT_CASE(rcu_txn_test_debug_install_over_settled),
+	KUNIT_CASE(rcu_txn_test_debug_settle_clobbered),
+	KUNIT_CASE(rcu_txn_test_debug_single_record_changed),
+	KUNIT_CASE(rcu_txn_test_debug_commit_install_changed),
+	KUNIT_CASE(rcu_txn_test_debug_duplicate_slot),
+	KUNIT_CASE(rcu_txn_test_debug_commit_duplicate_slot),
+	KUNIT_CASE(rcu_txn_test_debug_tagged_value),
+	KUNIT_CASE(rcu_txn_test_debug_install_zero_tag),
+	KUNIT_CASE(rcu_txn_test_debug_install_bad_tag),
+	KUNIT_CASE(rcu_txn_test_debug_chain_tag),
+	KUNIT_CASE(rcu_txn_test_debug_disjoint),
+	KUNIT_CASE(rcu_txn_test_debug_stale_chain),
+	KUNIT_CASE(rcu_txn_test_debug_load_proxy),
 	{}
 };
 
-- 
2.47.3

