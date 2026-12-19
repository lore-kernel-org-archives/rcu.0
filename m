Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695559;
	b=ABuAVVvDTsFI+qNLhUwnIHGwPqYd5Tm/R8amL1ljNx7NfwKc35dZzPZHJCKDQ9ikUN8s
	 CFVtBcpAao2jqTIBFUo2VOmsAPdXQsLR19IGIG4fWXoXKRW8FjuztnY+xJ5ViGsYCBfd2
	 NQZrpesMOJgVCbYbXmL95QhwvRmBn8JHVrjj67blT4UpdzFUA0DUt1kbxmhp7biwhuKKQ
	 0toBGNDQvvc8LzHJ/8dn5I7V0c8ik4ptLj66ZoIf7CGUQmGN7jGk/pyXHt218vqCsGSSR
	 KeiP/0TizwLmcBXLapNAzNzfgq58RLHPiN3lWI5sAhB5bFt2X2JRBprRZn1Qa/IzOTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695559;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Je4HeBMXx3NYBi2hO3jlJTejIDvBhWgwi1JKtNX05yA=;
	b=FJTQbUz7SL75rfzO08EDd1pHqc/DWHtduQDWyCOAdG+sfcUZbp4eKU2u+nqSs4uqkRRt
	 9tFLuT3/l/a6UDLRnYQ0j7QjELpJ6HvtsliRF7ha7OYNHP5GHtTrdUYpQ93SiXH/rVNE0
	 eb04ItZqcmhXPHO4Tx41pYyGo55BaZnCfBxtY34kRgnTACNyPidBBUBc+TaVzWp7SNmZO
	 4e+pZpXzKz6kcnXzXvy8uXGTEyVBzKxLUrkH9aFHgxgAyOXBtycUc+YA9GGsLil54Zj30
	 2yWS6gg39slzMpnxU1cZgoF40+OP0HeDJuAg7sOKs6basiWulMN93qn6xUCFitwAdDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=APIohJzn;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9505C606A336;
	Sat, 19 Dec 2026 15:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9505C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=APIohJzn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695551;
	bh=Je4HeBMXx3NYBi2hO3jlJTejIDvBhWgwi1JKtNX05yA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=APIohJzngYDXjv3BwPKdiX2YP0JQ39mgR9BcW0W5IGAjVt8WB1zpcz3NZXnK21xKC
	 3sV44v0WJyNBq2v2gJxGSAqNpPAL5/tFx80mOekMYRWL8FEum2PSczdyZtYBXnt469
	 GPZinvG9dB9oPH+Yh/CUSWRwao9JIBwn+BGqGHswaWweOfJZ13aCRgKjbcV86GBdLx
	 VSYKc3fmK/rskPGAehJrJkbkPKm6f/ymnservtvCxorWhKifiSbGyVZ0jFfUbHQvYw
	 M2py0WUxsoOkQ45svDVyduA1DJJk18dL+qBoXct+xqxyzrpzeUSR6flsZPWA3Gt6KG
	 cojaWCRt9VF4Q==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DH3bqkzhNr;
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
Subject: [RFC PATCH v2 02/15] rcu_txn: Add KUnit tests
Date: Sat, 19 Dec 2026 10:52:15 -0500
Message-ID: <20261219155230.1085431-3-mathieu.desnoyers@efficios.com>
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

Test the RCU pseudo-transactions.  The tests cover:

- commits of one record and of several records
- the three steps of a commit as a reader observes them: install, flip
  and settle
- typed slots
- growth and reservation of a transaction
- the alignment of a descriptor on a cache line
- the alignment of its records, so that the tag bits of their addresses
  are clear
- cancellation
- the sticky allocation failure, forced and real (a reserve too large
  for the allocator)
- a zero tag, which is legal in a single-record transaction: it
  installs no proxy
- reading back one's own writes
- a handle declared disjoint
- use of a consumed handle

rcu_txn_commit() runs the three steps back to back, so a test cannot
stop between two of them.  The tests call the helper of each step by
hand instead.  After each one, the test thread reads the slot as a
reader does, and checks what it resolves.  The helpers of install and
flip come from lib/rcu_txn_internal.h.

Using a consumed handle reports through WARN_ON_ONCE().  The tests
suppress these warnings and count them.  On an architecture that does
not define __WARN_FLAGS, a suppressed WARN_ON_ONCE() still uses up its
one warning.  A second run of the suite then sees none.  So there the
tests only check that the count is at most one: see
EXPECT_ONE_WARNING().

The KUnit suite has 14 cases at this commit.  It passes on x86_64 under
QEMU/KVM with 4 CPUs.  The kernel has PROVE_LOCKING,
PROVE_RAW_LOCK_NESTING and DEBUG_ATOMIC_SLEEP.  It passes with and
without PREEMPT_RT.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 MAINTAINERS               |   1 +
 lib/Kconfig.debug         |  14 +
 lib/tests/Makefile        |   1 +
 lib/tests/rcu_txn_kunit.c | 578 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 594 insertions(+)
 create mode 100644 lib/tests/rcu_txn_kunit.c

diff --git a/MAINTAINERS b/MAINTAINERS
index 60b065bf04ff..76afbb290359 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23493,6 +23493,7 @@ L:	rcu@vger.kernel.org
 S:	Maintained
 F:	include/linux/rcu_txn*.h
 F:	lib/rcu_txn*
+F:	lib/tests/rcu_txn_kunit.c
 
 RCUTORTURE TEST FRAMEWORK
 M:	"Paul E. McKenney" <paulmck@kernel.org>
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 2d22638ec13a..e196a385fc66 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2892,6 +2892,20 @@ config LIST_PRIVATE_KUNIT_TEST
 
 	  If unsure, say N.
 
+config RCU_TXN_KUNIT_TEST
+	tristate "KUnit Test for single-writer RCU pseudo-transactions" if !KUNIT_ALL_TESTS
+	depends on KUNIT
+	select RCU_TXN
+	default KUNIT_ALL_TESTS
+	help
+	  This builds the KUnit test suite of the single-writer RCU
+	  pseudo-transactions defined in include/linux/rcu_txn.h.  It tests
+	  the commit of a transaction as readers observe it, and the
+	  lifecycle of a transaction handle, including the use of a consumed
+	  handle.
+
+	  If unsure, say N.
+
 config HASHTABLE_KUNIT_TEST
 	tristate "KUnit Test for Kernel Hashtable structures" if !KUNIT_ALL_TESTS
 	depends on KUNIT
diff --git a/lib/tests/Makefile b/lib/tests/Makefile
index df0537e1b91f..2bfd30881845 100644
--- a/lib/tests/Makefile
+++ b/lib/tests/Makefile
@@ -46,6 +46,7 @@ obj-$(CONFIG_OVERFLOW_KUNIT_TEST) += overflow_kunit.o
 obj-$(CONFIG_PRANDOM_KUNIT_TEST) += random32_kunit.o
 obj-$(CONFIG_PRINTF_KUNIT_TEST) += printf_kunit.o
 obj-$(CONFIG_RANDSTRUCT_KUNIT_TEST) += randstruct_kunit.o
+obj-$(CONFIG_RCU_TXN_KUNIT_TEST) += rcu_txn_kunit.o
 obj-$(CONFIG_SCANF_KUNIT_TEST) += scanf_kunit.o
 obj-$(CONFIG_SEQ_BUF_KUNIT_TEST) += seq_buf_kunit.o
 obj-$(CONFIG_SLUB_KUNIT_TEST) += slub_kunit.o
diff --git a/lib/tests/rcu_txn_kunit.c b/lib/tests/rcu_txn_kunit.c
new file mode 100644
index 000000000000..7b8aee2eef9f
--- /dev/null
+++ b/lib/tests/rcu_txn_kunit.c
@@ -0,0 +1,578 @@
+// SPDX-License-Identifier: LGPL-2.1-or-later
+/*
+ * KUnit tests of the single-writer RCU pseudo-transactions
+ *
+ * Copyright (C) 2026 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
+ */
+
+#include <kunit/test.h>
+#include <linux/align.h>
+#include <linux/bug.h>
+#include <linux/cache.h>
+#include <linux/rcu_txn.h>
+#include <linux/rcupdate.h>
+#include <linux/string.h>
+
+#include "../rcu_txn_internal.h"	/* the steps of a commit */
+
+/* The proxy tag: bit 0.  No T() value below carries it. */
+#define TAG	1UL
+
+/* Opaque slot values with the tag bit clear. */
+#define T(n)	((void *)(((unsigned long)(n) + 1) << 8))
+
+/*
+ * Without __WARN_FLAGS, WARN_ON_ONCE() uses DO_ONCE_LITE_IF(), which marks the
+ * warning done even when KUnit suppresses it.  A later run of the suite then
+ * sees none, so check for at most one.  With __WARN_FLAGS, report_bug() checks
+ * for suppression first.  A suppressed warning then does not use up its one
+ * warning, and the count is exact.
+ */
+#ifdef __WARN_FLAGS
+# define EXPECT_ONE_WARNING(test)					\
+	KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1)
+#else
+# define EXPECT_ONE_WARNING(test)					\
+	KUNIT_EXPECT_LE(test, KUNIT_SUPPRESSED_WARNING_COUNT(), 1)
+#endif
+
+/*
+ * Each test is the only writer of the structures it builds.  It reads them
+ * as a writer, outside of any RCU read-side critical section.  It uses
+ * rcu_access_pointer(), or rcu_txn_dereference_check() with a true condition.
+ *
+ * Some tests read as a reader instead, through read_slot() below.  They check
+ * what they read only after rcu_read_unlock(), because a failed
+ * KUNIT_EXPECT_*() may sleep: it allocates with GFP_KERNEL.
+ */
+
+/* Load @slot and resolve it, as a reader does. */
+static void *read_slot(void __rcu **slot)
+{
+	void *v;
+
+	rcu_read_lock();
+	v = rcu_txn_resolve(rcu_dereference(*slot), TAG);
+	rcu_read_unlock();
+	return v;		/* a test value: never dereferenced */
+}
+
+/* Load @slot with a load-acquire and resolve it, as a reader does. */
+static void *read_slot_acquire(void __rcu **slot)
+{
+	void *v;
+
+	rcu_read_lock();
+	v = rcu_txn_dereference_acquire(*slot, TAG);
+	rcu_read_unlock();
+	return v;		/* a test value: never dereferenced */
+}
+
+/* One record: the commit stores the new target directly, with no proxy. */
+static void rcu_txn_test_single_record(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_reserve(&txn, 4));
+	rcu_txn_record(&txn, &slot, T(0), T(1), TAG);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(slot), T(1));
+	KUNIT_EXPECT_FALSE(test,
+			   rcu_txn_is_proxy(rcu_access_pointer(slot), TAG));
+}
+
+/* Two records or more: the commit uses proxies.  Check the settled values. */
+static void rcu_txn_test_multi_record(struct kunit *test)
+{
+	void __rcu *s1 = RCU_INITIALIZER(T(0));
+	void __rcu *s2 = RCU_INITIALIZER(T(1));
+	void __rcu *s3 = RCU_INITIALIZER(T(2));
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_reserve(&txn, 4);
+	rcu_txn_record(&txn, &s1, T(0), T(10), TAG);
+	rcu_txn_record(&txn, &s2, T(1), T(11), TAG);
+	rcu_txn_record(&txn, &s3, T(2), T(12), TAG);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s1), T(10));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s2), T(11));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s3), T(12));
+}
+
+/*
+ * Run the three steps of a commit by hand.  Check what a reader resolves
+ * after each one.
+ */
+static void rcu_txn_test_commit_steps(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn_group group;
+	struct rcu_txn_record rec;
+
+	__rcu_txn_group_init(&group);
+	__rcu_txn_record_set(&rec, &slot, T(0), T(1), TAG);
+	__rcu_txn_record_install(&group, &rec);
+	KUNIT_EXPECT_TRUE(test,
+			  rcu_txn_is_proxy(rcu_access_pointer(slot), TAG));
+	KUNIT_EXPECT_PTR_EQ(test, read_slot(&slot), T(0));
+	KUNIT_EXPECT_PTR_EQ(test, read_slot_acquire(&slot), T(0));
+	__rcu_txn_group_commit(&group);
+	KUNIT_EXPECT_TRUE(test,
+			  rcu_txn_is_proxy(rcu_access_pointer(slot), TAG));
+	KUNIT_EXPECT_PTR_EQ(test, read_slot(&slot), T(1));
+	KUNIT_EXPECT_PTR_EQ(test, read_slot_acquire(&slot), T(1));
+	__rcu_txn_record_settle(&rec);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(slot), T(1));
+	KUNIT_EXPECT_PTR_EQ(test, read_slot_acquire(&slot), T(1));
+}
+
+struct item {
+	struct item __rcu *next;
+	int key;
+};
+
+/*
+ * Use a typed __rcu pointer as a slot.  rcu_txn_slot() hands its address to
+ * the engine.  rcu_txn_dereference_check() reads it back with its type,
+ * through a proxy or not.
+ */
+static void rcu_txn_test_typed_slot(struct kunit *test)
+{
+	struct item a = { .key = 1 }, b = { .key = 2 }, c = { .key = 3 };
+	struct item __rcu *head = RCU_INITIALIZER(&a);
+	struct rcu_txn_group group;
+	struct rcu_txn_record rec;
+	struct rcu_txn txn;
+	struct item *it;
+
+	/* Through an installed proxy, before and after the flip. */
+	__rcu_txn_group_init(&group);
+	__rcu_txn_record_set(&rec, rcu_txn_slot(&head), &a, &b, TAG);
+	__rcu_txn_record_install(&group, &rec);
+	it = rcu_txn_dereference_check(head, TAG, true);
+	KUNIT_EXPECT_PTR_EQ(test, it, &a);
+	__rcu_txn_group_commit(&group);
+	it = rcu_txn_dereference_check(head, TAG, true);
+	KUNIT_EXPECT_PTR_EQ(test, it, &b);
+	__rcu_txn_record_settle(&rec);
+
+	/* Two typed slots in one transaction: head -> c -> b. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record(&txn, rcu_txn_slot(&head), &b, &c, TAG);
+	rcu_txn_record(&txn, rcu_txn_slot(&c.next), NULL, &b, TAG);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	it = rcu_txn_dereference_check(head, TAG, true);
+	KUNIT_EXPECT_EQ(test, it->key, 3);
+	it = rcu_txn_dereference_check(it->next, TAG, true);
+	KUNIT_EXPECT_EQ(test, it->key, 2);
+	KUNIT_EXPECT_NULL(test, rcu_txn_dereference_check(it->next, TAG, true));
+}
+
+/* Record @nr edges on distinct slots.  Return false if a record() failed. */
+static bool record_all(struct rcu_txn *txn, void __rcu **slots, unsigned int nr)
+{
+	bool all_recorded = true;
+	unsigned int i;
+
+	for (i = 0; i < nr; i++) {
+		RCU_INIT_POINTER(slots[i], T(i));
+		if (!rcu_txn_record(txn, &slots[i], T(i), T(100 + i), TAG))
+			all_recorded = false;
+	}
+	return all_recorded;
+}
+
+static bool all_settled(void __rcu **slots, unsigned int nr)
+{
+	unsigned int i;
+
+	for (i = 0; i < nr; i++)
+		if (rcu_access_pointer(slots[i]) != T(100 + i))
+			return false;
+	return true;
+}
+
+/*
+ * Record more edges than the first capacity without a reserve(): the
+ * descriptor grows, and the commit settles the whole set.
+ */
+static void rcu_txn_test_grow(struct kunit *test)
+{
+	enum { NR = 3 * RCU_TXN_CAP + 1 };
+	void __rcu *slots[NR];
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_EXPECT_TRUE(test, record_all(&txn, slots, 1));
+	KUNIT_EXPECT_GE(test, txn.cap, RCU_TXN_CAP);
+	rcu_txn_cancel(&txn);
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_EXPECT_TRUE(test, record_all(&txn, slots, NR));
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_TRUE(test, all_settled(slots, NR));
+}
+
+/*
+ * reserve() gives the handle room for its bound, and recording up to the bound
+ * does not move the records.  Recording past it grows the descriptor.
+ */
+static void rcu_txn_test_reserve(struct kunit *test)
+{
+	enum { NR = 2 * RCU_TXN_CAP + 1 };
+	struct rcu_txn_record *records;
+	void __rcu *slots[NR];
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_reserve(&txn, 2));
+	KUNIT_EXPECT_GE(test, txn.cap, 2);
+	records = txn.records;
+	KUNIT_EXPECT_TRUE(test, record_all(&txn, slots, 2));
+	KUNIT_EXPECT_PTR_EQ(test, txn.records, records);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_TRUE(test, all_settled(slots, 2));
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_reserve(&txn, 2);
+	KUNIT_EXPECT_TRUE(test, record_all(&txn, slots, NR));
+	KUNIT_EXPECT_GE(test, txn.cap, NR);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_TRUE(test, all_settled(slots, NR));
+}
+
+/* Return true if no record of the handle's descriptor has a tag bit set. */
+static bool records_aligned(const struct rcu_txn *txn)
+{
+	unsigned int i;
+
+	for (i = 0; i < txn->cap; i++)
+		if ((unsigned long)&txn->records[i] & RCU_TXN_TAG_MASK)
+			return false;
+	return true;
+}
+
+#define ALIGN_TXNS	16
+
+/*
+ * Give each of ALIGN_TXNS handles a descriptor, then check its alignment.
+ * The handles stay alive together, so that one descriptor aligned by
+ * chance does not hide a misaligned one.  If @reserve is not 0, reserve
+ * that many records first.  Then record until the handle has allocated
+ * @allocs descriptors.  Cancel the handles at the end.
+ */
+static void desc_align_check(struct kunit *test, unsigned int reserve,
+			     unsigned int allocs)
+{
+	struct rcu_txn txns[ALIGN_TXNS];
+	void __rcu *slots[32];
+	unsigned int i, n, done;
+
+	for (i = 0; i < ALIGN_TXNS; i++) {
+		struct rcu_txn *txn = &txns[i];
+
+		rcu_txn_init(txn, GFP_KERNEL);
+		if (reserve)
+			KUNIT_EXPECT_TRUE(test, rcu_txn_reserve(txn, reserve));
+		for (n = 0, done = 0; done < allocs; n++) {
+			struct rcu_txn_desc *desc = txn->desc;
+
+			KUNIT_ASSERT_LT(test, n, (unsigned int)ARRAY_SIZE(slots));
+			RCU_INIT_POINTER(slots[n], T(n));
+			KUNIT_ASSERT_TRUE(test,
+					  rcu_txn_record(txn, &slots[n], T(n),
+							 T(100 + n), TAG));
+			if (txn->desc != desc)
+				done++;
+		}
+	}
+	for (i = 0; i < ALIGN_TXNS; i++) {
+		KUNIT_EXPECT_TRUE(test, IS_ALIGNED((unsigned long)txns[i].desc,
+						   SMP_CACHE_BYTES));
+		KUNIT_EXPECT_TRUE(test, records_aligned(&txns[i]));
+		rcu_txn_cancel(&txns[i]);
+	}
+}
+
+/*
+ * A descriptor starts on a cache line, and the address of each of its records
+ * has the tag bits clear.  Check descriptors of several sizes.
+ */
+static void rcu_txn_test_desc_align(struct kunit *test)
+{
+	desc_align_check(test, 1, 0);
+	desc_align_check(test, 2, 0);
+	desc_align_check(test, 3, 0);
+	/* The first capacity of a handle that did not reserve. */
+	desc_align_check(test, 0, 1);
+	/* A handle that grew twice. */
+	desc_align_check(test, 0, 3);
+}
+
+/*
+ * A single-record transaction installs no proxy, so a zero tag is legal there.
+ * Readers must not resolve such a slot: see rcu_txn_record().
+ */
+static void rcu_txn_test_zero_tag(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	kunit_warning_suppress(test) {
+		rcu_txn_record(&txn, &slot, T(0), T(1), 0);
+		KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(slot), T(1));
+}
+
+/*
+ * A cancelled transaction publishes nothing and consumes the handle, which
+ * commits as usual once initialized again.
+ */
+static void rcu_txn_test_cancel(struct kunit *test)
+{
+	void __rcu *s1 = RCU_INITIALIZER(T(0));
+	void __rcu *s2 = RCU_INITIALIZER(T(1));
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record(&txn, &s1, T(0), T(10), TAG);
+	rcu_txn_record(&txn, &s2, T(1), T(11), TAG);
+	rcu_txn_cancel(&txn);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s1), T(0));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s2), T(1));
+	KUNIT_EXPECT_NULL(test, txn.desc);
+	KUNIT_EXPECT_NULL(test, txn.records);
+	KUNIT_EXPECT_EQ(test, txn.state, RCU_TXN_DONE);
+
+	/* A handle that recorded nothing. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_cancel(&txn);
+	KUNIT_EXPECT_EQ(test, txn.state, RCU_TXN_DONE);
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record(&txn, &s1, T(0), T(10), TAG);
+	rcu_txn_record(&txn, &s2, T(1), T(11), TAG);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s1), T(10));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s2), T(11));
+}
+
+/*
+ * OOM is sticky.  A small GFP_KERNEL allocation does not fail in practice, so
+ * set the OOM state by hand.  A later reserve(), record() or record_chain()
+ * then fails, without a warning.  commit() and cancel() both consume the
+ * handle and publish nothing.  rcu_txn_test_alloc_fail() covers a real
+ * allocation failure.
+ */
+static void rcu_txn_test_oom(struct kunit *test)
+{
+	void __rcu *s1 = RCU_INITIALIZER(T(0));
+	void __rcu *s2 = RCU_INITIALIZER(T(1));
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record(&txn, &s1, T(0), T(10), TAG);
+	txn.state = RCU_TXN_OOM;
+	kunit_warning_suppress(test) {
+		KUNIT_EXPECT_FALSE(test, rcu_txn_reserve(&txn, 8));
+		KUNIT_EXPECT_FALSE(test,
+				   rcu_txn_record(&txn, &s2, T(1), T(11), TAG));
+		KUNIT_EXPECT_FALSE(test,
+				   rcu_txn_record_chain(&txn, &s2, T(1), T(11),
+							TAG));
+		KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), -ENOMEM);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_NULL(test, txn.desc);
+	KUNIT_EXPECT_EQ(test, txn.state, RCU_TXN_DONE);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s1), T(0));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s2), T(1));
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record(&txn, &s1, T(0), T(10), TAG);
+	rcu_txn_record(&txn, &s2, T(1), T(11), TAG);
+	txn.state = RCU_TXN_OOM;
+	rcu_txn_cancel(&txn);
+	KUNIT_EXPECT_NULL(test, txn.desc);
+	KUNIT_EXPECT_EQ(test, txn.state, RCU_TXN_DONE);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s1), T(0));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s2), T(1));
+
+	/* On a handle in the OOM state, declare_disjoint() does not warn. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	txn.state = RCU_TXN_OOM;
+	kunit_warning_suppress(test) {
+		rcu_txn_declare_disjoint(&txn);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_FALSE(test, txn.disjoint);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), -ENOMEM);
+}
+
+/*
+ * A reserve too large for the allocator fails for real.  The failure is
+ * sticky, and the commit publishes nothing.
+ */
+static void rcu_txn_test_alloc_fail(struct kunit *test)
+{
+	void __rcu *s1 = RCU_INITIALIZER(T(0));
+	void __rcu *s2 = RCU_INITIALIZER(T(1));
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL | __GFP_NOWARN);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_record(&txn, &s1, T(0), T(10), TAG));
+	kunit_warning_suppress(test) {
+		KUNIT_EXPECT_FALSE(test, rcu_txn_reserve(&txn, 1U << 30));
+		KUNIT_EXPECT_EQ(test, txn.state, RCU_TXN_OOM);
+		KUNIT_EXPECT_FALSE(test,
+				   rcu_txn_record(&txn, &s2, T(1), T(11), TAG));
+		KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), -ENOMEM);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_NULL(test, txn.desc);
+	KUNIT_EXPECT_EQ(test, txn.state, RCU_TXN_DONE);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s1), T(0));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s2), T(1));
+}
+
+/*
+ * load() returns the transaction's pending value of a recorded slot.  A second
+ * record_chain() of that slot updates its record, and adds none.
+ */
+static void rcu_txn_test_ryw_chain(struct kunit *test)
+{
+	enum { NR = 6 };
+	void __rcu *other = RCU_INITIALIZER(T(50));
+	void __rcu *slots[NR];
+	struct rcu_txn txn;
+	unsigned int i;
+
+	for (i = 0; i < NR; i++)
+		RCU_INIT_POINTER(slots[i], T(i));
+	rcu_txn_init(&txn, GFP_KERNEL);
+	for (i = 0; i < NR; i++) {
+		void *v = rcu_txn_load(&txn, &slots[i], TAG);
+
+		KUNIT_EXPECT_PTR_EQ(test, v, T(i));
+		rcu_txn_record_chain(&txn, &slots[i], v, T(20 + i), TAG);
+	}
+	/* Every slot is recorded: loads return the pending values. */
+	for (i = 0; i < NR; i++) {
+		void *v = rcu_txn_load(&txn, &slots[i], TAG);
+
+		KUNIT_EXPECT_PTR_EQ(test, v, T(20 + i));
+		rcu_txn_record_chain(&txn, &slots[i], v, T(100 + i), TAG);
+	}
+	KUNIT_EXPECT_EQ(test, txn.nr, NR);		/* no record added */
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_load(&txn, &other, TAG), T(50));
+	for (i = 0; i < NR; i++)		/* nothing is published yet */
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(slots[i]), T(i));
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_TRUE(test, all_settled(slots, NR));
+}
+
+/*
+ * A handle declared disjoint still records with record_chain(), and commits.
+ * Each slot is loaded and recorded once, as a disjoint handle requires.  So the
+ * test cannot tell whether the lookup was skipped.
+ */
+static void rcu_txn_test_disjoint(struct kunit *test)
+{
+	void __rcu *a = RCU_INITIALIZER(T(0));
+	void __rcu *b = RCU_INITIALIZER(T(1));
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_declare_disjoint(&txn);
+	rcu_txn_record_chain(&txn, &a, rcu_txn_load(&txn, &a, TAG), T(10), TAG);
+	rcu_txn_record_chain(&txn, &b, rcu_txn_load(&txn, &b, TAG), T(11), TAG);
+	KUNIT_EXPECT_EQ(test, txn.nr, 2);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(a), T(10));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(b), T(11));
+}
+
+/*
+ * A handle that commit() consumed must be initialized again.  Each entry
+ * point called on it warns once.  load() still returns the slot's current
+ * value.  The others change nothing: reserve() and the record functions
+ * return false, and commit() returns -EINVAL.
+ */
+static void rcu_txn_test_consumed_handle(struct kunit *test)
+{
+	void __rcu *slot = RCU_INITIALIZER(T(0));
+	struct rcu_txn txn;
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_record(&txn, &slot, T(0), T(1), TAG);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+
+	kunit_warning_suppress(test) {
+		KUNIT_EXPECT_FALSE(test, rcu_txn_reserve(&txn, 4));
+		EXPECT_ONE_WARNING(test);
+	}
+	kunit_warning_suppress(test) {
+		bool recorded = rcu_txn_record(&txn, &slot, T(1), T(2), TAG);
+
+		KUNIT_EXPECT_FALSE(test, recorded);
+		EXPECT_ONE_WARNING(test);
+	}
+	kunit_warning_suppress(test) {
+		KUNIT_EXPECT_FALSE(test,
+				   rcu_txn_record_chain(&txn, &slot, T(1), T(2),
+							TAG));
+		EXPECT_ONE_WARNING(test);
+	}
+	kunit_warning_suppress(test) {
+		KUNIT_EXPECT_PTR_EQ(test, rcu_txn_load(&txn, &slot, TAG), T(1));
+		EXPECT_ONE_WARNING(test);
+	}
+	kunit_warning_suppress(test) {
+		rcu_txn_declare_disjoint(&txn);
+		KUNIT_EXPECT_FALSE(test, txn.disjoint);
+		EXPECT_ONE_WARNING(test);
+	}
+	kunit_warning_suppress(test) {
+		rcu_txn_cancel(&txn);
+		EXPECT_ONE_WARNING(test);
+	}
+	kunit_warning_suppress(test) {
+		KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), -EINVAL);
+		EXPECT_ONE_WARNING(test);
+	}
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(slot), T(1));
+}
+
+static struct kunit_case rcu_txn_test_cases[] = {
+	KUNIT_CASE(rcu_txn_test_single_record),
+	KUNIT_CASE(rcu_txn_test_multi_record),
+	KUNIT_CASE(rcu_txn_test_commit_steps),
+	KUNIT_CASE(rcu_txn_test_typed_slot),
+	KUNIT_CASE(rcu_txn_test_grow),
+	KUNIT_CASE(rcu_txn_test_reserve),
+	KUNIT_CASE(rcu_txn_test_desc_align),
+	KUNIT_CASE(rcu_txn_test_zero_tag),
+	KUNIT_CASE(rcu_txn_test_cancel),
+	KUNIT_CASE(rcu_txn_test_oom),
+	KUNIT_CASE(rcu_txn_test_alloc_fail),
+	KUNIT_CASE(rcu_txn_test_ryw_chain),
+	KUNIT_CASE(rcu_txn_test_disjoint),
+	KUNIT_CASE(rcu_txn_test_consumed_handle),
+	{}
+};
+
+static struct kunit_suite rcu_txn_test_suite = {
+	.name = "rcu_txn",
+	.test_cases = rcu_txn_test_cases,
+};
+
+kunit_test_suite(rcu_txn_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests of the single-writer RCU pseudo-transactions");
+MODULE_LICENSE("GPL");
-- 
2.47.3

