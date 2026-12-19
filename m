Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695564;
	b=4g82uD+v5Hu0J/qKtVV3JFyrr5IxWJaFWhu66ovpxxRZfmvkZ2MXmO4jFD6DPjajgQH1
	 QpjzlLAQYBJZuZqj2IkwZiKFG3Q7tAQ7vOvN8Z0I7cgdq3hPkOlTslIyasnKBLFH1rRB/
	 z8zkSIzECIdnyacBRkK37VhsVgvHCOZgcR5hHQWujTjrdwQgK/yTkmTpy34CGUWuArv5B
	 uuq5PMgJmZA3lMW+Pu3UGk9IYs+uy+6Ie3hmz5fHtBNkMJXsYnAlVmv6qyEEvNZ7HntP2
	 d5dWI5Fjd7OVoeq8yGpbUIONv1ttoB1aNukPuhGaS58oxQtzFZEdNnysXlZZame0w2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695564;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YVui4Ls5tkLepVYffHe6eQs0SyxeR7L6t1iF6U5OA1E=;
	b=Q1XHXy9v5Qhy9z7Wvg7+oPdgXWcMlN1GIxIBt6zI2x6OAqjaQBA3FGRhzzshd0zhNqnY
	 BsSUdDGBzjo+bSeI/BeEGZ2jFYwl3qD609biACNgqKy+c2bVYZv+mP7ppfpqhvTMm1D2S
	 /QgRrGQVG8uJiuvv/uHqTPPiIQes+Qy16yYiWVKfyfiIvNsGNCBdYooiwz0VvVoHFT8Io
	 ouaMqiM5CTuJMi8ixQl2KxZ+xd1wv8azSVXr4T2fhnEtwDeMTkUV2eMSkk3crSrnED5uF
	 Aad3PAGEkQPjth3TBh3iPiaZ3SEnJXZC0syBORS5aRKVbhKmgjPqJhdmprP3ZWAQAPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hz+sKwvV;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6116A606A6A4;
	Sat, 19 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6116A606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=hz+sKwvV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695554;
	bh=YVui4Ls5tkLepVYffHe6eQs0SyxeR7L6t1iF6U5OA1E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hz+sKwvV3xH1oJOOlVKWwmtblVZWS2wealb6B8kWRQv73d588zdIHzPbkDm9jWaB4
	 2QfqiBjYvxFf296NGgxBDNjHKn5cizz7GcG9CQjwKnNUMByUX6R/PqfkK20hv8A+ee
	 1ITPomH9+Sxxhu7exGfWC8KLSokITvdi9hMES5yJR9tQR/BifsyHei4n4P+TyceyiE
	 9OYSLa6X47WrH3EnrtnPoVr3jDDOkVyePunChYVP3bXJYXgUgUlMAWSZM4BiiANKjX
	 esminnas1SVFiy9SeGjuiGwtJ5d38LvXnYE/MoQjN4iiv6CQ0P7dttipsxlLsBvJ8D
	 iJxeWh9UOzRUQ==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DL420Bzjd6;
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
Subject: [RFC PATCH v2 08/15] rcu_txn: Add an hlist edited through transactions
Date: Sat, 19 Dec 2026 10:52:21 -0500
Message-ID: <20261219155230.1085431-9-mathieu.desnoyers@efficios.com>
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

A hash table keeps each bucket as an hlist, with a head of one pointer.
An hlist edit publishes one pointer at a time.  So an object that is
kept in a hash table and in a second structure cannot enter both, or
leave both, at once for readers.

Add rcu_txn_hlist, an RCU hlist with a single writer.  Its edits are
recorded into an RCU pseudo-transaction.  So they compose with the
records of another data structure, and with the edits of other buckets.
The commit switches all of them with one store.  During a commit, a link
may hold a tagged proxy.  So readers walk the chain with the iterators
of this hlist, not with those of hlist.

The proxy tag is bit 0 of a link.  hlist_bl keeps its bucket lock in
that bit.  So a bucket with a bit lock cannot use this hlist as it is:
it needs a variant that tags another bit.

The hlist has no form that moves a node, as no user needs one yet.  An
add builds the ->next of its new node with a plain store.  This is safe
only while no reader can reach that node.  So an add cannot take a node
that is still in a chain.  An entry moves between two buckets through a
copy instead.  One transaction deletes its node from the old bucket and
adds the copy to the new one.  A lookup that must not miss the entry
probes two heads.  It searches the old bucket first, then the new one,
with smp_rmb() between the two searches.  If the entry moves once during
the lookup, the lookup finds it, also on a weakly ordered architecture.
It may find it twice.  This follows from the order in which a reader
sees the slots of one commit: see "Ordering" in <linux/rcu_txn.h>.  A
lookup that searches the new bucket first can miss the entry.  "Read
side" in <linux/rcu_txn_hlist.h> has this rule.

Readers walk forward only.  They load pprev only to test
rcu_txn_hlist_unhashed().  So a single update has one reader-visible
edge.

The _rcu forms make such an update outside of any transaction.  They
publish that edge with rcu_assign_pointer(), as hlist_add_head_rcu()
does.  They allocate nothing and cannot fail.  An _rcu form must not run
on a bucket while a transaction holds records on it.  It does not see
these records, and the commit would then overwrite its change.

The _prepare forms record into a transaction that the caller owns.  They
also transact pprev, as a slot of its own.  This has two effects:

- A later edit of the transaction loads the pending pprev of its
  neighbour: the value that the transaction will leave there.  So edits
  of neighbouring nodes of one bucket compose in one transaction.
- A transaction that fails or is cancelled leaves every pprev as it was.

The cost is more records: two to four per operation.  A commit of one
record installs no proxy, but a commit of two or more does.  So a
_prepare form installs proxies at commit, even alone.

A removed node is unhashed: its pprev is NULL, as hlist_unhashed()
expects.  rcu_txn_hlist_unhashed() tests it, as d_unhashed() does for
dcache.  A node is unlinked when no slot of the chain points to it any
more.  A _prepare form unlinks and unhashes the node in one commit.  An
_rcu form unlinks the node first.  It then stores the NULL pprev, with a
store-release.  So a reader that finds the node unhashed, then orders
its next load, finds it unlinked too.  The node keeps its next, so a
reader standing on it still reaches the chain.

An edit is anchored on the node that gives it its place: @pos of an add,
the removed node of a delete or a replace.  Two caller bugs are checked:

- An edit anchored on a node in no chain, such as a second delete.  The
  _prepare and _rcu forms report it through CHECK_DATA_CORRUPTION(), in
  every build, and skip the edit.  A _prepare form also catches an
  anchor that an earlier edit of its transaction removed.  The one
  exception is rcu_txn_hlist_insert_at_slot_prepare(): it takes a slot,
  not a node, and checks nothing.
- An add or a replace whose new node is already in a chain.  Only the
  _prepare forms check it, with CONFIG_DEBUG_RCU_TXN.

A writer that excludes the others can walk a chain outside of an RCU
read-side critical section.  It passes the iterators a lockdep condition
for that exclusion, as with hlist_for_each_entry_rcu().
rcu_txn_hlist_empty() and rcu_txn_hlist_unhashed() take one too.  Add
__rcu_txn_cond() to <linux/rcu_txn.h> to pick that optional condition.

The 16 new KUnit cases check the forward order and every pprev after
each edit.  They cover:

- each _rcu form;
- _prepare edits of neighbouring nodes;
- a move between two buckets;
- a cancel, and a commit in the out-of-memory state;
- an edit anchored on a node in no chain.

The cases of the last item are skipped with
CONFIG_BUG_ON_DATA_CORRUPTION, as the report is then a BUG.

The KUnit suite has 74 cases at this commit.  It passes on x86_64 under
QEMU/KVM with 4 CPUs.  The kernel has PROVE_LOCKING,
PROVE_RAW_LOCK_NESTING, DEBUG_ATOMIC_SLEEP and DEBUG_RCU_TXN.  It passes
with and without PREEMPT_RT.  With PREEMPT_RT, local_nest is skipped, as
softirq hrtimers run in a thread there.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/rcu_txn.h       |   8 +
 include/linux/rcu_txn_hlist.h | 671 ++++++++++++++++++++++++++++++++++
 lib/Kconfig.debug             |  12 +-
 lib/tests/rcu_txn_kunit.c     | 522 ++++++++++++++++++++++++++
 4 files changed, 1208 insertions(+), 5 deletions(-)
 create mode 100644 include/linux/rcu_txn_hlist.h

diff --git a/include/linux/rcu_txn.h b/include/linux/rcu_txn.h
index e9496ab8decd..ee493259bc97 100644
--- a/include/linux/rcu_txn.h
+++ b/include/linux/rcu_txn.h
@@ -489,6 +489,14 @@ static inline void *rcu_txn_resolve(void __rcu **slot, void *v,
 	(typeof(*(p)) __force __kernel *)__rcu_txn_v;			\
 })
 
+/*
+ * Pick the optional lockdep condition of an iterator or of an accessor, as
+ * list_for_each_entry_rcu() does.  Return the condition if one was given,
+ * else 0.
+ */
+#define __rcu_txn_cond(cond...)			___rcu_txn_cond(0, ## cond, 0)
+#define ___rcu_txn_cond(zero, cond, extra...)	((zero) || (cond))
+
 /**
  * rcu_txn_slot() - convert the address of an RCU-protected pointer to a slot
  * @pp: address of an __rcu pointer, of any type
diff --git a/include/linux/rcu_txn_hlist.h b/include/linux/rcu_txn_hlist.h
new file mode 100644
index 000000000000..64ab467357c4
--- /dev/null
+++ b/include/linux/rcu_txn_hlist.h
@@ -0,0 +1,671 @@
+/* SPDX-License-Identifier: LGPL-2.1-or-later */
+/*
+ * RCU hlist edited through single-writer RCU pseudo-transactions
+ *
+ * Copyright (C) 2026 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
+ */
+#ifndef _LINUX_RCU_TXN_HLIST_H
+#define _LINUX_RCU_TXN_HLIST_H
+
+/*
+ * rcu_txn_hlist: an RCU list with a single-pointer head, shaped like hlist.
+ *
+ * Its edits are recorded into a transaction of <linux/rcu_txn.h>.  The commit
+ * switches all of them with one store, on one bucket or on many.  The edits
+ * also compose with the records of another data structure.  An object that
+ * is kept in a bucket and in a second structure enters both, or leaves both,
+ * in one commit.
+ *
+ * A walk that crosses the commit can still see an old edge, then a new one:
+ * see "Ordering" in <linux/rcu_txn.h>.  The writers must be mutually
+ * excluded, as with hlist_add_head_rcu().
+ *
+ * Forward-only readers, and pprev
+ * -------------------------------
+ * A node's backward link points to the slot that points to the node, not to
+ * a node.  That slot is &prev->next or &head->first.  So no operation needs a
+ * special case for the head.
+ *
+ *   Node: { struct rcu_txn_hlist_node *next;    (node ptr; reader-visible)
+ *           struct rcu_txn_hlist_node **pprev;  (slot ptr; not walked) }
+ *
+ * Readers walk forward only.  They load pprev only to test
+ * rcu_txn_hlist_unhashed().  So each operation has exactly one
+ * reader-visible edge: the next slot it re-points.
+ *
+ * A node in no chain has a NULL pprev, as hlist_unhashed() expects.  This
+ * holds for a fresh node after rcu_txn_hlist_node_init().  It also holds for
+ * a node that a delete or a replace removed, from the commit on.
+ * rcu_txn_hlist_unhashed() tests for it, as d_unhashed() does for dcache.
+ *
+ * A node must be unhashed when it is added.  With CONFIG_DEBUG_RCU_TXN, the
+ * _prepare forms warn otherwise.  The _rcu forms do not check it.
+ *
+ * A removed node keeps its next.  So a reader standing on it still reaches
+ * the live chain.
+ *
+ * Single updates and transactions
+ * -------------------------------
+ * Each operation has two forms.  An _rcu form makes a single update, outside
+ * of any transaction.  It allocates nothing and cannot fail, and it is the
+ * cheapest form.  A _prepare form records into a transaction that the caller
+ * owns.  That transaction may compose several updates.  It may also fail or
+ * be cancelled.
+ *
+ * Do not call an _rcu form on a bucket while a transaction holds records on
+ * that bucket.  The single update does not see these records, and the commit
+ * would then overwrite its change.
+ *
+ * An operation is anchored on the node that gives it its place: @pos of an
+ * add, @elem of a delete, @old of a replace.  A single update anchored on an
+ * unhashed node is a caller bug.  It is reported through
+ * CHECK_DATA_CORRUPTION() and skipped.
+ *
+ * The _rcu forms publish their one edge with rcu_assign_pointer(), as
+ * hlist_add_head_rcu() does.  They build the pprev of a new node before it,
+ * and write the other pprev slots after it.  For the writers, a plain store
+ * is enough, for two reasons:
+ *
+ *   - The writers are mutually excluded.  So no other writer reads pprev in
+ *     between.
+ *
+ *   - Every transaction settles its slots before its commit returns.  So the
+ *     slots that a single update reads hold no proxy.
+ *
+ * A reader may load pprev meanwhile, to test rcu_txn_hlist_unhashed().  For
+ * it, a delete or a replace stores the NULL pprev of the removed node last,
+ * with a store-release.  See rcu_txn_hlist_unhashed() for what a reader can
+ * find.
+ *
+ * The _prepare forms transact pprev too, as a slot of its own.  This has two
+ * effects:
+ *
+ *   - A later _prepare of the same transaction loads the pending value of
+ *     its neighbour's pprev: the value the transaction will leave in the
+ *     slot.  This makes edits of one bucket compose (see
+ *     rcu_txn_hlist_del_prepare()).
+ *
+ *   - A transaction that fails or is cancelled leaves every pprev as it was.
+ *
+ * The cost is more records.  An add makes two or three, as it also hashes
+ * the new node.  A delete makes two or three, as it unhashes the removed
+ * node.  A replace makes three or four, as it does both.  So each of them
+ * installs proxies at commit, even alone.
+ *
+ * Composing edits of one hlist
+ * ----------------------------
+ * Several _prepare calls may share a transaction, even when they edit
+ * neighbouring nodes (see the example at rcu_txn_hlist_del_prepare()).  A
+ * second write to a slot chains onto the first.  The caller must still
+ * follow two rules:
+ *
+ *   - Look up the nodes before editing.  Do not traverse the list in the
+ *     middle of the transaction.  A walk reads the committed links, not the
+ *     pending writes of the transaction.  It can thus return a node that an
+ *     earlier edit removed, or miss one that it added.
+ *
+ *   - Every node an operation is anchored on must be in a chain, and no
+ *     earlier edit of the transaction may have removed it.  A removed anchor
+ *     has a NULL pending pprev.  An edit anchored on it is a caller bug.
+ *     The edit is reported through CHECK_DATA_CORRUPTION() and skipped.  The
+ *     rest of the transaction still commits.
+ *
+ *     Example: 1 -> 2 -> 3, del_prepare(2) then add_behind_prepare(9, 2).
+ *     The add is reported and skipped.  The commit leaves 1 -> 3, and 9
+ *     unhashed.
+ *
+ * Proxy tag
+ * ---------
+ * The slots are head->first, node->next and node->pprev.  They are transacted
+ * under RCU_TXN_HLIST_TAG, bit 0.  No live value of a slot has that bit set.
+ * A slot holds NULL, the address of a node, or (for pprev) the address of a
+ * pointer.  hlist_bl keeps its bucket lock in bit 0 of the head.  So a bucket
+ * with a bit lock needs a variant of this hlist that tags another bit.
+ *
+ * Read side
+ * ---------
+ * Iterate within an RCU read-side critical section, through
+ * rcu_txn_hlist_first_rcu() / _next_rcu() or the macros below.  Do not use
+ * rcu_dereference() on node->next directly.  A slot may hold a tagged proxy
+ * for a short time.
+ *
+ * An entry may move to another bucket while a lookup runs: see "Write side".
+ * A lookup that must not miss it probes two heads.  It searches the old
+ * bucket first, then the new one, with smp_rmb() between the two searches.
+ * If the entry moves once during the lookup, the lookup finds it, also on a
+ * weakly ordered architecture.  It may find it twice.  If the entry moves
+ * back before the second search, the lookup can miss it.  A lookup that
+ * searches the new bucket first can miss the entry.  See "Ordering" in
+ * <linux/rcu_txn.h>.
+ *
+ * Write side
+ * ----------
+ * Writers must be mutually excluded.  A lock per bucket does it, if a writer
+ * holds the lock of every bucket that its transaction edits.  Finer locks do
+ * too, if a writer holds the locks of every slot that its operation reads or
+ * writes.  An operation touches only these slots:
+ *
+ *   - add_head: head->first, and the pprev of @new and of the first node;
+ *   - add_behind: the next and pprev of @pos, and the pprev of @new and of
+ *     the node after @pos;
+ *   - add_before: the pprev of @pos, the slot that it points to, and the
+ *     pprev of @new;
+ *   - del: the next and pprev of the node, the slot that its pprev points to,
+ *     and the pprev of the next node;
+ *   - replace: as del, and the pprev of @new.
+ *
+ * The caller reclaims a removed node after a grace period, as with
+ * hlist_del_rcu().
+ *
+ * To move an entry to another bucket, delete its node and add the node of a
+ * copy, in one transaction.  The add forms cannot move a node: they take a
+ * node that no reader can reach, and build its next with a plain store.
+ *
+ * A writer that excludes the others may walk the chain outside of an RCU
+ * read-side critical section.  It uses the same iterators, and passes them a
+ * lockdep condition for that exclusion, as with hlist_for_each_entry_rcu().
+ * An example is lockdep_is_held() of its lock.  rcu_txn_hlist_first_check(),
+ * _next_check(), rcu_txn_hlist_empty() and rcu_txn_hlist_unhashed() take one
+ * too.
+ */
+
+#include <linux/bug.h>
+#include <linux/build_bug.h>
+#include <linux/container_of.h>
+#include <linux/rcu_txn.h>
+#include <linux/rcupdate.h>
+
+/* Proxy tag of the slots, head->first, node->next and node->pprev. */
+#define RCU_TXN_HLIST_TAG	1UL
+
+/*
+ * Under a zero tag every plain value would pass for a proxy.  A tag beyond
+ * RCU_TXN_TAG_MASK would overlap the address of a record.
+ */
+static_assert(RCU_TXN_HLIST_TAG != 0 &&
+	      (RCU_TXN_HLIST_TAG & ~RCU_TXN_TAG_MASK) == 0);
+
+struct rcu_txn_hlist_node {
+	struct rcu_txn_hlist_node __rcu *next;		/* reader-visible */
+	struct rcu_txn_hlist_node __rcu * __rcu *pprev;	/* not walked */
+};
+
+/* A bucket head is one pointer, like struct hlist_head. */
+struct rcu_txn_hlist_head {
+	struct rcu_txn_hlist_node __rcu *first;
+};
+
+#define RCU_TXN_HLIST_HEAD_INIT	{ .first = NULL }
+
+static inline void rcu_txn_hlist_init(struct rcu_txn_hlist_head *head)
+{
+	RCU_INIT_POINTER(head->first, NULL);
+}
+
+/* Initialize a node in no chain.  It is unhashed until it is added. */
+static inline void rcu_txn_hlist_node_init(struct rcu_txn_hlist_node *node)
+{
+	RCU_INIT_POINTER(node->next, NULL);
+	RCU_INIT_POINTER(node->pprev, NULL);
+}
+
+/*
+ * Return the first node, or the next one.  Call these within an RCU
+ * read-side critical section, or where the lockdep condition @c holds.
+ */
+#define rcu_txn_hlist_first_check(head, c)				\
+	rcu_txn_dereference_check((head)->first, RCU_TXN_HLIST_TAG, c)
+
+#define rcu_txn_hlist_next_check(node, c)				\
+	rcu_txn_dereference_check((node)->next, RCU_TXN_HLIST_TAG, c)
+
+/* Return the first node or the next one, within an RCU read-side section. */
+static inline struct rcu_txn_hlist_node *
+rcu_txn_hlist_first_rcu(struct rcu_txn_hlist_head *head)
+{
+	return rcu_txn_dereference(head->first, RCU_TXN_HLIST_TAG);
+}
+
+static inline struct rcu_txn_hlist_node *
+rcu_txn_hlist_next_rcu(struct rcu_txn_hlist_node *node)
+{
+	return rcu_txn_dereference(node->next, RCU_TXN_HLIST_TAG);
+}
+
+/*
+ * Return true iff the chain is empty.  Call it within an RCU read-side
+ * critical section, or where @cond holds.  @cond is an optional lockdep
+ * condition.
+ *
+ * Unlike hlist_empty(), this may have to resolve a proxy.  That reads the
+ * descriptor of a commit in flight: see "Readers and reclaim" in
+ * <linux/rcu_txn.h>.  A writer that excludes the others finds no proxy.  It
+ * passes a lockdep condition for that exclusion as @cond.
+ */
+#define rcu_txn_hlist_empty(head, cond...)				\
+	(!rcu_txn_hlist_first_check(head, __rcu_txn_cond(cond)))
+
+/*
+ * Return true iff @node is in no chain.  Either it was never added, or a
+ * delete or a replace removed it (from the commit on).
+ *
+ * A reader that finds the node unhashed finds it unlinked too, if it orders
+ * its next load as "Ordering" in <linux/rcu_txn.h> says.  A node is unlinked
+ * when no slot of the chain points to it any more.  A _prepare form unlinks
+ * the node and unhashes it in one commit.  An _rcu form unlinks the node
+ * first, then unhashes it with a store-release.  So the reverse does not
+ * hold: a reader without the writers' lock can find the node unlinked but
+ * not yet unhashed.
+ *
+ * As for rcu_txn_hlist_empty(), call it within an RCU read-side critical
+ * section or where @cond holds.  pprev is transacted, so it holds a proxy
+ * while a commit on it is in flight.
+ */
+#define rcu_txn_hlist_unhashed(node, cond...)				\
+	(!rcu_txn_dereference_check((node)->pprev, RCU_TXN_HLIST_TAG,	\
+				    __rcu_txn_cond(cond)))
+
+/*
+ * Read a head->first or node->next slot on the write side, as the
+ * transaction will leave it.  The _prepare forms read every forward link
+ * through it, so that edits compose on one bucket (see
+ * rcu_txn_hlist_del_prepare()).  Readers use rcu_txn_hlist_first_rcu() /
+ * _next_rcu() instead.
+ *
+ * Return this transaction's pending write to the slot if it recorded one,
+ * else the slot's committed value.  This is a typed wrapper over
+ * rcu_txn_load().
+ */
+static inline struct rcu_txn_hlist_node *
+rcu_txn_hlist_pending_next(struct rcu_txn *txn,
+			   struct rcu_txn_hlist_node __rcu **slot)
+{
+	return rcu_txn_load(txn, rcu_txn_slot(slot), RCU_TXN_HLIST_TAG);
+}
+
+/*
+ * Return @node's pending pprev, or NULL if @node is not in a chain.  A
+ * _prepare form calls this on the node its operation is anchored on, and
+ * skips its edit on NULL.  @what names that operation.  The pprev is read
+ * as rcu_txn_hlist_pending_next() reads a next.
+ *
+ * A NULL pending pprev is a caller bug: @node is unhashed, or an earlier
+ * edit of the transaction removed it.  Report it through
+ * CHECK_DATA_CORRUPTION(), in every build.  That is a BUG with
+ * CONFIG_BUG_ON_DATA_CORRUPTION, else a warning.
+ *
+ * Once a record of @txn has failed, return NULL without a report.  The later
+ * records are dropped (see __rcu_txn_oom()), so a node that @txn added after
+ * the failure still reads as unhashed.  A report would blame the caller for
+ * the OOM.
+ */
+static inline struct rcu_txn_hlist_node __rcu **
+__rcu_txn_hlist_pending_pprev(struct rcu_txn *txn,
+			      struct rcu_txn_hlist_node *node,
+			      const char *what)
+{
+	struct rcu_txn_hlist_node __rcu **slot =
+			rcu_txn_load(txn, rcu_txn_slot(&node->pprev),
+				     RCU_TXN_HLIST_TAG);
+
+	if (unlikely(!slot && __rcu_txn_oom(txn)))
+		return NULL;
+	if (CHECK_DATA_CORRUPTION(!slot, NULL,
+				  "rcu_txn_hlist: %s: node %p is not in a list\n",
+				  what, node))
+		return NULL;
+	return slot;
+}
+
+/*
+ * Record that @node's pprev becomes @new.  @old is its pending value so far.
+ */
+static inline void
+__rcu_txn_hlist_record_pprev(struct rcu_txn *txn,
+			     struct rcu_txn_hlist_node *node,
+			     struct rcu_txn_hlist_node __rcu **old,
+			     struct rcu_txn_hlist_node __rcu **new)
+{
+	rcu_txn_record_chain(txn, rcu_txn_slot(&node->pprev), old, new,
+			     RCU_TXN_HLIST_TAG);
+}
+
+/*
+ * Record that @new's pprev becomes @slot.  @new's pending pprev must be NULL:
+ * CONFIG_DEBUG_RCU_TXN warns otherwise.  A cancel, or a commit that fails,
+ * leaves @new unhashed.
+ */
+static inline void
+__rcu_txn_hlist_record_hashed(struct rcu_txn *txn,
+			      struct rcu_txn_hlist_node *new,
+			      struct rcu_txn_hlist_node __rcu **slot)
+{
+	struct rcu_txn_hlist_node __rcu **was =
+			rcu_txn_load(txn, rcu_txn_slot(&new->pprev),
+				     RCU_TXN_HLIST_TAG);
+
+	RCU_TXN_WARN_ON(was);
+	__rcu_txn_hlist_record_pprev(txn, new, was, slot);
+}
+
+/**
+ * rcu_txn_hlist_insert_at_slot_prepare() - record an insertion at a slot
+ * @txn: the transaction
+ * @new: the node to insert
+ * @slot: the address of head->first, to insert at the head, or of the next
+ *        of a node, to insert behind that node
+ * @succ: the pending value of @slot: the node it points to, or NULL
+ *
+ * Record the edge that makes @slot point to @new, without committing.  @new's
+ * pprev becomes @slot.  When @succ is non-NULL, its pprev becomes the address
+ * of new->next.
+ *
+ * Read @succ with rcu_txn_hlist_pending_next(), as the add_head and
+ * add_behind forms below do.  @new is built pointing at it.  This form does
+ * not check that the node that holds @slot is in a chain.  The caller must
+ * make sure of it, as rcu_txn_hlist_add_behind_prepare() does.
+ */
+static inline void
+rcu_txn_hlist_insert_at_slot_prepare(struct rcu_txn *txn,
+				     struct rcu_txn_hlist_node *new,
+				     struct rcu_txn_hlist_node __rcu **slot,
+				     struct rcu_txn_hlist_node *succ)
+{
+	/* Build the fresh node's next before it becomes reachable. */
+	RCU_INIT_POINTER(new->next, succ);
+
+	rcu_txn_record_chain(txn, rcu_txn_slot(slot), succ, new,
+			     RCU_TXN_HLIST_TAG);
+	__rcu_txn_hlist_record_hashed(txn, new, slot);
+	if (succ)
+		__rcu_txn_hlist_record_pprev(txn, succ, slot, &new->next);
+}
+
+/**
+ * rcu_txn_hlist_add_head_prepare() - record an insertion at the head
+ * @txn: the transaction
+ * @new: the node to insert
+ * @head: the list
+ *
+ * See rcu_txn_hlist_insert_at_slot_prepare().
+ */
+static inline void
+rcu_txn_hlist_add_head_prepare(struct rcu_txn *txn,
+			       struct rcu_txn_hlist_node *new,
+			       struct rcu_txn_hlist_head *head)
+{
+	struct rcu_txn_hlist_node *first =
+			rcu_txn_hlist_pending_next(txn, &head->first);
+
+	rcu_txn_hlist_insert_at_slot_prepare(txn, new, &head->first, first);
+}
+
+/**
+ * rcu_txn_hlist_add_behind_prepare() - record an insertion behind a node
+ * @txn: the transaction
+ * @new: the node to insert
+ * @pos: the node to insert it behind
+ *
+ * See rcu_txn_hlist_insert_at_slot_prepare().
+ */
+static inline void
+rcu_txn_hlist_add_behind_prepare(struct rcu_txn *txn,
+				 struct rcu_txn_hlist_node *new,
+				 struct rcu_txn_hlist_node *pos)
+{
+	struct rcu_txn_hlist_node *next =
+			rcu_txn_hlist_pending_next(txn, &pos->next);
+
+	/* @pos must be in a chain: its pending pprev tells. */
+	if (!__rcu_txn_hlist_pending_pprev(txn, pos, "add_behind"))
+		return;
+	rcu_txn_hlist_insert_at_slot_prepare(txn, new, &pos->next, next);
+}
+
+/**
+ * rcu_txn_hlist_add_before_prepare() - record an insertion before a node
+ * @txn: the transaction
+ * @new: the node to insert
+ * @pos: the node to insert it before
+ *
+ * Record, without committing, the insertion of @new before @pos.  The slot
+ * that @pos's pending pprev points to will point to @new.  @new's pprev
+ * becomes that slot, and @pos's pprev becomes &new->next.  @pos must be in a
+ * chain: see "Composing edits of one hlist" in <linux/rcu_txn_hlist.h>.
+ */
+static inline void
+rcu_txn_hlist_add_before_prepare(struct rcu_txn *txn,
+				 struct rcu_txn_hlist_node *new,
+				 struct rcu_txn_hlist_node *pos)
+{
+	struct rcu_txn_hlist_node __rcu **slot =
+			__rcu_txn_hlist_pending_pprev(txn, pos, "add_before");
+
+	if (!slot)
+		return;
+	RCU_INIT_POINTER(new->next, pos);
+
+	rcu_txn_record_chain(txn, rcu_txn_slot(slot), pos, new,
+			     RCU_TXN_HLIST_TAG);
+	__rcu_txn_hlist_record_hashed(txn, new, slot);
+	__rcu_txn_hlist_record_pprev(txn, pos, slot, &new->next);
+}
+
+/**
+ * rcu_txn_hlist_del_prepare() - record the unlink of a node
+ * @txn: the transaction
+ * @elem: the node to unlink
+ *
+ * Record, without committing, the unlink of @elem.  @elem becomes a removed
+ * node at the commit: see "Forward-only readers, and pprev" at the top of
+ * <linux/rcu_txn_hlist.h>.  The caller frees @elem a grace period after the
+ * commit.
+ *
+ * Edits on one bucket compose because each _prepare form reads the pending
+ * links, not the committed ones.  Example: delete the adjacent A and B from
+ * head -> A -> B -> C in one transaction.  {slot: old -> new} is a record.
+ *
+ *   - del(A) records {head->first: A -> B}.  It records that B's pprev now
+ *     points to head->first, and that A's is NULL.
+ *
+ *   - del(B) loads B's pending pprev and finds &head->first.  head->first
+ *     already has a record: A -> B.  So del(B) chains onto that record:
+ *     {head->first: A -> C}.  It then records that C's pprev points to
+ *     head->first, and that B's is NULL.
+ *
+ * Had del(B) read B->pprev directly, it would have found A->next.  That slot
+ * is inside the node that del(A) unlinks.  head->first would then still point
+ * to the deleted B.
+ */
+static inline void rcu_txn_hlist_del_prepare(struct rcu_txn *txn,
+					     struct rcu_txn_hlist_node *elem)
+{
+	struct rcu_txn_hlist_node *next =
+			rcu_txn_hlist_pending_next(txn, &elem->next);
+	struct rcu_txn_hlist_node __rcu **ppv =
+			__rcu_txn_hlist_pending_pprev(txn, elem, "del");
+
+	if (!ppv)
+		return;
+	rcu_txn_record_chain(txn, rcu_txn_slot(ppv), elem, next,
+			     RCU_TXN_HLIST_TAG);
+	if (next)
+		__rcu_txn_hlist_record_pprev(txn, next, &elem->next, ppv);
+	__rcu_txn_hlist_record_pprev(txn, elem, ppv, NULL);	/* unhashed */
+}
+
+/**
+ * rcu_txn_hlist_replace_prepare() - record the replacement of a node
+ * @txn: the transaction
+ * @old: the node to replace
+ * @new: the node that replaces it
+ *
+ * @new takes @old's slot and successor.  @old becomes a removed node, as for
+ * rcu_txn_hlist_del_prepare().  The caller frees @old a grace period after the
+ * commit.  The arguments are (old, new), as for hlist_replace_rcu().
+ */
+static inline void rcu_txn_hlist_replace_prepare(struct rcu_txn *txn,
+						 struct rcu_txn_hlist_node *old,
+						 struct rcu_txn_hlist_node *new)
+{
+	struct rcu_txn_hlist_node *next =
+			rcu_txn_hlist_pending_next(txn, &old->next);
+	struct rcu_txn_hlist_node __rcu **ppv =
+			__rcu_txn_hlist_pending_pprev(txn, old, "replace");
+
+	if (!ppv)
+		return;
+	RCU_INIT_POINTER(new->next, next);
+
+	rcu_txn_record_chain(txn, rcu_txn_slot(ppv), old, new,
+			     RCU_TXN_HLIST_TAG);
+	__rcu_txn_hlist_record_hashed(txn, new, ppv);
+	if (next)
+		__rcu_txn_hlist_record_pprev(txn, next, &old->next,
+					     &new->next);
+	__rcu_txn_hlist_record_pprev(txn, old, ppv, NULL);	/* unhashed */
+}
+
+/*
+ * Each _rcu form below makes a single update, outside of any transaction.
+ * See "Single updates and transactions" above.
+ */
+
+/*
+ * Read a head->first or node->next slot outside of any transaction.
+ * CONFIG_DEBUG_RCU_TXN warns if it holds a proxy.  Such a proxy would belong
+ * to another writer in the middle of its commit.
+ */
+static inline struct rcu_txn_hlist_node *
+__rcu_txn_hlist_load(struct rcu_txn_hlist_node __rcu **slot)
+{
+	struct rcu_txn_hlist_node *v = rcu_dereference_protected(*slot, 1);
+
+	RCU_TXN_WARN_ON(__rcu_txn_holds_proxy(v, RCU_TXN_HLIST_TAG));
+	return v;
+}
+
+/*
+ * Read a node's pprev outside of any transaction.  Only the writers store to
+ * it.  @what names the update that is anchored on @node.
+ *
+ * A NULL pprev is a caller bug: @node is in no chain.  Report it as
+ * __rcu_txn_hlist_pending_pprev() does, in every build.  Return NULL then:
+ * the caller must skip its update.
+ */
+static inline struct rcu_txn_hlist_node __rcu **
+__rcu_txn_hlist_pprev(struct rcu_txn_hlist_node *node, const char *what)
+{
+	struct rcu_txn_hlist_node __rcu **slot =
+			rcu_dereference_protected(node->pprev, 1);
+
+	if (CHECK_DATA_CORRUPTION(!slot, NULL,
+				  "rcu_txn_hlist: %s: node %p is not in a list\n",
+				  what, node))
+		return NULL;
+	return slot;
+}
+
+static inline void
+__rcu_txn_hlist_insert_at_slot_rcu(struct rcu_txn_hlist_node *new,
+				   struct rcu_txn_hlist_node __rcu **slot)
+{
+	struct rcu_txn_hlist_node *succ = __rcu_txn_hlist_load(slot);
+
+	RCU_INIT_POINTER(new->next, succ);
+	RCU_INIT_POINTER(new->pprev, slot);
+	rcu_assign_pointer(*slot, new);
+	if (succ)
+		RCU_INIT_POINTER(succ->pprev, &new->next);
+}
+
+static inline void rcu_txn_hlist_add_head_rcu(struct rcu_txn_hlist_node *new,
+					      struct rcu_txn_hlist_head *head)
+{
+	__rcu_txn_hlist_insert_at_slot_rcu(new, &head->first);
+}
+
+static inline void rcu_txn_hlist_add_behind_rcu(struct rcu_txn_hlist_node *new,
+						struct rcu_txn_hlist_node *pos)
+{
+	/* @pos must be in a chain: its pprev tells. */
+	if (!__rcu_txn_hlist_pprev(pos, "add_behind"))
+		return;
+	__rcu_txn_hlist_insert_at_slot_rcu(new, &pos->next);
+}
+
+static inline void rcu_txn_hlist_add_before_rcu(struct rcu_txn_hlist_node *new,
+						struct rcu_txn_hlist_node *pos)
+{
+	struct rcu_txn_hlist_node __rcu **slot =
+			__rcu_txn_hlist_pprev(pos, "add_before");
+
+	if (!slot)
+		return;
+	RCU_INIT_POINTER(new->next, pos);
+	RCU_INIT_POINTER(new->pprev, slot);
+	rcu_assign_pointer(*slot, new);
+	RCU_INIT_POINTER(pos->pprev, &new->next);
+}
+
+static inline void rcu_txn_hlist_del_rcu(struct rcu_txn_hlist_node *elem)
+{
+	struct rcu_txn_hlist_node __rcu **ppv =
+			__rcu_txn_hlist_pprev(elem, "del");
+	struct rcu_txn_hlist_node *next = __rcu_txn_hlist_load(&elem->next);
+
+	if (!ppv)
+		return;
+	rcu_assign_pointer(*ppv, next);
+	if (next)
+		RCU_INIT_POINTER(next->pprev, ppv);
+	smp_store_release(&elem->pprev, NULL);		/* unhashed, last */
+}
+
+static inline void rcu_txn_hlist_replace_rcu(struct rcu_txn_hlist_node *old,
+					     struct rcu_txn_hlist_node *new)
+{
+	struct rcu_txn_hlist_node __rcu **ppv =
+			__rcu_txn_hlist_pprev(old, "replace");
+	struct rcu_txn_hlist_node *next = __rcu_txn_hlist_load(&old->next);
+
+	if (!ppv)
+		return;
+	RCU_INIT_POINTER(new->next, next);
+	RCU_INIT_POINTER(new->pprev, ppv);
+	rcu_assign_pointer(*ppv, new);
+	if (next)
+		RCU_INIT_POINTER(next->pprev, &new->next);
+	smp_store_release(&old->pprev, NULL);		/* unhashed, last */
+}
+
+#define rcu_txn_hlist_entry(ptr, type, member)				\
+	container_of(ptr, type, member)
+
+#define rcu_txn_hlist_entry_safe(ptr, type, member)			\
+({									\
+	typeof(ptr) ____ptr = (ptr);					\
+									\
+	____ptr ? rcu_txn_hlist_entry(____ptr, type, member) : NULL;	\
+})
+
+/*
+ * Iterate forward over a bucket.  Call it within an RCU read-side critical
+ * section, or where @cond holds.  @cond is an optional lockdep condition.
+ */
+#define rcu_txn_hlist_for_each_rcu(pos, head, cond...)			\
+	for (pos = rcu_txn_hlist_first_check(head, __rcu_txn_cond(cond)); \
+	     pos;							\
+	     pos = rcu_txn_hlist_next_check(pos, __rcu_txn_cond(cond)))
+
+#define rcu_txn_hlist_for_each_entry_rcu(pos, head, member, cond...)	\
+	for (pos = rcu_txn_hlist_entry_safe(				\
+			rcu_txn_hlist_first_check(head, __rcu_txn_cond(cond)), \
+			typeof(*(pos)), member);			\
+	     pos;							\
+	     pos = rcu_txn_hlist_entry_safe(				\
+			rcu_txn_hlist_next_check(&(pos)->member,	\
+						 __rcu_txn_cond(cond)),	\
+			typeof(*(pos)), member))
+
+#endif /* _LINUX_RCU_TXN_HLIST_H */
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 0930efedaea9..79cc5a2b7025 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2905,7 +2905,8 @@ config DEBUG_RCU_TXN
 	  pairwise scan of the records to every commit of two records or
 	  more.  On a handle declared disjoint, it also scans the records at
 	  every load and record_chain.  It counts the open local handles of
-	  each context on each CPU.
+	  each context on each CPU.  The edits of rcu_txn_hlist add checks of
+	  their own nodes.
 
 	  Say N unless you are debugging a user of RCU pseudo-transactions.
 
@@ -2916,10 +2917,11 @@ config RCU_TXN_KUNIT_TEST
 	default KUNIT_ALL_TESTS
 	help
 	  This builds the KUnit test suite of the single-writer RCU
-	  pseudo-transactions defined in include/linux/rcu_txn.h.  It tests the
-	  commit of a transaction as readers observe it, and the lifecycle of
-	  a transaction handle, including the use of a consumed handle.  Its
-	  slow cases run readers and writers on several CPUs.
+	  pseudo-transactions defined in include/linux/rcu_txn.h, and of
+	  rcu_txn_hlist.  It tests the commit of a transaction as readers
+	  observe it, and the lifecycle of a transaction handle, including the
+	  use of a consumed handle.  Its slow cases run readers and writers on
+	  several CPUs.
 
 	  If unsure, say N.
 
diff --git a/lib/tests/rcu_txn_kunit.c b/lib/tests/rcu_txn_kunit.c
index b7e80ef80129..b51477885e42 100644
--- a/lib/tests/rcu_txn_kunit.c
+++ b/lib/tests/rcu_txn_kunit.c
@@ -20,6 +20,7 @@
 #include <linux/module.h>
 #include <linux/panic.h>
 #include <linux/rcu_txn.h>
+#include <linux/rcu_txn_hlist.h>
 #include <linux/rcupdate.h>
 #include <linux/sched.h>
 #include <linux/sched/clock.h>
@@ -1037,6 +1038,511 @@ static void rcu_txn_test_debug_load_proxy(struct kunit *test)
 	rcu_txn_cancel(&txn);
 }
 
+/*
+ * <linux/rcu_txn_hlist.h>
+ */
+
+struct hn {
+	struct rcu_txn_hlist_node node;
+	int key;
+};
+
+/* Freed with the test: a removed node stays valid for any reader. */
+static struct rcu_txn_hlist_node *hn_new(struct kunit *test, int key)
+{
+	struct hn *n = kunit_kzalloc(test, sizeof(*n), GFP_KERNEL);
+
+	KUNIT_ASSERT_NOT_NULL(test, n);
+	n->key = key;
+	rcu_txn_hlist_node_init(&n->node);
+	return &n->node;
+}
+
+/* Build the list @keys by prepending in reverse. */
+static void hlist_build(struct kunit *test, struct rcu_txn_hlist_head *head,
+			const int *keys, int nr)
+{
+	int i;
+
+	for (i = nr - 1; i >= 0; i--)
+		rcu_txn_hlist_add_head_rcu(hn_new(test, keys[i]), head);
+}
+
+/* The test is the chain's only writer, and owns every node until it ends. */
+static struct rcu_txn_hlist_node *hlist_find(struct rcu_txn_hlist_head *head,
+					     int key)
+{
+	struct hn *n;
+
+	rcu_txn_hlist_for_each_entry_rcu(n, head, node, true)
+		if (n->key == key)
+			return &n->node;
+	return NULL;
+}
+
+/*
+ * Check that the forward walk gives @want.  Also check that each node's pprev
+ * points to the slot that points to the node.  That slot is &head->first for
+ * the first node, and &prev->next for the others.  The forward walk does not
+ * see a wrong pprev, but the next edit uses it.  Hence the separate check.
+ */
+static void hlist_expect(struct kunit *test, struct rcu_txn_hlist_head *head,
+			 const int *want, int nr)
+{
+	struct rcu_txn_hlist_node __rcu **slot = &head->first;
+	struct rcu_txn_hlist_node *p;
+	int i = 0;
+
+	rcu_txn_hlist_for_each_rcu(p, head, true) {
+		if (i < nr)
+			KUNIT_EXPECT_EQ(test,
+					container_of(p, struct hn, node)->key,
+					want[i]);
+		KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(p->pprev), slot);
+		slot = &p->next;
+		i++;
+	}
+	KUNIT_EXPECT_EQ(test, i, nr);
+}
+
+static void rcu_txn_test_hlist_add(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	static const int behind[] = { 1, 2, 9, 3 };
+	static const int before[] = { 1, 8, 2, 9, 3 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *fresh = hn_new(test, 0);
+
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_empty(&head, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(fresh, true));
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	hlist_expect(test, &head, keys, ARRAY_SIZE(keys));
+	fresh = hlist_find(&head, 2);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_hlist_unhashed(fresh, true));
+
+	rcu_txn_hlist_add_behind_rcu(hn_new(test, 9), hlist_find(&head, 2));
+	hlist_expect(test, &head, behind, ARRAY_SIZE(behind));
+
+	rcu_txn_hlist_add_before_rcu(hn_new(test, 8), hlist_find(&head, 2));
+	hlist_expect(test, &head, before, ARRAY_SIZE(before));
+}
+
+static void rcu_txn_test_hlist_del(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	static const int middle[] = { 1, 2, 4, 5 };
+	static const int ends[] = { 2, 4 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *removed;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	removed = hlist_find(&head, 3);
+	rcu_txn_hlist_del_rcu(removed);
+	hlist_expect(test, &head, middle, ARRAY_SIZE(middle));
+	/* A reader standing on the removed node still reaches the chain. */
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_hlist_next_check(removed, true),
+			    hlist_find(&head, 4));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(removed, true));
+
+	rcu_txn_hlist_del_rcu(hlist_find(&head, 1));	/* first */
+	rcu_txn_hlist_del_rcu(hlist_find(&head, 5));	/* last */
+	hlist_expect(test, &head, ends, ARRAY_SIZE(ends));
+}
+
+static void rcu_txn_test_hlist_replace(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 22, 3 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *old;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	old = hlist_find(&head, 2);
+	rcu_txn_hlist_replace_rcu(old, hn_new(test, 22));
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(old, true));
+}
+
+/*
+ * Compose edits of neighbouring nodes of one bucket.  This is why the
+ * _prepare forms read their own writes.
+ */
+
+/* Delete the adjacent 2 and 3 from 1..5 in one transaction. */
+static void rcu_txn_test_hlist_compose_adjacent_del(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	static const int want[] = { 1, 4, 5 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *e2, *e3;
+	struct rcu_txn txn;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	e2 = hlist_find(&head, 2);
+	e3 = hlist_find(&head, 3);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_hlist_del_prepare(&txn, e2);
+	rcu_txn_hlist_del_prepare(&txn, e3);	/* the neighbour of e2 */
+	/* The records: &1->next (chained), and the pprev of 2, 3 and 4. */
+	KUNIT_EXPECT_EQ(test, txn.nr, 4);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/* Delete 2 and insert 9 into the same gap, behind 1, in one transaction. */
+static void rcu_txn_test_hlist_compose_del_and_add(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 9, 3 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *e1, *e2;
+	struct rcu_txn txn;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = hlist_find(&head, 1);
+	e2 = hlist_find(&head, 2);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_hlist_del_prepare(&txn, e2);
+	rcu_txn_hlist_add_behind_prepare(&txn, hn_new(test, 9), e1);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/* Three consecutive deletes in one transaction: &1->next is chained twice. */
+static void rcu_txn_test_hlist_compose_triple_del(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	static const int want[] = { 1, 5 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *e[3];
+	struct rcu_txn txn;
+	int i;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	for (i = 0; i < ARRAY_SIZE(e); i++)
+		e[i] = hlist_find(&head, i + 2);	/* 2, 3, 4 */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	for (i = 0; i < ARRAY_SIZE(e); i++)
+		rcu_txn_hlist_del_prepare(&txn, e[i]);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/*
+ * On 1 -> 2 -> 3, insert 9 behind 1, then delete 1.  The fresh node 9
+ * inherits &1->next as the slot that points to it.  The delete then removes
+ * the node that holds that slot.  add_behind must have recorded &9->next as
+ * 2's pprev.  del(1) must then re-point head->first to the pending 9, not to
+ * the committed 2.  It must also record &head->first as 9's pprev.
+ *
+ * A wrong pprev for 2 leaves the forward order intact here.  Only the pprev
+ * check catches it.
+ */
+static void rcu_txn_test_hlist_compose_add_then_del_host(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 9, 2, 3 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *e1;
+	struct rcu_txn txn;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = hlist_find(&head, 1);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_hlist_add_behind_prepare(&txn, hn_new(test, 9), e1);
+	rcu_txn_hlist_del_prepare(&txn, e1);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/*
+ * On 1 -> 2 -> 3, delete 1, then insert 9 before 2.  add_before loads 2's
+ * pending pprev.  It is &head->first, which del(1) recorded.  Reading 2's
+ * committed pprev, &1->next, instead would link 9 behind the removed node 1.
+ * The bucket would then hold 2, 3, without 9.
+ */
+static void rcu_txn_test_hlist_compose_del_then_add_before(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 9, 2, 3 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *e1, *e2;
+	struct rcu_txn txn;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = hlist_find(&head, 1);
+	e2 = hlist_find(&head, 2);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_hlist_del_prepare(&txn, e1);
+	rcu_txn_hlist_add_before_prepare(&txn, hn_new(test, 9), e2);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/*
+ * Two buckets in one transaction: a node leaves one bucket and its copy
+ * enters the other.  One commit switches the edges of both buckets.  This
+ * test has no reader.  It checks both chains after the commit.  "Read side"
+ * in <linux/rcu_txn_hlist.h> says how a lookup finds the key during such a
+ * move.
+ */
+static void rcu_txn_test_hlist_move(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	static const int from[] = { 1, 3 };
+	static const int to[] = { 2 };
+	struct rcu_txn_hlist_head a = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_head b = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn txn;
+
+	hlist_build(test, &a, keys, ARRAY_SIZE(keys));
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_hlist_del_prepare(&txn, hlist_find(&a, 2));
+	rcu_txn_hlist_add_head_prepare(&txn, hn_new(test, 2), &b);
+	/* The two forward edges, and the pprev of both 2s and of 3. */
+	KUNIT_EXPECT_EQ(test, txn.nr, 5);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	hlist_expect(test, &a, from, ARRAY_SIZE(from));
+	hlist_expect(test, &b, to, ARRAY_SIZE(to));
+}
+
+/*
+ * One _prepare alone.  A delete makes three records: its forward edge, the
+ * successor's pprev and its own pprev.  Its commit installs proxies.
+ * The removed node is unhashed from the commit on, not before.
+ */
+static void rcu_txn_test_hlist_prepare_alone(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 3 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *e2;
+	struct rcu_txn txn;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	e2 = hlist_find(&head, 2);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_hlist_del_prepare(&txn, e2);
+	KUNIT_EXPECT_EQ(test, txn.nr, 3);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_hlist_unhashed(e2, true));
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(e2, true));
+}
+
+/*
+ * Make every kind of edit in one transaction over 1..5:
+ * del(2), add_behind(9, 1), replace(4, 44) and add_before(8, 5).
+ * The last one re-points the slot that the replace gave to 5.  That slot is
+ * inside the fresh node 44.  So add_before loads 5's pending pprev to find it.
+ */
+static void hlist_prepare_mixed(struct kunit *test, struct rcu_txn *txn,
+				struct rcu_txn_hlist_head *head)
+{
+	struct rcu_txn_hlist_node *e1 = hlist_find(head, 1);
+	struct rcu_txn_hlist_node *e2 = hlist_find(head, 2);
+	struct rcu_txn_hlist_node *e4 = hlist_find(head, 4);
+	struct rcu_txn_hlist_node *e5 = hlist_find(head, 5);
+
+	rcu_txn_hlist_del_prepare(txn, e2);
+	rcu_txn_hlist_add_behind_prepare(txn, hn_new(test, 9), e1);
+	rcu_txn_hlist_replace_prepare(txn, e4, hn_new(test, 44));
+	rcu_txn_hlist_add_before_prepare(txn, hn_new(test, 8), e5);
+}
+
+static void rcu_txn_test_hlist_compose_mixed(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	static const int want[] = { 1, 9, 3, 44, 8, 5 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn txn;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	rcu_txn_init(&txn, GFP_KERNEL);
+	hlist_prepare_mixed(test, &txn, &head);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/*
+ * Cancel the same transaction.  Nothing was written outside it.  So the chain
+ * and every pprev are as they were.  A later single update then finds the
+ * pprev it relies on.  The nodes that the adds and the replace would have
+ * hashed are still unhashed.
+ */
+static void rcu_txn_test_hlist_cancel(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	static const int want[] = { 1, 2, 4, 5 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *n7, *n8, *n44;
+	struct rcu_txn txn;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	rcu_txn_init(&txn, GFP_KERNEL);
+	hlist_prepare_mixed(test, &txn, &head);
+	rcu_txn_cancel(&txn);
+	hlist_expect(test, &head, keys, ARRAY_SIZE(keys));
+
+	n7 = hn_new(test, 7);
+	n8 = hn_new(test, 8);
+	n44 = hn_new(test, 44);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_hlist_add_head_prepare(&txn, n7, &head);
+	rcu_txn_hlist_add_before_prepare(&txn, n8, hlist_find(&head, 5));
+	rcu_txn_hlist_replace_prepare(&txn, hlist_find(&head, 4), n44);
+	rcu_txn_cancel(&txn);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n7, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n8, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n44, true));
+	hlist_expect(test, &head, keys, ARRAY_SIZE(keys));
+
+	rcu_txn_hlist_del_rcu(hlist_find(&head, 3));
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/*
+ * Run out of memory after two edits.  The test sets the sticky state by
+ * hand, as a failed record() leaves it.  commit() reports it and publishes
+ * nothing.  The edits recorded before the failure change no pprev either:
+ * the node they would have added stays unhashed.
+ */
+static void rcu_txn_test_hlist_oom(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *e1, *e2, *e4, *n9, *n44;
+	struct rcu_txn txn;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = hlist_find(&head, 1);
+	e2 = hlist_find(&head, 2);
+	e4 = hlist_find(&head, 4);
+	n9 = hn_new(test, 9);
+	n44 = hn_new(test, 44);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_hlist_del_prepare(&txn, e2);
+	rcu_txn_hlist_add_behind_prepare(&txn, n9, e1);
+	txn.state = RCU_TXN_OOM;
+	rcu_txn_hlist_replace_prepare(&txn, e4, n44);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), -ENOMEM);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n9, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n44, true));
+	hlist_expect(test, &head, keys, ARRAY_SIZE(keys));
+}
+
+/*
+ * Run out of memory, then anchor edits on a node that the transaction added
+ * after the failure.  The add recorded nothing, so the node still reads as
+ * unhashed.  That is not a caller bug: each edit is skipped without a
+ * warning, and commit() reports -ENOMEM.
+ */
+static void rcu_txn_test_hlist_oom_anchor(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *n9, *n10, *n11, *n12;
+	struct rcu_txn txn;
+
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	n9 = hn_new(test, 9);
+	n10 = hn_new(test, 10);
+	n11 = hn_new(test, 11);
+	n12 = hn_new(test, 12);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	txn.state = RCU_TXN_OOM;
+	kunit_warning_suppress(test) {
+		rcu_txn_hlist_add_head_prepare(&txn, n9, &head);
+		rcu_txn_hlist_add_behind_prepare(&txn, n10, n9);
+		rcu_txn_hlist_add_before_prepare(&txn, n11, n9);
+		rcu_txn_hlist_replace_prepare(&txn, n9, n12);
+		rcu_txn_hlist_del_prepare(&txn, n9);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), -ENOMEM);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n9, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n10, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n11, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n12, true));
+	hlist_expect(test, &head, keys, ARRAY_SIZE(keys));
+}
+
+/*
+ * Single updates anchored on an unhashed node.  Each one warns once and does
+ * nothing, with or without CONFIG_DEBUG_RCU_TXN.
+ */
+static void rcu_txn_test_hlist_rcu_unhashed(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 3 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *e2, *n9;
+
+	/* CHECK_DATA_CORRUPTION() is then a BUG. */
+	if (IS_ENABLED(CONFIG_BUG_ON_DATA_CORRUPTION))
+		kunit_skip(test, "CONFIG_BUG_ON_DATA_CORRUPTION is on");
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	e2 = hlist_find(&head, 2);
+	n9 = hn_new(test, 9);
+	rcu_txn_hlist_del_rcu(e2);
+	kunit_warning_suppress(test) {
+		rcu_txn_hlist_del_rcu(e2);		/* a second delete */
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+		rcu_txn_hlist_replace_rcu(e2, n9);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 2);
+		rcu_txn_hlist_add_behind_rcu(n9, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 3);
+		rcu_txn_hlist_add_before_rcu(n9, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 4);
+	}
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_hlist_next_check(e2, true),
+			    hlist_find(&head, 3));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(e2, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n9, true));
+	KUNIT_EXPECT_NULL(test, rcu_txn_hlist_next_check(n9, true));
+}
+
+/*
+ * Edits anchored on a node that the same transaction deleted.  The anchor's
+ * pending pprev is NULL.  Each edit warns once and records nothing, with or
+ * without CONFIG_DEBUG_RCU_TXN.  The delete still commits.
+ */
+static void rcu_txn_test_hlist_ghost_anchor(struct kunit *test)
+{
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 3 };
+	struct rcu_txn_hlist_head head = RCU_TXN_HLIST_HEAD_INIT;
+	struct rcu_txn_hlist_node *e2, *n9;
+	struct rcu_txn txn;
+	unsigned int nr;
+
+	/* CHECK_DATA_CORRUPTION() is then a BUG. */
+	if (IS_ENABLED(CONFIG_BUG_ON_DATA_CORRUPTION))
+		kunit_skip(test, "CONFIG_BUG_ON_DATA_CORRUPTION is on");
+	hlist_build(test, &head, keys, ARRAY_SIZE(keys));
+	e2 = hlist_find(&head, 2);
+	n9 = hn_new(test, 9);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_hlist_del_prepare(&txn, e2);
+	nr = txn.nr;
+	kunit_warning_suppress(test) {
+		rcu_txn_hlist_add_behind_prepare(&txn, n9, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+		rcu_txn_hlist_add_before_prepare(&txn, n9, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 2);
+		rcu_txn_hlist_replace_prepare(&txn, e2, n9);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 3);
+		rcu_txn_hlist_del_prepare(&txn, e2);	/* a second delete */
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 4);
+	}
+	KUNIT_EXPECT_EQ(test, txn.nr, nr);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	hlist_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(e2, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n9, true));
+}
+
 /*
  * Expect no new lockdep or might_sleep() report since @tainted and @locks
  * were sampled.
@@ -3523,6 +4029,22 @@ static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_debug_disjoint),
 	KUNIT_CASE(rcu_txn_test_debug_stale_chain),
 	KUNIT_CASE(rcu_txn_test_debug_load_proxy),
+	KUNIT_CASE(rcu_txn_test_hlist_add),
+	KUNIT_CASE(rcu_txn_test_hlist_del),
+	KUNIT_CASE(rcu_txn_test_hlist_replace),
+	KUNIT_CASE(rcu_txn_test_hlist_compose_adjacent_del),
+	KUNIT_CASE(rcu_txn_test_hlist_compose_del_and_add),
+	KUNIT_CASE(rcu_txn_test_hlist_compose_triple_del),
+	KUNIT_CASE(rcu_txn_test_hlist_compose_add_then_del_host),
+	KUNIT_CASE(rcu_txn_test_hlist_compose_del_then_add_before),
+	KUNIT_CASE(rcu_txn_test_hlist_move),
+	KUNIT_CASE(rcu_txn_test_hlist_prepare_alone),
+	KUNIT_CASE(rcu_txn_test_hlist_compose_mixed),
+	KUNIT_CASE(rcu_txn_test_hlist_cancel),
+	KUNIT_CASE(rcu_txn_test_hlist_oom),
+	KUNIT_CASE(rcu_txn_test_hlist_oom_anchor),
+	KUNIT_CASE(rcu_txn_test_hlist_rcu_unhashed),
+	KUNIT_CASE(rcu_txn_test_hlist_ghost_anchor),
 	KUNIT_CASE(rcu_txn_test_commit_atomic),
 	KUNIT_CASE(rcu_txn_test_resolve_nest),
 	KUNIT_CASE(rcu_txn_test_resolve_wait),
-- 
2.47.3

