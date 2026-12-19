Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695560;
	b=tynjNPiunylMjLvv8EEsGwZtwcPoh2WOuoGsowVHPKwtRre0z7AcExMsefapyx89nOBl
	 4TORThP+/hoIhA5a2WIl/eWPAYCKCbEFA9DVGKaRX1AcPpf8ZK5JCy/ni2QUPujwz8+8c
	 nVa3U9jbsN5t3pT/K/+8D39mTrpcXtaBvjJNJGmMs2hRxIZ3MGqgJ8eS0eFpCvuplz0Vc
	 FM9qlSTxpUXH5gnMfo66AccXLZvA1qvgEAntTXc26rX+PGS+Ri5mTpHCr3GZ/1aX74dt+
	 9DYdjlL2wD3t+rhYomzuux2pgk60QqMpnRkbymWqkKmYubmelZo8XzR5jhUTzdwKtSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695560;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v2FLGbWSB6H7jmJExZEcxIgJwYoQ8JQHK7cB2YbKV4k=;
	b=BeS7jchAexS3/guL9FdGWeD6tLzHZgwqF10u05l2BoAS8/89C3MzKjVANgIRLVi7G+G1
	 Rh7Qezf2I1dfRNFWEzP0yZzhpe27pr8Zxx/wnRatOU/g4In/vLTVIr2Cu2SS0zIFma9ZQ
	 79DNDMCXL/PZJTublUaJJJnd3gOGgfpHQiawFOdadJqMspepZac7iy8zMKCJW0GK/PlaN
	 5fDER8H9NWTu/SpjFym0Q2rw8WNMZcDSxlCxtsTWRY+ItZvE1rzd04cGSRnQurYaLfuuW
	 a0Uasvw30FEeAjmfBb/jbLUTCxX9czsQQNN8iSKFVU8aVNJnWW7/76iR4JnlAprE7ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WgtdyGLO;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A03E606A681;
	Sat, 19 Dec 2026 15:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A03E606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=WgtdyGLO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695552;
	bh=v2FLGbWSB6H7jmJExZEcxIgJwYoQ8JQHK7cB2YbKV4k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=WgtdyGLOUon6y1zQDWWlNKV5M5agJJmStWfkoOzHEMpXf/PoV6yRnO8pw6mhKw9o7
	 AX9Zv+Sm8VGDnnqGffh1gT0fkwx7LEG8ci/JgRd30vR+JmQRU5QmvQRj67ntlEvSYF
	 zsRH8vMYEgJqnexfv5948dQQ3lLb+B4cGDyT3era/KP52c5z+sWMsnfz1xvM76Lrk6
	 t/D9dlI26MwPYuRdPJaPAA58Om4cxQ7T0jwTBLAwSWG2/cnzHLluErO0dvmndkKXBr
	 bNe80M+HBCUGFfFFXNx2Tt4Y5Z6TGEmvUlhEI8/vtlE9pCWoYP0Fa5zj4k9TOKDwdT
	 Oq8/NLCwo9EJw==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DJ3V9WzhNs;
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
Subject: [RFC PATCH v2 04/15] rcu_txn: Test a commit from atomic context
Date: Sat, 19 Dec 2026 10:52:17 -0500
Message-ID: <20261219155230.1085431-5-mathieu.desnoyers@efficios.com>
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

<linux/rcu_txn.h> says that rcu_txn_commit() and rcu_txn_cancel() may
be called under a raw spinlock or a bit spinlock.  A hash table with
hlist_bl buckets needs the second: it locks a bucket with a bit
spinlock.  Add a test that commits and cancels under each lock.

Code under a raw spinlock must not take a spinlock_t.  On PREEMPT_RT,
the same holds under a bit spinlock.  This rules out the allocator,
and even kfree(): once the per-CPU sheaves are full, kfree() takes
SLUB's barn->lock.  So the engine frees every descriptor with
kfree_rcu(), even one that installed no proxy and owes no grace
period.  kfree_rcu() is allowed under both locks.

The test reserves the records of each transaction before it takes the
lock.  Its steps are, by lock:

- under a bit spinlock: a commit of two records, a commit of one
  record and a cancel.  The last two install no proxy.
- under a raw spinlock with interrupts off: a commit of two records,
  then 4096 commits of one record and 4096 cancels.  A free that
  follows its own reserve only puts back what the reserve took, so the
  per-CPU sheaves never fill.  So these descriptors are all reserved
  first, then freed in a row.

After each step, the test checks that debug_locks and TAINT_WARN did
not change.  A lockdep report clears debug_locks, and a might_sleep()
report sets TAINT_WARN.  Under a raw spinlock, PROVE_RAW_LOCK_NESTING
reports a spinlock_t.  Lockdep does not see a bit spinlock, so there
only DEBUG_ATOMIC_SLEEP reports.  The test is skipped without these two
options, or when lockdep is already off or TAINT_WARN already set.

The KUnit suite has 33 cases at this commit.  It passes on x86_64 under
QEMU/KVM with 4 CPUs.  The kernel has PROVE_LOCKING,
PROVE_RAW_LOCK_NESTING, DEBUG_ATOMIC_SLEEP and DEBUG_RCU_TXN.  It passes
with and without PREEMPT_RT.

Without PREEMPT_RT, the test fails as expected if the engine frees the
descriptors that installed no proxy with kfree() instead of
kfree_rcu().

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 lib/tests/rcu_txn_kunit.c | 144 ++++++++++++++++++++++++++++++++++++++
 1 file changed, 144 insertions(+)

diff --git a/lib/tests/rcu_txn_kunit.c b/lib/tests/rcu_txn_kunit.c
index 652f7ea07a35..7f55359c60ac 100644
--- a/lib/tests/rcu_txn_kunit.c
+++ b/lib/tests/rcu_txn_kunit.c
@@ -9,6 +9,9 @@
 #include <linux/align.h>
 #include <linux/bug.h>
 #include <linux/cache.h>
+#include <linux/debug_locks.h>
+#include <linux/list_bl.h>
+#include <linux/panic.h>
 #include <linux/rcu_txn.h>
 #include <linux/rcupdate.h>
 #include <linux/sched/task.h>
@@ -1004,6 +1007,146 @@ static void rcu_txn_test_debug_load_proxy(struct kunit *test)
 	rcu_txn_cancel(&txn);
 }
 
+/*
+ * Expect no new lockdep or might_sleep() report since @tainted and @locks
+ * were sampled.
+ */
+static void expect_no_report(struct kunit *test, bool tainted, int locks)
+{
+	KUNIT_EXPECT_EQ(test, test_taint(TAINT_WARN), tainted);
+	KUNIT_EXPECT_EQ(test, debug_locks, locks);
+}
+
+/*
+ * Check that a commit and a cancel can run under a bit spinlock and under a
+ * raw spinlock.  Lockdep and the might_sleep() checks must report nothing.  A
+ * hash table with hlist_bl buckets takes a bit spinlock to exclude its
+ * writers.
+ *
+ * A one-record commit and a cancel each get their own step.  They install no
+ * proxy, so their descriptors owe no grace period.  They must still go to
+ * kfree_rcu(), not to kfree().
+ *
+ * The bulk steps make a kfree() under the raw spinlock take SLUB's
+ * barn->lock, a spinlock_t.  They reserve ATOMIC_BULK descriptors first.
+ * Then they commit, or cancel, all of them under the raw spinlock.  A kfree()
+ * takes barn->lock only once the per-CPU sheaves are full.  If each free
+ * followed its own reserve, it would only put back the object that the
+ * reserve took, and the sheaves would never fill.
+ *
+ * The checks look for a change in debug_locks and in TAINT_WARN since the test
+ * started.  If lockdep has already turned itself off, or TAINT_WARN is already
+ * set, no change can show.  The test is skipped then.
+ */
+#define ATOMIC_BULK	4096	/* descriptors: more than the sheaves hold */
+
+static void rcu_txn_test_commit_atomic(struct kunit *test)
+{
+	static DEFINE_RAW_SPINLOCK(raw_lock);
+	void __rcu *s1 = RCU_INITIALIZER(T(0));
+	void __rcu *s2 = RCU_INITIALIZER(T(1));
+	bool tainted = test_taint(TAINT_WARN);
+	struct hlist_bl_head bucket;
+	int locks = debug_locks;
+	struct rcu_txn txn, *txns;
+	unsigned long flags;
+	int err, i;
+
+	if (!IS_ENABLED(CONFIG_PROVE_RAW_LOCK_NESTING))
+		kunit_skip(test, "needs CONFIG_PROVE_RAW_LOCK_NESTING");
+	/* Lockdep does not see a bit spinlock.  might_sleep() reports there. */
+	if (!IS_ENABLED(CONFIG_DEBUG_ATOMIC_SLEEP))
+		kunit_skip(test, "needs CONFIG_DEBUG_ATOMIC_SLEEP");
+	if (!locks)
+		kunit_skip(test, "lockdep is already off");
+	if (tainted)
+		kunit_skip(test, "TAINT_WARN is already set");
+
+	INIT_HLIST_BL_HEAD(&bucket);
+
+	/* Two records, under a bit spinlock. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txn, 2));
+	hlist_bl_lock(&bucket);
+	rcu_txn_record(&txn, &s1, T(0), T(10), TAG);
+	rcu_txn_record(&txn, &s2, T(1), T(11), TAG);
+	err = rcu_txn_commit(&txn);
+	hlist_bl_unlock(&bucket);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	expect_no_report(test, tainted, locks);
+
+	/* Two records, under a raw spinlock with interrupts off. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txn, 2));
+	raw_spin_lock_irqsave(&raw_lock, flags);
+	rcu_txn_record(&txn, &s1, T(10), T(20), TAG);
+	rcu_txn_record(&txn, &s2, T(11), T(21), TAG);
+	err = rcu_txn_commit(&txn);
+	raw_spin_unlock_irqrestore(&raw_lock, flags);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	expect_no_report(test, tainted, locks);
+
+	/* One record, under the bit spinlock: no proxy. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txn, 2));
+	hlist_bl_lock(&bucket);
+	rcu_txn_record(&txn, &s1, T(20), T(40), TAG);
+	err = rcu_txn_commit(&txn);
+	hlist_bl_unlock(&bucket);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	expect_no_report(test, tainted, locks);
+
+	/* A cancel of one record, under the bit spinlock. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txn, 2));
+	hlist_bl_lock(&bucket);
+	rcu_txn_record(&txn, &s1, T(40), T(50), TAG);
+	rcu_txn_cancel(&txn);
+	hlist_bl_unlock(&bucket);
+	expect_no_report(test, tainted, locks);
+
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s1), T(40));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s2), T(21));
+
+	/*
+	 * Commit ATOMIC_BULK one-record transactions under the raw spinlock.
+	 * Reserve their descriptors first.  A failed expectation allocates, so
+	 * count the failures under the lock and check them after.
+	 */
+	txns = kunit_kcalloc(test, ATOMIC_BULK, sizeof(*txns), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, txns);
+	for (i = 0; i < ATOMIC_BULK; i++) {
+		rcu_txn_init(&txns[i], GFP_KERNEL);
+		KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txns[i], 1));
+	}
+	err = 0;
+	raw_spin_lock_irqsave(&raw_lock, flags);
+	for (i = 0; i < ATOMIC_BULK; i++) {
+		rcu_txn_record(&txns[i], &s1, T(40 + i), T(41 + i), TAG);
+		if (rcu_txn_commit(&txns[i]))
+			err++;
+	}
+	raw_spin_unlock_irqrestore(&raw_lock, flags);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	expect_no_report(test, tainted, locks);
+
+	/* As many cancels. */
+	for (i = 0; i < ATOMIC_BULK; i++) {
+		rcu_txn_init(&txns[i], GFP_KERNEL);
+		KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txns[i], 1));
+	}
+	raw_spin_lock_irqsave(&raw_lock, flags);
+	for (i = 0; i < ATOMIC_BULK; i++) {
+		rcu_txn_record(&txns[i], &s2, T(21), T(22), TAG);
+		rcu_txn_cancel(&txns[i]);
+	}
+	raw_spin_unlock_irqrestore(&raw_lock, flags);
+	expect_no_report(test, tainted, locks);
+
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s1), T(40 + ATOMIC_BULK));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(s2), T(21));
+}
+
 static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_single_record),
 	KUNIT_CASE(rcu_txn_test_multi_record),
@@ -1037,6 +1180,7 @@ static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_debug_disjoint),
 	KUNIT_CASE(rcu_txn_test_debug_stale_chain),
 	KUNIT_CASE(rcu_txn_test_debug_load_proxy),
+	KUNIT_CASE(rcu_txn_test_commit_atomic),
 	{}
 };
 
-- 
2.47.3

