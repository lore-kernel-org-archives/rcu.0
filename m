Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695561;
	b=Vc9KvG7QeqZ3JIVRiaK+8AcX9hRGPb5EQhGyDmlViCLMkQUqVeScGIzdCt9lpQ+rY9XX
	 ShJw/v1F7g2yaBSD66DparIugqxoMt/kzwB0Dtio4nYEHfL6DLVh3hTeH5mrQWVOddpF1
	 /XSbWcCNMs3QiW97DshMMgGfQDyFMofKHtgBd6GTqCcREoznMHadjUIvsY6dTfVoNjndz
	 om1/j3SgwWPpsV5Cj/i09KME1xv4HZZb1KIbcImIdcDfn45rCcMRzCvdkL5Uc4ywvZGXw
	 6MLw7wF0QKCNtC+OGC/M9RQQ9lgdsMrZv+DQuu0up+fv+MyOAZJLQDqqsCyu6LsROcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695561;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=m85UgNtktW1G9c6MQ14lrQvPQAuVs6cgnyGnVIXKtaE=;
	b=s2hLFSlEO+RB1ZDPrC84t7bHdL3q9GxDgNx4aBY+CmIUOrZcQolrsWSqVsisWmDKANFG
	 T2+5KH/TLYQW3Y0OFDibj2h/owAwr5hhj4NuLkYp4eyPZV/+3Rmz6dQZXXDzrd0kzdncb
	 wcC3leG6QpRm06MPfPStwqvSa3Cf0Cb+HtuApfKHUnQfrhYXnLPEu/BmZglIsr34EvJhR
	 YVJmNjmKjAQI6m1vKxksAt/0HmA2yZte0sY9+yHyBmeJi8i3AtuBGXj8B8WQdwxZEqpAJ
	 gFKAkuFgIm+otIp9+RHxWyoJ20HIDL57MuxGuejtZYPh06dniPzQbOd3HtZ34R7zu2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=sWq+I3F7;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6408606A6B7;
	Sat, 19 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6408606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=sWq+I3F7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695557;
	bh=m85UgNtktW1G9c6MQ14lrQvPQAuVs6cgnyGnVIXKtaE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=sWq+I3F7qPEJ45n+AqoZ2OYH2tp628QRv3/lPbwBmk4QK9TVt4mMvKlkVSUfADLq0
	 WYTSgu0TIiZWryFedcv28O8jjO+dWn/ul8KGnWDKRsu07gU315k4sWp2s289pxI02H
	 bplkVUqoU9RHCtOaG7RJCa5nCTJPUNxmIlKJuhi4nuObBhHMxPgfTbDFC8IsjUSflf
	 Ju3rhVX4rWNSCW/rHwVoonbs+Oqq60+mH5mnTyKsK+iWnJ02nSXVT9dSWgfOmU8bH9
	 /SoTU6slvNavRj1X/xvBOzCA05R/Pv0wG4ayCNxmlmEhk3WVnWRYF/XO2f2qDmZsK5
	 zqw+7RJZJZ3sg==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DP1H6szjd8;
	Sat, 19 Dec 2026 10:52:37 -0500 (EST)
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
Subject: [RFC PATCH v2 14/15] samples: Add a cache on RCU pseudo-transactions under one mutex
Date: Sat, 19 Dec 2026 10:52:27 -0500
Message-ID: <20261219155230.1085431-15-mathieu.desnoyers@efficios.com>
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

Show the hlist and the list of RCU pseudo-transactions working together.
The sample is a cache.  A hash table of rcu_txn_hlist buckets finds its
entries by key.  An rcu_txn_list keeps the same entries, newest first.
Lookup threads find entries under RCU alone.  They mark the entries they
find as referenced.  Writer threads insert, update and delete entries
under one mutex.  An insertion into a full cache evicts the oldest
entry.  Before that, it moves the referenced entries it finds at the
tail to the front: they get a second chance.

Each change is one transaction over both structures.  The sample shows
three uses of the API:

- One commit for an insertion that evicts.  It links the new entry,
  moves the entries that get a second chance and unlinks the victim,
  all with one store.
- rcu_txn_reserve() before the mutex is taken.  So an insertion
  allocates nothing in the critical section.  If the reserve fails, the
  insertion stops there.  Once it succeeds, no record can fail.  So the
  loop that gives second chances can clear the referenced flag of an
  entry when it records the move of that entry: no cancel has to set it
  back.
- A local transaction, rcu_txn_init_local(), for the deletion.  It
  allocates nothing and cannot fail.  It disables preemption, and
  mutex_lock() can sleep.  So the deletion starts it only once it holds
  the mutex.

The comment at the top of samples/rcu_txn/rcu_txn_cache_mutex.c
describes the cache in full.

One more thread reads both structures.  It takes the entry at the tail
of the list, then looks its key up in the hash table.  An entry is
linked into both structures in one commit, and a later commit unlinks it
from both.  So the reader counts two kinds of errors:

- missing: the lookup misses an entry that is still linked in the list;
- stale: a lookup still finds an entry once it shows as unlinked in the
  list.

The reader runs in steps.  It loads the tail and looks its key up.  It
then tests whether the entry is unlinked, and if so looks the key up
again.  Each step must see at least the commits that the step before
saw.  Otherwise the reader could see a commit in the list and miss it in
the hash table, and count an error that is not there.  So the reader
loads the tail with a load-acquire, and it runs smp_rmb() between its
steps.

A sample changed by hand to commit its list and hash table edits in two
transactions made the reader count errors, in either order.

Tested as a module on x86_64, under QEMU/KVM with 4 CPUs.  The kernel
had PROVE_LOCKING and DEBUG_RCU_TXN, and was built with and without
PREEMPT_RT.  The module was loaded with duration_ms=3000 and unloaded,
then loaded and unloaded again with duration_ms=1000.  It ran with two
lookup threads and two writers.  In both builds:

- no lookup found an entry that holds the value of another key;
- the hash table and the list held the same entries at the end;
- the reader of both structures counted no missing and no stale entry;
- lockdep and DEBUG_RCU_TXN reported nothing.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 Documentation/RCU/rcu_txn.rst         |  13 +
 MAINTAINERS                           |   1 +
 samples/Kconfig                       |  13 +
 samples/Makefile                      |   1 +
 samples/rcu_txn/Makefile              |   2 +
 samples/rcu_txn/rcu_txn_cache_mutex.c | 457 ++++++++++++++++++++++++++
 6 files changed, 487 insertions(+)
 create mode 100644 samples/rcu_txn/Makefile
 create mode 100644 samples/rcu_txn/rcu_txn_cache_mutex.c

diff --git a/Documentation/RCU/rcu_txn.rst b/Documentation/RCU/rcu_txn.rst
index 8f24e685451b..20c4bd541168 100644
--- a/Documentation/RCU/rcu_txn.rst
+++ b/Documentation/RCU/rcu_txn.rst
@@ -316,6 +316,19 @@ of the ``_rcu`` operation.
 	bug of the caller leaves it without a descriptor.  It then reports
 	through ``CHECK_DATA_CORRUPTION()`` and leaves the list unchanged.
 
+Samples
+=======
+
+``samples/rcu_txn/`` holds a cache.  A hash table of ``rcu_txn_hlist``
+buckets finds its entries by key.  An ``rcu_txn_list`` keeps the same
+entries, newest first.  Lookups run under RCU alone, and mark the entries
+they find.  Before an eviction, the marked entries at the tail get a second
+chance: they move to the front.
+
+Each change is one transaction over both structures.  ``rcu_txn_cache_mutex``
+excludes its writers with a single mutex.  ``CONFIG_SAMPLE_RCU_TXN`` builds
+it.
+
 Debugging
 =========
 
diff --git a/MAINTAINERS b/MAINTAINERS
index d79734e4e35c..73188087b8d1 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23496,6 +23496,7 @@ F:	Documentation/litmus-tests/rcu/RCU-txn+*
 F:	include/linux/rcu_txn*.h
 F:	lib/rcu_txn*
 F:	lib/tests/rcu_txn_kunit.c
+F:	samples/rcu_txn/
 
 RCUTORTURE TEST FRAMEWORK
 M:	"Paul E. McKenney" <paulmck@kernel.org>
diff --git a/samples/Kconfig b/samples/Kconfig
index 744d991ea620..f70a31dda8c7 100644
--- a/samples/Kconfig
+++ b/samples/Kconfig
@@ -103,6 +103,19 @@ config SAMPLE_KFIFO
 
 	  If in doubt, say "N" here.
 
+config SAMPLE_RCU_TXN
+	tristate "Build RCU pseudo-transaction examples -- loadable modules only"
+	depends on m
+	select RCU_TXN
+	help
+	  Build sample modules of a cache on RCU pseudo-transactions.  Each
+	  module runs for duration_ms milliseconds (2 seconds by default) when
+	  it is loaded, then reports what it did.
+	  The comment at the top of each file in samples/rcu_txn/ describes
+	  the cache.
+
+	  If in doubt, say "N" here.
+
 config SAMPLE_KDB
 	tristate "Build kdb command example -- loadable modules only"
 	depends on KGDB_KDB && m
diff --git a/samples/Makefile b/samples/Makefile
index 07641e177bd8..63bbf54e449d 100644
--- a/samples/Makefile
+++ b/samples/Makefile
@@ -18,6 +18,7 @@ subdir-$(CONFIG_SAMPLE_LANDLOCK)	+= landlock
 obj-$(CONFIG_SAMPLE_LIVEPATCH)		+= livepatch/
 subdir-$(CONFIG_SAMPLE_PIDFD)		+= pidfd
 obj-$(CONFIG_SAMPLE_QMI_CLIENT)		+= qmi/
+obj-$(CONFIG_SAMPLE_RCU_TXN)		+= rcu_txn/
 obj-$(CONFIG_SAMPLE_RPMSG_CLIENT)	+= rpmsg/
 subdir-$(CONFIG_SAMPLE_SECCOMP)		+= seccomp
 subdir-$(CONFIG_SAMPLE_TIMER)		+= timers
diff --git a/samples/rcu_txn/Makefile b/samples/rcu_txn/Makefile
new file mode 100644
index 000000000000..6d7845352afc
--- /dev/null
+++ b/samples/rcu_txn/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_SAMPLE_RCU_TXN) += rcu_txn_cache_mutex.o
diff --git a/samples/rcu_txn/rcu_txn_cache_mutex.c b/samples/rcu_txn/rcu_txn_cache_mutex.c
new file mode 100644
index 000000000000..51eace9453d3
--- /dev/null
+++ b/samples/rcu_txn/rcu_txn_cache_mutex.c
@@ -0,0 +1,457 @@
+// SPDX-License-Identifier: LGPL-2.1-or-later
+/*
+ * A cache on RCU pseudo-transactions, its writers under one mutex
+ *
+ * Copyright (C) 2026 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
+ *
+ * A hash table of rcu_txn_hlist buckets finds the entries by key.  An
+ * rcu_txn_list keeps the same entries, from the most recently inserted or
+ * moved to the oldest.  Each change is one transaction over the hash table
+ * and the list, so a reader finds an entry in both or in neither.  Lookup
+ * threads find entries under RCU alone.  They mark the entries they find as
+ * referenced.  Writer threads insert, update and delete entries under one
+ * mutex.  One more thread reads both structures: see cache_tail_fn().
+ *
+ * The cache holds CACHE_SIZE entries at most.  An insertion into a full cache
+ * evicts the oldest entry, at the tail of the list.  Before that, it gives a
+ * second chance to the referenced entries it finds at the tail: it moves them
+ * to the front.  At most CACHE_CHANCES entries get a second chance per
+ * eviction.
+ *
+ * A commit switches all the links of its transaction with one store.  An
+ * insertion that evicts does all of this in one commit:
+ * - link the new entry into its bucket and at the front of the list
+ * - move the entries that get a second chance
+ * - unlink the victim from its bucket and from the list
+ * An update is one commit too.  It replaces the entry in its bucket.  In the
+ * list, it unlinks the old entry and links the new one at the front.
+ *
+ * No transaction allocates under the mutex, so none can fail there:
+ * - An insertion records up to CACHE_RECORDS, too many for a local
+ *   transaction.  It reserves them before it takes the mutex.  If the
+ *   reserve fails, the insertion stops there.
+ * - A deletion records at most six records.  They fit a local transaction
+ *   (rcu_txn_init_local()), which holds RCU_TXN_LOCAL_CAP records and
+ *   allocates nothing.  A local transaction disables preemption, and
+ *   mutex_lock() can sleep.  So the deletion starts the transaction only
+ *   once it holds the mutex.
+ *
+ * Once its reserve succeeds, an insertion is never cancelled.  So the loop
+ * that gives second chances can clear the referenced flag of an entry when it
+ * records the move of that entry: no cancel path has to set it back.
+ *
+ * The sample runs for duration_ms when it is loaded.  Then it checks that the
+ * hash table and the list hold the same entries, and reports what it did.  An
+ * allocation failure stops the writers.
+ */
+
+#define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
+
+#include <linux/delay.h>
+#include <linux/hash.h>
+#include <linux/kthread.h>
+#include <linux/module.h>
+#include <linux/mutex.h>
+#include <linux/random.h>
+#include <linux/rcu_txn.h>
+#include <linux/rcu_txn_hlist.h>
+#include <linux/rcu_txn_list.h>
+#include <linux/slab.h>
+
+#define CACHE_HASH_BITS	6
+#define CACHE_KEYS	512	/* keys are 0 to CACHE_KEYS - 1 */
+#define CACHE_SIZE	128	/* entries held at most */
+#define CACHE_CHANCES	4	/* second chances an eviction gives at most */
+#define CACHE_THREADS	16	/* of each kind, at most */
+
+/*
+ * The most records an insertion takes:
+ * - three to link the entry into its bucket, with its pprev and its
+ *   successor's
+ * - two to link it at the front of the list
+ * - six for each second chance
+ * - six for the eviction, with the evicted node's pprev and the unlinked
+ *   mark in its next
+ */
+#define CACHE_RECORDS	(5 + 6 * CACHE_CHANCES + 6)
+
+static unsigned int nr_lookups = 2;
+module_param(nr_lookups, uint, 0444);
+MODULE_PARM_DESC(nr_lookups, "Lookup threads");
+
+static unsigned int nr_writers = 2;
+module_param(nr_writers, uint, 0444);
+MODULE_PARM_DESC(nr_writers, "Writer threads");
+
+static unsigned int duration_ms = 2000;
+module_param(duration_ms, uint, 0444);
+MODULE_PARM_DESC(duration_ms, "How long the threads run, from the load");
+
+struct cache_entry {
+	unsigned long key;
+	unsigned long value;			/* key + CACHE_KEYS * version */
+	struct rcu_txn_hlist_node hnode;	/* in its bucket */
+	struct rcu_txn_list_node lru;		/* in the list, newest first */
+	struct rcu_head rcu;
+	bool referenced;			/* found since it last moved */
+};
+
+static struct rcu_txn_hlist_head cache_hash[1 << CACHE_HASH_BITS];
+static RCU_TXN_LIST_HEAD(cache_lru);
+static DEFINE_MUTEX(cache_mutex);	/* excludes the writers */
+static unsigned int cache_count;	/* entries, under cache_mutex */
+
+static atomic_long_t nr_lookup, nr_hit, nr_bad, nr_tail, nr_missing, nr_stale,
+		     nr_insert, nr_update, nr_delete, nr_evict, nr_chance,
+		     nr_nomem;
+
+/* Set at the first allocation failure, which stops the writers. */
+static bool cache_failed;
+
+static void cache_fail(void)
+{
+	atomic_long_inc(&nr_nomem);
+	WRITE_ONCE(cache_failed, true);
+}
+
+static struct rcu_txn_hlist_head *cache_bucket(unsigned long key)
+{
+	return &cache_hash[hash_long(key, CACHE_HASH_BITS)];
+}
+
+/* Find the entry of @key, under RCU or with cache_mutex held. */
+static struct cache_entry *cache_find(unsigned long key)
+{
+	struct cache_entry *e;
+
+	rcu_txn_hlist_for_each_entry_rcu(e, cache_bucket(key), hnode,
+					 lockdep_is_held(&cache_mutex))
+		if (e->key == key)
+			return e;
+	return NULL;
+}
+
+static int cache_lookup_fn(void *arg)
+{
+	unsigned long lookups = 0, hits = 0, bad = 0;
+
+	while (!kthread_should_stop()) {
+		unsigned long key = get_random_u32_below(CACHE_KEYS);
+		struct cache_entry *e;
+
+		rcu_read_lock();
+		e = cache_find(key);
+		if (e) {
+			hits++;
+			if (e->value % CACHE_KEYS != key)
+				bad++;
+			if (!READ_ONCE(e->referenced))
+				WRITE_ONCE(e->referenced, true);
+		}
+		rcu_read_unlock();
+		lookups++;
+		cond_resched();
+	}
+	atomic_long_add(lookups, &nr_lookup);
+	atomic_long_add(hits, &nr_hit);
+	atomic_long_add(bad, &nr_bad);
+	return 0;
+}
+
+/*
+ * Record in @txn the second chances, then the eviction of the entry left at
+ * the tail of the list (see the top of this file).  Return the victim.  The
+ * caller frees it a grace period after the commit.
+ */
+static struct cache_entry *cache_evict_prepare(struct rcu_txn *txn)
+{
+	struct rcu_txn_list_node *head = &cache_lru.node;
+	struct cache_entry *e;
+	unsigned int chances;
+
+	for (chances = 0; ; chances++) {
+		/* The tail, as the moves already recorded in @txn leave it. */
+		e = container_of(rcu_txn_list_pending(txn, &head->prev),
+				 struct cache_entry, lru);
+		if (chances == CACHE_CHANCES || !READ_ONCE(e->referenced))
+			break;
+		WRITE_ONCE(e->referenced, false);
+		rcu_txn_list_move_after_prepare(txn, &e->lru, head);
+	}
+	atomic_long_add(chances, &nr_chance);
+	rcu_txn_hlist_del_prepare(txn, &e->hnode);
+	rcu_txn_list_del_prepare(txn, &e->lru);
+	return e;
+}
+
+/* Insert @key, or update it, at version @version. */
+static void cache_insert(unsigned long key, unsigned long version)
+{
+	struct cache_entry *new, *old, *victim = NULL;
+	struct rcu_txn txn;
+
+	new = kzalloc_obj(*new, GFP_KERNEL);
+	if (!new) {
+		cache_fail();
+		return;
+	}
+	new->key = key;
+	new->value = key + CACHE_KEYS * version;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	if (!rcu_txn_reserve(&txn, CACHE_RECORDS)) {
+		rcu_txn_cancel(&txn);
+		cache_fail();
+		kfree(new);
+		return;
+	}
+
+	mutex_lock(&cache_mutex);
+	old = cache_find(key);
+	if (old) {
+		/* The new entry takes the old one's place in its bucket. */
+		rcu_txn_hlist_replace_prepare(&txn, &old->hnode, &new->hnode);
+		rcu_txn_list_del_prepare(&txn, &old->lru);
+		victim = old;
+	} else {
+		if (cache_count == CACHE_SIZE)
+			victim = cache_evict_prepare(&txn);
+		rcu_txn_hlist_add_head_prepare(&txn, &new->hnode,
+					       cache_bucket(key));
+	}
+	rcu_txn_list_add_after_prepare(&txn, &new->lru, &cache_lru.node);
+	/* The reserve covers every record, so the commit cannot fail. */
+	WARN_ON_ONCE(rcu_txn_commit(&txn));
+	if (!victim)
+		cache_count++;
+	mutex_unlock(&cache_mutex);
+
+	if (old)
+		atomic_long_inc(&nr_update);
+	else
+		atomic_long_inc(victim ? &nr_evict : &nr_insert);
+	if (victim)
+		kfree_rcu(victim, rcu);
+}
+
+static void cache_delete(unsigned long key)
+{
+	struct cache_entry *e;
+	struct rcu_txn txn;
+
+	mutex_lock(&cache_mutex);
+	e = cache_find(key);
+	if (e) {
+		/* At most six records: a local transaction cannot fail. */
+		rcu_txn_init_local(&txn);
+		rcu_txn_hlist_del_prepare(&txn, &e->hnode);
+		rcu_txn_list_del_prepare(&txn, &e->lru);
+		WARN_ON_ONCE(rcu_txn_commit(&txn));
+		cache_count--;
+	}
+	mutex_unlock(&cache_mutex);
+
+	if (e) {
+		atomic_long_inc(&nr_delete);
+		kfree_rcu(e, rcu);
+	}
+}
+
+/*
+ * Check that a reader finds an entry in both structures or in neither.  One
+ * commit links an entry into the list and the hash table, and a later commit
+ * unlinks it from both.  The reader takes the entry at the tail of the list,
+ * then looks its key up in the hash table.  It checks two things:
+ *
+ * - The lookup finds the entry, unless a commit unlinked it meanwhile.  In
+ *   that case, the entry also shows as unlinked in the list.  An entry that
+ *   the lookup misses and that is still linked is counted as missing.
+ * - Once the entry shows as unlinked in the list, a second lookup does not
+ *   find it.  An entry that it finds is counted as stale.
+ *
+ * Each step must see at least the commits that the step before saw, or the
+ * reader would count false errors: see "Ordering" in <linux/rcu_txn.h>.  The
+ * tail is loaded with a load-acquire, which orders the loads of the first
+ * lookup after it.  smp_rmb() orders each later step after the loads of the
+ * step before.
+ */
+static int cache_tail_fn(void *arg)
+{
+	struct rcu_txn_list_node *head = &cache_lru.node;
+	unsigned long tails = 0, missing = 0, stale = 0;
+
+	while (!kthread_should_stop()) {
+		struct rcu_txn_list_node *node;
+		struct cache_entry *e;
+		bool found;
+
+		rcu_read_lock();
+		node = rcu_txn_list_prev_acquire_rcu(head);
+		if (node != head) {
+			e = container_of(node, struct cache_entry, lru);
+			tails++;
+			found = cache_find(e->key) == e;
+			/* Order the test below after the lookup's loads. */
+			smp_rmb();
+			if (rcu_txn_list_unlinked(&e->lru)) {
+				/* Order the second lookup after that test. */
+				smp_rmb();
+				if (cache_find(e->key) == e)
+					stale++;
+			} else if (!found) {
+				missing++;
+			}
+		}
+		rcu_read_unlock();
+		cond_resched();
+	}
+	atomic_long_add(tails, &nr_tail);
+	atomic_long_add(missing, &nr_missing);
+	atomic_long_add(stale, &nr_stale);
+	return 0;
+}
+
+static int cache_writer_fn(void *arg)
+{
+	unsigned long version = 0;
+
+	while (!kthread_should_stop()) {
+		unsigned long key = get_random_u32_below(CACHE_KEYS);
+
+		/* After an allocation failure, wait to be stopped. */
+		if (READ_ONCE(cache_failed)) {
+			msleep(20);
+			continue;
+		}
+		if (get_random_u32_below(8))
+			cache_insert(key, ++version);
+		else
+			cache_delete(key);
+		cond_resched();
+	}
+	return 0;
+}
+
+/*
+ * Check the cache with the threads stopped.  Every entry of the hash table and
+ * of the list must be found in its bucket.  The hash table, the list and the
+ * list walked backward must each hold cache_count entries.
+ */
+static bool cache_check(void)
+{
+	unsigned int in_hash = 0, in_list = 0, in_reverse = 0, i;
+	struct cache_entry *e;
+	bool ok = true;
+
+	rcu_read_lock();
+	for (i = 0; i < ARRAY_SIZE(cache_hash); i++) {
+		rcu_txn_hlist_for_each_entry_rcu(e, &cache_hash[i], hnode) {
+			ok &= cache_find(e->key) == e;
+			in_hash++;
+		}
+	}
+	rcu_txn_list_for_each_entry_rcu(e, &cache_lru, lru) {
+		ok &= cache_find(e->key) == e;
+		in_list++;
+	}
+	rcu_txn_list_for_each_entry_reverse_rcu(e, &cache_lru, lru)
+		in_reverse++;
+	rcu_read_unlock();
+	return ok && in_hash == cache_count && in_list == cache_count &&
+	       in_reverse == cache_count;
+}
+
+/*
+ * Free every entry without unlinking it.  The threads are stopped, so no reader
+ * or writer is left.  This allocates nothing, so it cannot fail.
+ */
+static void cache_free_all(void)
+{
+	struct rcu_txn_list_node *node, *next;
+	unsigned int i;
+
+	for (node = rcu_txn_list_next_check(&cache_lru.node, true);
+	     node != &cache_lru.node; node = next) {
+		next = rcu_txn_list_next_check(node, true);
+		kfree(container_of(node, struct cache_entry, lru));
+	}
+	rcu_txn_list_init(&cache_lru);
+	for (i = 0; i < ARRAY_SIZE(cache_hash); i++)
+		rcu_txn_hlist_init(&cache_hash[i]);
+	cache_count = 0;
+}
+
+/* Start a thread, or report why not. */
+static struct task_struct *cache_start(int (*fn)(void *), const char *name,
+				       unsigned int i)
+{
+	struct task_struct *task = kthread_run(fn, NULL, name, i);
+
+	if (IS_ERR(task))
+		pr_err("could not start %s/%u: %ld\n", name, i, PTR_ERR(task));
+	return task;
+}
+
+static int __init cache_init(void)
+{
+	struct task_struct *threads[2 * CACHE_THREADS + 1];
+	unsigned int i, n = 0;
+	int err = 0;
+	bool ok;
+
+	for (i = 0; !err && i < min(nr_lookups, CACHE_THREADS); i++) {
+		threads[n] = cache_start(cache_lookup_fn, "rcu_txn_lookup", i);
+		err = PTR_ERR_OR_ZERO(threads[n]);
+		n += !err;
+	}
+	for (i = 0; !err && i < min(nr_writers, CACHE_THREADS); i++) {
+		threads[n] = cache_start(cache_writer_fn, "rcu_txn_writer", i);
+		err = PTR_ERR_OR_ZERO(threads[n]);
+		n += !err;
+	}
+	if (!err) {
+		threads[n] = cache_start(cache_tail_fn, "rcu_txn_tail", 0);
+		err = PTR_ERR_OR_ZERO(threads[n]);
+		n += !err;
+	}
+	if (!err)
+		msleep(duration_ms);
+	for (i = 0; i < n; i++)
+		kthread_stop(threads[i]);
+	if (err) {
+		cache_free_all();
+		return err;
+	}
+
+	ok = cache_check();
+	pr_info("%ld lookups, %ld hits, %ld bad; %ld tails, %ld missing, %ld stale; %ld insertions, %ld updates, %ld deletions, %ld evictions, %ld second chances, %ld allocation failures; %u entries\n",
+		atomic_long_read(&nr_lookup), atomic_long_read(&nr_hit),
+		atomic_long_read(&nr_bad), atomic_long_read(&nr_tail),
+		atomic_long_read(&nr_missing), atomic_long_read(&nr_stale),
+		atomic_long_read(&nr_insert),
+		atomic_long_read(&nr_update), atomic_long_read(&nr_delete),
+		atomic_long_read(&nr_evict), atomic_long_read(&nr_chance),
+		atomic_long_read(&nr_nomem), cache_count);
+	if (!ok)
+		pr_err("the hash table and the list disagree\n");
+	if (atomic_long_read(&nr_bad))
+		pr_err("a lookup found an entry whose value is not its key's\n");
+	if (atomic_long_read(&nr_missing))
+		pr_err("an entry at the tail of the list was not in the hash table\n");
+	if (atomic_long_read(&nr_stale))
+		pr_err("an entry unlinked from the list was still in the hash table\n");
+	if (READ_ONCE(cache_failed))
+		pr_warn("an allocation failed, which stopped the writers\n");
+	cache_free_all();
+	return 0;
+}
+
+static void __exit cache_exit(void)
+{
+}
+
+module_init(cache_init);
+module_exit(cache_exit);
+
+MODULE_DESCRIPTION("A cache on RCU pseudo-transactions, its writers under one mutex");
+MODULE_LICENSE("GPL");
-- 
2.47.3

