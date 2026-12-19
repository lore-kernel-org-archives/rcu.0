Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695562;
	b=HSZmXNJpsoIGkGBXqp/60tLtEbnL/qqY2ygw0SjObTjcbKHBZa4BdsIj/CJ1DiD6gp77
	 xi1auKYjyDdIbscrg1C8YuzwkKJecK9NLDVrsqLNyfKqEpY4WooEmDAFUrFfqsHefD6DE
	 4Mm5MVPUsWhVDCxGPavy73kwEeyFQ9N36XXWV+yI0wyRdpu45KuqZ7gjaMv1TeCacYlAt
	 1WZypTc4f6ePYn5UIPjLQ2jV7Wnx2FOTjUbzx9sA64+IfTz/e+fsGtfYylPDP1dWuh3wm
	 pKl/lvHJALrkl+Ogcrsr76ngWqBGJvGQskTsJdSN1JhAZg2jcE3tdYkwEEzc+58PR5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695562;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DaDWpHFfUBZVSzVOJfRArUZjFJuLWfYxV0VvR+VuMLM=;
	b=ZX/PF276iQdu/mfOeAvvttTOGG8x+GPHkaWuBiZG1y7MwzuqAsCdayKKOUO1eXDKmufe
	 yAoarZXGarkcpQ5mot48v9DpxP214cj6lUwefgnQvLFI9N5c3VcNGh6SWuylJkx+0fDmw
	 1fWVpcKwWxI6yu0I9DmiyXFI1TYiqFlbztG8daRK3jB8Qn3PZKZDKDAT3OOBl7yBTyFxu
	 Si6ZMLU6qSqk119K9FDzIZ8icK+tmCTWDBTkaEdGQ714y4rP5ssx2z0/wUiMb7uZbmBRC
	 Q9Whn0QaPfAiBlsKPCiDHGh2OifibTUixG0oVHBzJQt9wHilJyz22/nQVMz8cBJYn5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DYZfYwUQ;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD69606A6AA;
	Sat, 19 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD69606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=DYZfYwUQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695555;
	bh=DaDWpHFfUBZVSzVOJfRArUZjFJuLWfYxV0VvR+VuMLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=DYZfYwUQyiPL/OnP981A1msxMFJr8ZH73ymxxocDVX+qwWCCpKJcI7oXpLuFmtokT
	 roRX9b8X3s6mYGhHZrS+mNeHfnPMEtsAlXpKQSwmVQEdRih0jJk1mJp2BKC0Z5HcCJ
	 +n3/kTh+F1FlZRHLF3mCyvFNxpBBgqvFkcK9izuvyp5vHs0KdA0E6rH9xqVYArapiZ
	 B25H7lFOEnaQv49M8Y2JTtcOBb9U5yJzm6idQq03bxU5JQ5unc6Jz2ytWLQTB/4Dav
	 idX7t2Eci1bu1PrCWICECK8SzjiXz7beth/+wU5Cn1ORrlA6l87sL6w9QY9x7qrPad
	 0hGClUYGwIJxA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DM0QGbzjRQ;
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
Subject: [RFC PATCH v2 09/15] rcu_txn: Add a doubly-linked list coherent in both directions
Date: Sat, 19 Dec 2026 10:52:22 -0500
Message-ID: <20261219155230.1085431-10-mathieu.desnoyers@efficios.com>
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

An update of a doubly-linked list re-points a forward and a backward
edge.  The RCU list does it with two stores.  A reader that walks in
both directions (list_bidir_prev_rcu()) can see the new forward edge
and then the old backward edge.  It then misses a node just inserted
when it steps back.

Add rcu_txn_list, a circular doubly-linked list with a single writer.
Each operation records its edges into an RCU pseudo-transaction, and one
commit switches them all.  A reader that walks from node to node never
sees the new value of one edge and then the old value of the other.  A
reader that loads both links of one node orders its two loads.  It loads
the first one with rcu_txn_list_next_acquire_rcu() or
_prev_acquire_rcu().

The node is a new type, not struct list_head.  During a commit, a link
may hold a proxy, and the list_*_rcu() accessors do not resolve proxies.

A removed node keeps its next and prev, so that a reader standing on it
can leave in either direction.  The links then do not tell that the node
was removed.  So a delete or a replace also marks the node as unlinked,
in the same commit.  The mark is bit 1 of its next, as bit 0 is the
proxy tag.  The forward accessors clear it.  The mark has two uses:

- A reader that holds a node, for example through a hash table, tests
  rcu_txn_list_unlinked() to know if the node left the list.
- The write side checks it in every build.  A delete, a replace or a
  move of an unlinked node is a caller bug.  So is an add or a move
  anchored on one.  Each is reported through CHECK_DATA_CORRUPTION() and
  skipped.

The single operations, the _rcu forms, take no gfp_t and return nothing.
A removal on a teardown path has no way to handle -ENOMEM.  So each _rcu
form runs as a local transaction, with a descriptor from the pool of its
CPU.  A move, the largest operation, records six edges and fits in one.
Only a caller bug leaves an _rcu form without a descriptor.  Such a bug
is a call in NMI, or a CPU whose whole pool is held by open local
transactions.  The operation is then skipped and reported.

The _prepare forms record into a transaction that the caller owns.
Several of them compose in one commit, also on neighbouring nodes, and
with edits of other structures.  A node kept in the list and in a hash
table can then leave both, or enter both, in one commit.  An _rcu form
must not run on a list while another transaction holds records on it:
the _rcu form does not see these records.

An add builds the links of its new node only once its records are made.
If a record fails for want of memory, the node keeps its old links and
stays unlinked.  With built links, it would read as linked while in no
list.  A later delete would then re-point the neighbours that these
links name.  Instead, that delete is reported as a caller bug and
skipped.

A move keeps the two directions coherent, and does not wait for a grace
period.  But a reader standing on the moved node goes with it.  It may
skip or revisit nodes that did not move.  Moves repeated during a walk
can even keep it from ending, and the walk then holds back grace
periods.  A walker that must end caps its steps.  The move suits readers
that take the first or last entry, LRU-like scans, and writers that
cannot sleep.  A walk that must see every node once needs three steps
instead.  Delete the node, wait for a grace period, then add it again.
The top comment of <linux/rcu_txn_list.h> gives the details.

Also extend the comments of RCU_TXN_LOCAL_CAP and of
<linux/rcu_txn_hlist.h>.

The 24 new KUnit cases check:

- each operation, with a walk in both directions after it;
- what a reader sees of a delete and of a move, before and after the
  flip;
- edits composed in one transaction;
- the unlinked mark;
- edits in the out-of-memory state;
- the report of each caller bug, also on a zeroed node and on a CPU
  whose pool is held.

The cases that expect a CHECK_DATA_CORRUPTION() report are skipped with
CONFIG_BUG_ON_DATA_CORRUPTION, where the report is a BUG.

The KUnit suite has 98 cases at this commit.  It passes on x86_64 under
QEMU/KVM with 4 CPUs.  The kernel has PROVE_LOCKING,
PROVE_RAW_LOCK_NESTING, DEBUG_ATOMIC_SLEEP and DEBUG_RCU_TXN.  It passes
with and without PREEMPT_RT.  With PREEMPT_RT, local_nest is skipped, as
softirq hrtimers run in a thread there.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 include/linux/rcu_txn.h       |    6 +-
 include/linux/rcu_txn_hlist.h |    5 +-
 include/linux/rcu_txn_list.h  | 1001 ++++++++++++++++++++++++++++++
 lib/Kconfig.debug             |   12 +-
 lib/tests/rcu_txn_kunit.c     | 1083 +++++++++++++++++++++++++++++++++
 5 files changed, 2099 insertions(+), 8 deletions(-)
 create mode 100644 include/linux/rcu_txn_list.h

diff --git a/include/linux/rcu_txn.h b/include/linux/rcu_txn.h
index ee493259bc97..988ad9fa66b7 100644
--- a/include/linux/rcu_txn.h
+++ b/include/linux/rcu_txn.h
@@ -695,7 +695,11 @@ static inline void rcu_txn_init(struct rcu_txn *t, gfp_t gfp)
 	__rcu_txn_excl_claim(t);
 }
 
-/* A local transaction holds at most this many records. */
+/*
+ * The most records a local transaction can hold.  The largest operation of
+ * <linux/rcu_txn_list.h>, a move, records six.  The two spare records let a
+ * caller compose one more edit of two records with it, such as an add.
+ */
 #define RCU_TXN_LOCAL_CAP	8
 
 /* See lib/rcu_txn.c. */
diff --git a/include/linux/rcu_txn_hlist.h b/include/linux/rcu_txn_hlist.h
index 64ab467357c4..710711ea0600 100644
--- a/include/linux/rcu_txn_hlist.h
+++ b/include/linux/rcu_txn_hlist.h
@@ -9,6 +9,8 @@
 
 /*
  * rcu_txn_hlist: an RCU list with a single-pointer head, shaped like hlist.
+ * It is the counterpart of <linux/rcu_txn_list.h> for hash buckets.  Its
+ * head is one pointer, half the size of a sentinel-node head.
  *
  * Its edits are recorded into a transaction of <linux/rcu_txn.h>.  The commit
  * switches all of them with one store, on one bucket or on many.  The edits
@@ -31,7 +33,8 @@
  *
  * Readers walk forward only.  They load pprev only to test
  * rcu_txn_hlist_unhashed().  So each operation has exactly one
- * reader-visible edge: the next slot it re-points.
+ * reader-visible edge: the next slot it re-points.  This is where the hlist
+ * differs from <linux/rcu_txn_list.h>, whose prev is reader-visible.
  *
  * A node in no chain has a NULL pprev, as hlist_unhashed() expects.  This
  * holds for a fresh node after rcu_txn_hlist_node_init().  It also holds for
diff --git a/include/linux/rcu_txn_list.h b/include/linux/rcu_txn_list.h
new file mode 100644
index 000000000000..8934f90020e7
--- /dev/null
+++ b/include/linux/rcu_txn_list.h
@@ -0,0 +1,1001 @@
+/* SPDX-License-Identifier: LGPL-2.1-or-later */
+/*
+ * RCU doubly-linked list whose two directions stay coherent
+ *
+ * Copyright (C) 2026 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
+ */
+#ifndef _LINUX_RCU_TXN_LIST_H
+#define _LINUX_RCU_TXN_LIST_H
+
+/*
+ * rcu_txn_list: a circular doubly-linked list whose forward and backward
+ * chains stay coherent under concurrent RCU readers.  A reader may iterate
+ * in either direction.  It may also turn around in the middle of a walk.
+ * Along its walk, it never sees the new value of one edge and then the old
+ * value of the other.
+ *
+ * Why this is not just <linux/rculist.h>
+ * --------------------------------------
+ * In the classic RCU list, the forward and the backward edge of an update are
+ * two stores.  Between them, a reader sees one direction changed and not the
+ * other.  rcu_txn_list commits the edges of an operation as one RCU
+ * pseudo-transaction (see <linux/rcu_txn.h>).  So the forward and backward
+ * chains switch together.
+ *
+ * The classic RCU list publishes the forward chain.  list_del_rcu() poisons
+ * the prev of the removed entry.  list_bidir_del_rcu() keeps it, so that a
+ * reader can walk backward with list_bidir_prev_rcu().  But between the two
+ * stores, a reader can step forward onto a new node, then onto the next one.
+ * A step backward from there can skip the new node.
+ *
+ * An insertion or a deletion in a doubly-linked list re-points exactly two
+ * edges that readers see, one forward and one backward:
+ *
+ *   insert E between P and N:   P->next: N -> E   and   N->prev: P -> E
+ *   delete E between P and N:   P->next: E -> N   and   N->prev: E -> P
+ *
+ * A move of E from between P and N to between Q and R re-points six edges.
+ * These are the two of the delete, the two of the insert, and the next and
+ * prev of E itself.  A reader standing on E follows the last two.
+ *
+ * Coherence guarantee
+ * -------------------
+ * There are two levels of coherence:
+ *
+ *   - Per-node coherence: the two directions agree.  Each commit takes the
+ *     list from one state to the next.  In each state, for each node a in
+ *     the list, a->next == b implies b->prev == a.  A removed node still
+ *     points at its former neighbours, which no longer point back.  A
+ *     reader's two loads may fall on either side of a commit.  It then
+ *     finds the old value of the first edge and the new value of the
+ *     second, never new then old.  Every operation gives this, to a reader
+ *     whose second load is ordered after its first.
+ *   - Per-walk coherence: a walk in one direction ends at its own head.  It
+ *     visits exactly once each node that stays in the list and does not
+ *     move.  An add, a delete or a replace keeps it.  A move does not: see
+ *     "Moving a node" below.
+ *
+ * "Ordering" in <linux/rcu_txn.h> says what orders the second load after
+ * the first.  For this list:
+ *
+ *   - A reader that steps from the node its previous load returned needs
+ *     nothing more.  This is next then next, or a prev step from that node.
+ *   - A reader that loads both next and prev of one node, or two slots it
+ *     reached independently, loads the first one with
+ *     rcu_txn_list_next_acquire_rcu() or _prev_acquire_rcu().  Or it puts
+ *     smp_rmb() between the two loads.
+ *
+ * As with any RCU structure, the list does not freeze for a long walk.  The
+ * reader may see an operation that commits during its walk.
+ *
+ * A removed node keeps its own next/prev pointing at its former neighbours.
+ * So a reader standing on it can still reach the live list in either
+ * direction.  The live list no longer points back at it.  The caller frees
+ * the node after a grace period, as with list_del_rcu().
+ *
+ * A delete or a replace marks the node it removes as unlinked, in the same
+ * commit.  The mark is bit 1 of the node's next: see RCU_TXN_LIST_DEAD.
+ * rcu_txn_list_unlinked() tests it.  A move does not set it.  An add clears
+ * it.  A NULL next also means unlinked.  So a zeroed node is unlinked.
+ *
+ * Moving a node
+ * -------------
+ * A move switches its six edges in one commit, so it keeps per-node
+ * coherence.  An RCU list cannot give that: a delete then an add are two
+ * updates that readers observe separately.  The move does not wait for a
+ * grace period.  But a reader standing on the moved node follows its new
+ * links.  It may then skip or revisit nodes that did not move (see the
+ * iterators).  The move suits these users:
+ *
+ *   - readers that take the first or last entry, or that reach a node
+ *     through another index, then read its neighbours;
+ *   - walkers that tolerate a skipped or repeated node, like an LRU scan,
+ *     when the node moves within its own list;
+ *   - writers that cannot sleep;
+ *   - moves composed with other edits in one commit.
+ *
+ * Only the move forms can move a node.  The add forms build the links of
+ * their node with plain stores, for a node that no reader can reach yet.
+ *
+ * The node must stay in its list.  A reader standing on it follows its new
+ * next.  In another list, that reader would never reach its own head.  So a
+ * writer cannot move nodes to a private list, such as a dispose list on its
+ * stack, and there is no splice.
+ *
+ * A move can make a walk longer.  A node that moves from behind the reader to
+ * ahead of it is met twice.  A reader standing on a moved node walks the nodes
+ * between its new place and its old one a second time.  So moves during a
+ * walk can keep it from ending, and the walk then holds back grace periods.
+ * Inserts into an RCU list can also make a walk longer, but each one needs a
+ * new node.  A move needs none, and two nodes are enough.  Take H -> A -> B,
+ * with a forward walk on B.  The writer moves a node after each step of the
+ * reader:
+ *
+ *   reader           writer
+ *   on B
+ *                    moves B to the front: H -> B -> A
+ *   steps to A
+ *                    moves A to the front: H -> A -> B
+ *   steps to B
+ *                    moves B to the front: H -> B -> A
+ *   ...
+ *
+ * The walk never reaches H.  A walker that must end in bounded time caps its
+ * steps.  Or its writers keep per-walk coherence, and move a node in three
+ * steps:
+ *
+ *   1. rcu_txn_list_del_rcu()
+ *   2. synchronize_rcu()
+ *   3. rcu_txn_list_add_rcu(), or another add form
+ *
+ * A walk then sees every other node exactly once, and the moved node at most
+ * once.  A reader standing on the deleted node leaves in the old order.
+ * After step 2, no reader can reach the node, as step 3 requires.  So the add
+ * comes after every reader that saw the node at its old place.  The cost: the
+ * writer sleeps for a grace period, and walkers do not find the node
+ * meanwhile.  This sequence can also move a node to another list.  A reader
+ * standing on the node finishes its own list.
+ *
+ * With a second index, such as a hash table, the caller removes the node from
+ * both in one transaction.  It also inserts the node into both in one
+ * transaction.  Readers can reach the node through that index, and an add
+ * form needs a node that no reader can reach.  A reader that finds the node
+ * through the index then also finds it in the list, if it orders its loads:
+ * see "Ordering" in <linux/rcu_txn.h>.
+ *
+ * With a second index, step 1 of the move above removes the node from the
+ * list and from the index.  Step 3 inserts it into both.  Each of these two
+ * steps is one transaction, built with the _prepare forms.  A reader that
+ * already holds the node can test rcu_txn_list_unlinked().
+ *
+ * A transaction must not add a node that one of its earlier edits removed or
+ * moved.  The new node of a replace follows the same rule.  Readers can
+ * still reach such a node.  The record of the earlier edit would also
+ * overwrite the next that the add stores.  After a delete, the node would
+ * end in the list with the unlinked mark.  Only CONFIG_DEBUG_RCU_TXN warns
+ * about it.
+ *
+ * Read side
+ * ---------
+ * Iterate within an RCU read-side critical section.  During a commit, a slot
+ * may hold a tagged proxy.  So read next and prev only through
+ * rcu_txn_list_next_rcu(), rcu_txn_list_prev_rcu() or the iterators below.
+ * For the same reason, the node type is not struct list_head: the
+ * list_*_rcu() accessors do not resolve proxies.  The next of a removed node
+ * also carries the unlinked mark.  The forward accessors clear it.
+ *
+ * Write side
+ * ----------
+ * Writers must be mutually excluded, as with list_add_rcu().  A lock for the
+ * list does it.  Finer locks do too, if a writer holds the lock of every node
+ * whose next or prev its operation reads or writes.  These nodes are:
+ *
+ *   - the node that it adds, removes or moves;
+ *   - the node that it is anchored on;
+ *   - the neighbours of both.
+ *
+ * Each operation has two forms.  An _rcu form runs in a local transaction:
+ * see rcu_txn_init_local().  It allocates nothing, so it cannot fail for want
+ * of memory, even on a teardown path.  A _prepare form records into a
+ * transaction that the caller owns.  Such a transaction may compose several
+ * operations.  The caller allocates its descriptor, or takes one from the
+ * pool.
+ *
+ * The transaction of an operation holds these records:
+ *
+ *   - an add: one forward and one backward edge;
+ *   - a delete or a replace: these two, and the next of the node it removes;
+ *   - a move: six.
+ *
+ * The transaction installs proxies, so it needs a descriptor.  An _rcu form
+ * takes its descriptor from its CPU's pool, with preemption disabled.  The
+ * rules of a local transaction apply to its caller.  It runs in any context
+ * but NMI.  Its caller holds no other local handle in the same context.
+ *
+ * These are caller bugs:
+ *
+ *   - a delete, a replace or a move of an unlinked node;
+ *   - an add or a move anchored on an unlinked node.
+ *
+ * Each one is reported through CHECK_DATA_CORRUPTION() and skipped.  This
+ * also holds when an earlier edit of the same transaction removed the node.
+ * CONFIG_DEBUG_RCU_TXN also warns when the neighbours of a node to delete,
+ * replace or move do not point back to it.
+ *
+ * A writer that excludes the others can walk the list with the same
+ * iterators, outside of an RCU read-side critical section.  It passes them
+ * a lockdep condition for that exclusion, such as lockdep_is_held() of its
+ * lock, as with list_for_each_entry_rcu().  rcu_txn_list_next_check(),
+ * _prev_check(), rcu_txn_list_empty() and rcu_txn_list_unlinked() take one
+ * too.
+ */
+
+#include <linux/bug.h>
+#include <linux/build_bug.h>
+#include <linux/container_of.h>
+#include <linux/rcu_txn.h>
+#include <linux/rcupdate.h>
+
+/*
+ * The list node, embedded in the user's structure.  next and prev hold the
+ * address of a node, or a tagged proxy during a commit.  The next of a removed
+ * node also carries the unlinked mark: see RCU_TXN_LIST_DEAD.  Always read
+ * both through the accessors.
+ *
+ * The alignment keeps bit 1 of the address of a node clear, for that mark.
+ * Some architectures align a pointer on 2 bytes only.
+ */
+struct rcu_txn_list_node {
+	struct rcu_txn_list_node __rcu *next, *prev;
+} __aligned(4);
+
+/* The list head embeds the circular sentinel node. */
+struct rcu_txn_list_head {
+	struct rcu_txn_list_node node;
+};
+
+#define RCU_TXN_LIST_HEAD_INIT(name)					\
+	{ .node = { .next = RCU_INITIALIZER(&(name).node),		\
+		    .prev = RCU_INITIALIZER(&(name).node) } }
+
+#define RCU_TXN_LIST_HEAD(name)						\
+	struct rcu_txn_list_head name = RCU_TXN_LIST_HEAD_INIT(name)
+
+static inline void rcu_txn_list_init(struct rcu_txn_list_head *head)
+{
+	RCU_INIT_POINTER(head->node.next, &head->node);
+	RCU_INIT_POINTER(head->node.prev, &head->node);
+}
+
+/*
+ * Bit 1 of a node's next marks the node as unlinked.  A delete or a replace
+ * sets it, in the commit that removes the node.  The other bits still hold
+ * the address of the next node.  prev never carries the mark.
+ */
+#define RCU_TXN_LIST_DEAD	2UL
+
+/* The mark needs bit 1 of the address of a node to be clear. */
+static_assert(__alignof__(struct rcu_txn_list_node) >= 4);
+
+/*
+ * Initialize a node in no list.  It is unlinked until it is added.  A zeroed
+ * node is unlinked too: see __rcu_txn_list_is_unlinked().
+ */
+#define RCU_TXN_LIST_NODE_INIT						\
+	{ .next = RCU_INITIALIZER((struct rcu_txn_list_node *)RCU_TXN_LIST_DEAD) }
+
+static inline void rcu_txn_list_node_init(struct rcu_txn_list_node *node)
+{
+	RCU_INIT_POINTER(node->next,
+			 (struct rcu_txn_list_node *)RCU_TXN_LIST_DEAD);
+	RCU_INIT_POINTER(node->prev, NULL);
+}
+
+/*
+ * A slot value with bit 0 set is a tagged struct rcu_txn_record * rather than
+ * a node pointer.  Nodes and records are at least pointer-aligned, so bit 0 is
+ * free.
+ */
+#define RCU_TXN_LIST_TAG	1UL
+
+/*
+ * Under a zero tag every plain value would pass for a proxy.  A tag beyond
+ * RCU_TXN_TAG_MASK would overlap the address of a record.
+ */
+static_assert(RCU_TXN_LIST_TAG != 0 &&
+	      (RCU_TXN_LIST_TAG & ~RCU_TXN_TAG_MASK) == 0);
+
+/*
+ * The unlinked mark and the proxy tag are distinct bits.  A proxy is the
+ * address of a record plus the tag.  Records are aligned on
+ * RCU_TXN_RECORD_ALIGN bytes.  So a slot value has bit 1 set only if it
+ * carries the mark.
+ */
+static_assert(!(RCU_TXN_LIST_DEAD & RCU_TXN_LIST_TAG) &&
+	      (RCU_TXN_LIST_DEAD & ~RCU_TXN_TAG_MASK) == 0);
+
+/* Return @v, the value of a next slot, without the unlinked mark. */
+static inline struct rcu_txn_list_node *__rcu_txn_list_unmark(void *v)
+{
+	return (void *)((unsigned long)v & ~RCU_TXN_LIST_DEAD);
+}
+
+/*
+ * Return true if @v, the resolved value of a node's next, is that of an
+ * unlinked node.  It carries the unlinked mark, or it is NULL.  The next of a
+ * linked node is never NULL.  So a zeroed node, which carries no mark, is
+ * unlinked as well.
+ */
+static inline bool __rcu_txn_list_is_unlinked(const void *v)
+{
+	return !v || ((unsigned long)v & RCU_TXN_LIST_DEAD);
+}
+
+/*
+ * Read a link slot on the write side, as the transaction will leave it.
+ * Every _prepare below reads its neighbour links through this function, not
+ * through ->next / ->prev.  This lets edits compose on one list (see
+ * rcu_txn_list_add_after_prepare()).  Readers use rcu_txn_list_next_rcu() /
+ * _prev_rcu() instead.
+ *
+ * Return the pending write of @txn to @slot if it recorded one, else the
+ * committed value of the slot.  Return it without the unlinked mark: see
+ * rcu_txn_list_pending_unlinked() for the mark.  This is a typed wrapper over
+ * rcu_txn_load().
+ */
+static inline struct rcu_txn_list_node *
+rcu_txn_list_pending(struct rcu_txn *txn, struct rcu_txn_list_node __rcu **slot)
+{
+	return __rcu_txn_list_unmark(rcu_txn_load(txn, rcu_txn_slot(slot),
+						  RCU_TXN_LIST_TAG));
+}
+
+/*
+ * Finish a forward step.  @v is the value loaded from @slot, the next of a
+ * node.  The usual value is a plain node pointer: one test finds it.
+ * Otherwise resolve @v if it is a proxy, then clear the unlinked mark.  The
+ * target of a proxy can carry the mark too.
+ */
+static inline struct rcu_txn_list_node *
+__rcu_txn_list_next_resolve(struct rcu_txn_list_node __rcu **slot, void *v)
+{
+	if (likely(!((unsigned long)v &
+		     (RCU_TXN_LIST_TAG | RCU_TXN_LIST_DEAD))))
+		return v;
+	/* Rare: a proxy, or the next of a removed node. */
+	v = rcu_txn_resolve(rcu_txn_slot(slot), v, RCU_TXN_LIST_TAG);
+	return __rcu_txn_list_unmark(v);
+}
+
+/*
+ * Step forward or backward.  Call within an RCU read-side critical section,
+ * or where the lockdep condition @c holds.
+ */
+#define rcu_txn_list_next_check(node, c)				\
+({									\
+	struct rcu_txn_list_node __rcu **__rcu_txn_n = &(node)->next;	\
+									\
+	__rcu_txn_list_next_resolve(__rcu_txn_n,			\
+			rcu_dereference_check(*__rcu_txn_n, c));	\
+})
+
+#define rcu_txn_list_prev_check(node, c)				\
+	rcu_txn_dereference_check((node)->prev, RCU_TXN_LIST_TAG, c)
+
+/* Step forward or backward, within an RCU read-side critical section. */
+static inline struct rcu_txn_list_node *
+rcu_txn_list_next_rcu(struct rcu_txn_list_node *node)
+{
+	return rcu_txn_list_next_check(node, 0);
+}
+
+static inline struct rcu_txn_list_node *
+rcu_txn_list_prev_rcu(struct rcu_txn_list_node *node)
+{
+	return rcu_txn_dereference(node->prev, RCU_TXN_LIST_TAG);
+}
+
+/*
+ * Step forward or backward with a load-acquire, within an RCU read-side
+ * critical section.  A reader that loads both links of one node uses one of
+ * these for its first load.  See rcu_txn_dereference_acquire().
+ */
+static inline struct rcu_txn_list_node *
+rcu_txn_list_next_acquire_rcu(struct rcu_txn_list_node *node)
+{
+	void *v;
+
+	RCU_LOCKDEP_WARN(!rcu_read_lock_held(),
+			 "suspicious load-acquire of an rcu_txn_list next");
+	/* Order the reader's later loads after this one. */
+	v = unrcu_pointer(smp_load_acquire(&node->next));
+	return __rcu_txn_list_next_resolve(&node->next, v);
+}
+
+static inline struct rcu_txn_list_node *
+rcu_txn_list_prev_acquire_rcu(struct rcu_txn_list_node *node)
+{
+	return rcu_txn_dereference_acquire(node->prev, RCU_TXN_LIST_TAG);
+}
+
+/*
+ * Return true if the list is empty.  Call within an RCU read-side critical
+ * section, or where @cond holds.  @cond is an optional lockdep condition.
+ *
+ * Unlike list_empty(), this may have to resolve a proxy.  That reads the
+ * descriptor of a commit in flight: see "Readers and reclaim" in
+ * <linux/rcu_txn.h>.  A writer that excludes the others finds no proxy.  It
+ * passes a lockdep condition for that exclusion as @cond.
+ */
+#define rcu_txn_list_empty(head, cond...)				\
+	(&(head)->node ==						\
+	 rcu_txn_list_next_check(&(head)->node, __rcu_txn_cond(cond)))
+
+/**
+ * rcu_txn_list_unlinked() - test whether a node is unlinked
+ * @node: the node
+ * @cond: optional lockdep condition
+ *
+ * A node is unlinked after rcu_txn_list_node_init().  So is a zeroed node,
+ * whose next is NULL.  A node is unlinked again from the commit of the delete
+ * or of the replace that removes it.  An add links it.  A move keeps it
+ * linked.
+ *
+ * A reader that finds a node linked may follow the links of the node, within
+ * the same RCU read-side critical section.  Each node it reaches was in the
+ * list at some time during that section.  The reader does not have to order
+ * its loads for this.
+ *
+ * This test has no load-acquire form.  Take a reader that tests a node, then
+ * loads a slot of another node, such as a bucket of a second index.  The
+ * second load is not ordered after the test.  A reader that relies on this
+ * order puts smp_rmb() between the two: see "Ordering" in
+ * <linux/rcu_txn.h>.
+ *
+ * Context: RCU read-side critical section, or a writer that excludes the
+ * others and passes a lockdep condition for that exclusion as @cond.
+ * Return: true if @node is unlinked.
+ */
+#define rcu_txn_list_unlinked(node, cond...)				\
+	__rcu_txn_list_is_unlinked(rcu_txn_dereference_check((node)->next, \
+			RCU_TXN_LIST_TAG, __rcu_txn_cond(cond)))
+
+/**
+ * rcu_txn_list_pending_unlinked() - test whether a transaction leaves a node
+ *                                   unlinked
+ * @txn: the transaction
+ * @node: the node
+ *
+ * This is rcu_txn_list_unlinked() for the write side.  It sees a delete or a
+ * replace that @txn has recorded and not yet committed.
+ *
+ * Context: The caller excludes other writers of the list.
+ * Return: true if @node is unlinked, or if @txn removes it.
+ */
+static inline bool rcu_txn_list_pending_unlinked(struct rcu_txn *txn,
+						 struct rcu_txn_list_node *node)
+{
+	return __rcu_txn_list_is_unlinked(rcu_txn_load(txn,
+						       rcu_txn_slot(&node->next),
+						       RCU_TXN_LIST_TAG));
+}
+
+/*
+ * Return true if @txn leaves @node linked.  @what names the operation that
+ * needs it.
+ *
+ * An unlinked @node is a caller bug.  Report it through
+ * CHECK_DATA_CORRUPTION(), in every build.  That is a BUG with
+ * CONFIG_BUG_ON_DATA_CORRUPTION, else a warning.  Return false then: the
+ * caller must skip its edit.
+ *
+ * Once a record of @txn has failed, return false without a report, for any
+ * @node.  The later records of @txn are dropped anyway: see __rcu_txn_oom().
+ * And a node whose add was dropped still reads as unlinked.  A report would
+ * blame the caller for the OOM.
+ */
+static inline bool __rcu_txn_list_pending_linked(struct rcu_txn *txn,
+						 struct rcu_txn_list_node *node,
+						 const char *what)
+{
+	if (unlikely(__rcu_txn_oom(txn)))
+		return false;
+	if (CHECK_DATA_CORRUPTION(rcu_txn_list_pending_unlinked(txn, node),
+				  NULL,
+				  "rcu_txn_list: %s: node %p is not in a list\n",
+				  what, node))
+		return false;
+	return true;
+}
+
+/*
+ * Record the unlinked mark in the next of @elem, which @txn removes.  @next
+ * is the pending next of @elem.  A reader standing on @elem still steps to
+ * @next.
+ */
+static inline void __rcu_txn_list_record_dead(struct rcu_txn *txn,
+					      struct rcu_txn_list_node *elem,
+					      struct rcu_txn_list_node *next)
+{
+	void *dead = (void *)((unsigned long)next | RCU_TXN_LIST_DEAD);
+
+	rcu_txn_record_chain(txn, rcu_txn_slot(&elem->next), next, dead,
+			     RCU_TXN_LIST_TAG);
+}
+
+/*
+ * CONFIG_DEBUG_RCU_TXN: warn if @elem is not linked between @prev and @next.
+ * The check reads the pending links, with rcu_txn_list_pending().  It finds a
+ * node that is not in the list and carries no unlinked mark.  The warning
+ * does not stop the operation.
+ */
+static inline void
+__rcu_txn_list_check_linked(struct rcu_txn *txn, struct rcu_txn_list_node *elem,
+			    struct rcu_txn_list_node *prev,
+			    struct rcu_txn_list_node *next)
+{
+	if (!IS_ENABLED(CONFIG_DEBUG_RCU_TXN))
+		return;
+	RCU_TXN_WARN_ON(rcu_txn_list_pending(txn, &prev->next) != elem ||
+			rcu_txn_list_pending(txn, &next->prev) != elem);
+}
+
+/*
+ * CONFIG_DEBUG_RCU_TXN: warn if @txn already holds a record on the next of
+ * @new, a node that an add or a replace inserts.  An earlier edit of @txn
+ * then removed or moved @new: see "Moving a node" at the top of this file.
+ * The warning does not stop the operation.
+ */
+static inline void __rcu_txn_list_check_new(struct rcu_txn *txn,
+					    struct rcu_txn_list_node *new)
+{
+	if (!IS_ENABLED(CONFIG_DEBUG_RCU_TXN))
+		return;
+	RCU_TXN_WARN_ON(__rcu_txn_scan(txn, rcu_txn_slot(&new->next)));
+}
+
+/*
+ * Build the links of @new, which @txn inserts between @prev and @next.  No
+ * reader can reach @new before the commit, so plain stores do.  The install
+ * store-release of the commit orders them.
+ *
+ * Build them only once the records of the insertion are made.  A record
+ * fails once the transaction is in the OOM state: see "Allocation" in
+ * <linux/rcu_txn.h>.  @new then keeps the links it had, and still reads as
+ * unlinked.  A later delete of it is reported and skipped.  With built
+ * links, that delete would re-point the neighbours they name.
+ */
+static inline void __rcu_txn_list_build_new(struct rcu_txn *txn,
+					    struct rcu_txn_list_node *new,
+					    struct rcu_txn_list_node *prev,
+					    struct rcu_txn_list_node *next)
+{
+	if (unlikely(__rcu_txn_oom(txn)))
+		return;
+	RCU_INIT_POINTER(new->prev, prev);
+	RCU_INIT_POINTER(new->next, next);
+}
+
+/**
+ * rcu_txn_list_add_after_prepare() - record the insertion of a node after
+ *                                    another
+ * @txn: the transaction
+ * @new: the node to insert
+ * @pos: the node to insert it after
+ *
+ * Record the two edges of the insertion into the transaction of the caller.
+ * This does not commit.  The caller owns the transaction, from init to
+ * commit.  It may add other records to it, also for other structures.  For
+ * instance, it can publish a node into a tree and add it to this list in one
+ * commit.
+ *
+ * Several _prepare calls may share a transaction, even when they edit
+ * neighbouring nodes.  Each reads its neighbour links through
+ * rcu_txn_list_pending(), so it sees the pending edits of the transaction.
+ * Each records through rcu_txn_record_chain(), so a second write to a slot
+ * chains onto the first.
+ *
+ * Example: delete E1 and E2 from P -> E1 -> E2 -> N in one transaction.  A
+ * record is written {slot: old -> new}.
+ *
+ *   - del(E1) records {P->next: E1 -> E2} and {E2->prev: E1 -> P}.
+ *   - del(E2) reads E2->prev.  It gets the pending P, not the committed E1.
+ *     It finds P->next already recorded and chains {P->next: E1 -> N}.
+ *   - del(E2) also records {N->prev: E2 -> P}.
+ *   - Each del also records the unlinked mark in the next of its node.
+ *
+ * P and N end up linked, and both deleted nodes are unlinked.
+ *
+ * The caller must follow two rules:
+ *
+ *   - Look up the nodes before editing.  A walk with the _rcu accessors sees
+ *     the committed list, not the pending one.  A caller that walks and edits
+ *     in the same transaction may find a node that its own earlier edit has
+ *     already unlinked or moved.
+ *
+ *   - Do not call rcu_txn_declare_disjoint() on a transaction that composes
+ *     edits.  It turns off both mechanisms above.  In the example, del(E2)
+ *     would read the committed E1.  It would record {E1->next: E2 -> N} and
+ *     {N->prev: E2 -> E1}, and the commit would link P and N to deleted
+ *     nodes.  Only CONFIG_DEBUG_RCU_TXN reports it, first at the load of
+ *     E2->prev.  The _rcu forms below declare disjoint because each carries
+ *     a single operation.
+ */
+static inline void rcu_txn_list_add_after_prepare(struct rcu_txn *txn,
+						  struct rcu_txn_list_node *new,
+						  struct rcu_txn_list_node *pos)
+{
+	struct rcu_txn_list_node *next;
+
+	if (!__rcu_txn_list_pending_linked(txn, pos, "add_after"))
+		return;
+	next = rcu_txn_list_pending(txn, &pos->next);
+
+	__rcu_txn_list_check_new(txn, new);
+
+	/* pos->next: next -> new ; next->prev: pos -> new */
+	rcu_txn_record_chain(txn, rcu_txn_slot(&pos->next), next, new,
+			     RCU_TXN_LIST_TAG);
+	rcu_txn_record_chain(txn, rcu_txn_slot(&next->prev), pos, new,
+			     RCU_TXN_LIST_TAG);
+	__rcu_txn_list_build_new(txn, new, pos, next);
+}
+
+/**
+ * rcu_txn_list_add_before_prepare() - record the insertion of a node before
+ *                                     another
+ * @txn: the transaction
+ * @new: the node to insert
+ * @pos: the node to insert it before
+ *
+ * See rcu_txn_list_add_after_prepare().
+ */
+static inline void
+rcu_txn_list_add_before_prepare(struct rcu_txn *txn,
+				struct rcu_txn_list_node *new,
+				struct rcu_txn_list_node *pos)
+{
+	struct rcu_txn_list_node *prev;
+
+	if (!__rcu_txn_list_pending_linked(txn, pos, "add_before"))
+		return;
+	prev = rcu_txn_list_pending(txn, &pos->prev);
+
+	__rcu_txn_list_check_new(txn, new);
+
+	/* prev->next: pos -> new ; pos->prev: prev -> new */
+	rcu_txn_record_chain(txn, rcu_txn_slot(&prev->next), pos, new,
+			     RCU_TXN_LIST_TAG);
+	rcu_txn_record_chain(txn, rcu_txn_slot(&pos->prev), prev, new,
+			     RCU_TXN_LIST_TAG);
+	__rcu_txn_list_build_new(txn, new, prev, pos);
+}
+
+/**
+ * rcu_txn_list_del_prepare() - record the unlink of a node
+ * @txn: the transaction
+ * @elem: the node to unlink
+ *
+ * See rcu_txn_list_add_after_prepare().  The next/prev of @elem keep pointing
+ * to its neighbours, so a reader standing on @elem can still leave in either
+ * direction.  The next of @elem also takes the unlinked mark: see
+ * rcu_txn_list_unlinked().  The caller frees @elem a grace period after the
+ * commit.
+ */
+static inline void rcu_txn_list_del_prepare(struct rcu_txn *txn,
+					    struct rcu_txn_list_node *elem)
+{
+	struct rcu_txn_list_node *prev, *next;
+
+	if (!__rcu_txn_list_pending_linked(txn, elem, "del"))
+		return;
+	prev = rcu_txn_list_pending(txn, &elem->prev);
+	next = rcu_txn_list_pending(txn, &elem->next);
+
+	__rcu_txn_list_check_linked(txn, elem, prev, next);
+	/* prev->next: elem -> next ; next->prev: elem -> prev */
+	rcu_txn_record_chain(txn, rcu_txn_slot(&prev->next), elem, next,
+			     RCU_TXN_LIST_TAG);
+	rcu_txn_record_chain(txn, rcu_txn_slot(&next->prev), elem, prev,
+			     RCU_TXN_LIST_TAG);
+	__rcu_txn_list_record_dead(txn, elem, next);
+}
+
+/**
+ * rcu_txn_list_replace_prepare() - record the replacement of a node
+ * @txn: the transaction
+ * @old: the node to replace
+ * @new: the node that replaces it
+ *
+ * See rcu_txn_list_add_after_prepare().  @new takes @old's neighbours, and
+ * @old keeps its own next/prev for readers standing on it.  @old takes the
+ * unlinked mark, as for rcu_txn_list_del_prepare().
+ */
+static inline void rcu_txn_list_replace_prepare(struct rcu_txn *txn,
+						struct rcu_txn_list_node *old,
+						struct rcu_txn_list_node *new)
+{
+	struct rcu_txn_list_node *prev, *next;
+
+	if (!__rcu_txn_list_pending_linked(txn, old, "replace"))
+		return;
+	prev = rcu_txn_list_pending(txn, &old->prev);
+	next = rcu_txn_list_pending(txn, &old->next);
+
+	__rcu_txn_list_check_linked(txn, old, prev, next);
+	__rcu_txn_list_check_new(txn, new);
+
+	/* prev->next: old -> new ; next->prev: old -> new */
+	rcu_txn_record_chain(txn, rcu_txn_slot(&prev->next), old, new,
+			     RCU_TXN_LIST_TAG);
+	rcu_txn_record_chain(txn, rcu_txn_slot(&next->prev), old, new,
+			     RCU_TXN_LIST_TAG);
+	__rcu_txn_list_record_dead(txn, old, next);
+	__rcu_txn_list_build_new(txn, new, prev, next);
+}
+
+/**
+ * rcu_txn_list_move_after_prepare() - record the move of a node after another
+ * @txn: the transaction
+ * @elem: the node to move, a node of the list
+ * @pos: the node to move it after
+ *
+ * Record the six edges of the move.  See "Moving a node" at the top of this
+ * file for what readers see of a move, and for the other way to move a node.
+ * See rcu_txn_list_add_after_prepare() for how _prepare calls compose.
+ *
+ * If @elem already follows @pos, nothing is recorded.  @pos must not be
+ * @elem.  @pos must be in the same list as @elem.
+ */
+static inline void
+rcu_txn_list_move_after_prepare(struct rcu_txn *txn,
+				struct rcu_txn_list_node *elem,
+				struct rcu_txn_list_node *pos)
+{
+	struct rcu_txn_list_node *prev, *next, *succ;
+
+	if (!__rcu_txn_list_pending_linked(txn, elem, "move") ||
+	    !__rcu_txn_list_pending_linked(txn, pos, "move_after"))
+		return;
+	prev = rcu_txn_list_pending(txn, &elem->prev);
+	next = rcu_txn_list_pending(txn, &elem->next);
+
+	__rcu_txn_list_check_linked(txn, elem, prev, next);
+	if (WARN_ON_ONCE(pos == elem) || pos == prev)
+		return;
+	succ = rcu_txn_list_pending(txn, &pos->next);
+
+	/* prev->next: elem -> next ; next->prev: elem -> prev */
+	rcu_txn_record_chain(txn, rcu_txn_slot(&prev->next), elem, next,
+			     RCU_TXN_LIST_TAG);
+	rcu_txn_record_chain(txn, rcu_txn_slot(&next->prev), elem, prev,
+			     RCU_TXN_LIST_TAG);
+	/* pos->next: succ -> elem ; succ->prev: pos -> elem */
+	rcu_txn_record_chain(txn, rcu_txn_slot(&pos->next), succ, elem,
+			     RCU_TXN_LIST_TAG);
+	rcu_txn_record_chain(txn, rcu_txn_slot(&succ->prev), pos, elem,
+			     RCU_TXN_LIST_TAG);
+	/* elem->next: next -> succ ; elem->prev: prev -> pos */
+	rcu_txn_record_chain(txn, rcu_txn_slot(&elem->next), next, succ,
+			     RCU_TXN_LIST_TAG);
+	rcu_txn_record_chain(txn, rcu_txn_slot(&elem->prev), prev, pos,
+			     RCU_TXN_LIST_TAG);
+}
+
+/**
+ * rcu_txn_list_move_before_prepare() - record the move of a node before
+ *                                      another
+ * @txn: the transaction
+ * @elem: the node to move, a node of the list
+ * @pos: the node to move it before
+ *
+ * See rcu_txn_list_move_after_prepare().
+ */
+static inline void
+rcu_txn_list_move_before_prepare(struct rcu_txn *txn,
+				 struct rcu_txn_list_node *elem,
+				 struct rcu_txn_list_node *pos)
+{
+	struct rcu_txn_list_node *prev;
+
+	if (!__rcu_txn_list_pending_linked(txn, pos, "move_before"))
+		return;
+	prev = rcu_txn_list_pending(txn, &pos->prev);
+
+	if (WARN_ON_ONCE(pos == elem) || prev == elem)
+		return;
+	rcu_txn_list_move_after_prepare(txn, elem, prev);
+}
+
+/*
+ * The _rcu forms run one operation each, in a local transaction of their own:
+ * see "Write side" at the top of this file.  The caller frees a removed or
+ * replaced node after a grace period.
+ *
+ * An _rcu form skips its operation if it finds no descriptor.  Only a bug
+ * causes this: a call in NMI, or a CPU whose whole pool of descriptors is
+ * held by open local transactions.  rcu_txn_init_local() then warns once.
+ * The skip itself is reported through
+ * CHECK_DATA_CORRUPTION().  That is a BUG with CONFIG_BUG_ON_DATA_CORRUPTION,
+ * else a warning each time.  The list is left unchanged.
+ *
+ * Do not call an _rcu form on a list while another transaction holds records
+ * on that list.  The _rcu form does not see these records, and the commit of
+ * that transaction would then overwrite its change.
+ */
+
+/* A move, the largest operation, fits a local transaction. */
+static_assert(RCU_TXN_LOCAL_CAP >= 6);
+
+/* Start the transaction of a single operation: its slots are distinct. */
+static inline void __rcu_txn_list_init_one(struct rcu_txn *txn)
+{
+	rcu_txn_init_local(txn);
+	rcu_txn_declare_disjoint(txn);
+}
+
+/*
+ * Commit the transaction of a single operation.  The commit fails only if
+ * rcu_txn_init_local() found no descriptor: see above.  It then publishes
+ * nothing.  Report it through CHECK_DATA_CORRUPTION().
+ */
+static inline void __rcu_txn_list_commit_one(struct rcu_txn *txn)
+{
+	int ret = rcu_txn_commit(txn);
+
+	if (CHECK_DATA_CORRUPTION(ret, NULL,
+				  "rcu_txn_list: single operation not done (%d)\n",
+				  ret))
+		return;
+}
+
+static inline void rcu_txn_list_add_after_rcu(struct rcu_txn_list_node *new,
+					      struct rcu_txn_list_node *pos)
+{
+	struct rcu_txn txn;
+
+	__rcu_txn_list_init_one(&txn);
+	rcu_txn_list_add_after_prepare(&txn, new, pos);
+	__rcu_txn_list_commit_one(&txn);
+}
+
+static inline void rcu_txn_list_add_before_rcu(struct rcu_txn_list_node *new,
+					       struct rcu_txn_list_node *pos)
+{
+	struct rcu_txn txn;
+
+	__rcu_txn_list_init_one(&txn);
+	rcu_txn_list_add_before_prepare(&txn, new, pos);
+	__rcu_txn_list_commit_one(&txn);
+}
+
+/* Add @new at the head of the list (just after @head). */
+static inline void rcu_txn_list_add_rcu(struct rcu_txn_list_node *new,
+					struct rcu_txn_list_head *head)
+{
+	rcu_txn_list_add_after_rcu(new, &head->node);
+}
+
+/* Add @new at the tail of the list (just before @head). */
+static inline void rcu_txn_list_add_tail_rcu(struct rcu_txn_list_node *new,
+					     struct rcu_txn_list_head *head)
+{
+	rcu_txn_list_add_before_rcu(new, &head->node);
+}
+
+static inline void rcu_txn_list_del_rcu(struct rcu_txn_list_node *elem)
+{
+	struct rcu_txn txn;
+
+	__rcu_txn_list_init_one(&txn);
+	rcu_txn_list_del_prepare(&txn, elem);
+	__rcu_txn_list_commit_one(&txn);
+}
+
+static inline void rcu_txn_list_replace_rcu(struct rcu_txn_list_node *old,
+					    struct rcu_txn_list_node *new)
+{
+	struct rcu_txn txn;
+
+	__rcu_txn_list_init_one(&txn);
+	rcu_txn_list_replace_prepare(&txn, old, new);
+	__rcu_txn_list_commit_one(&txn);
+}
+
+/*
+ * Move @elem after or before @pos.  @pos must be in the same list as @elem:
+ * see rcu_txn_list_move_after_prepare().
+ */
+static inline void rcu_txn_list_move_after_rcu(struct rcu_txn_list_node *elem,
+					       struct rcu_txn_list_node *pos)
+{
+	struct rcu_txn txn;
+
+	__rcu_txn_list_init_one(&txn);
+	rcu_txn_list_move_after_prepare(&txn, elem, pos);
+	__rcu_txn_list_commit_one(&txn);
+}
+
+static inline void rcu_txn_list_move_before_rcu(struct rcu_txn_list_node *elem,
+						struct rcu_txn_list_node *pos)
+{
+	struct rcu_txn txn;
+
+	__rcu_txn_list_init_one(&txn);
+	rcu_txn_list_move_before_prepare(&txn, elem, pos);
+	__rcu_txn_list_commit_one(&txn);
+}
+
+/*
+ * Move @elem to the head of its list (just after @head), or to its tail (just
+ * before @head).  Unlike list_move(), @head must be the list @elem is in: see
+ * rcu_txn_list_move_after_prepare().
+ */
+static inline void rcu_txn_list_move_rcu(struct rcu_txn_list_node *elem,
+					 struct rcu_txn_list_head *head)
+{
+	rcu_txn_list_move_after_rcu(elem, &head->node);
+}
+
+static inline void rcu_txn_list_move_tail_rcu(struct rcu_txn_list_node *elem,
+					      struct rcu_txn_list_head *head)
+{
+	rcu_txn_list_move_before_rcu(elem, &head->node);
+}
+
+#define rcu_txn_list_entry(ptr, type, member)				\
+	container_of(ptr, type, member)
+
+/*
+ * Return the first or the last entry, or NULL if the list is empty.  Call
+ * within an RCU read-side critical section.  As with list_first_or_null_rcu(),
+ * a reader cannot test for an empty list first: the list may change between
+ * the test and the load.
+ */
+#define rcu_txn_list_first_or_null_rcu(head, type, member)		\
+	__rcu_txn_list_entry_or_null(head,				\
+		rcu_txn_list_next_rcu(&(head)->node), type, member)
+
+#define rcu_txn_list_last_or_null_rcu(head, type, member)		\
+	__rcu_txn_list_entry_or_null(head,				\
+		rcu_txn_list_prev_rcu(&(head)->node), type, member)
+
+#define __rcu_txn_list_entry_or_null(head, ptr, type, member)		\
+({									\
+	struct rcu_txn_list_node *__node = (ptr);			\
+									\
+	__node != &(head)->node ?					\
+		rcu_txn_list_entry(__node, type, member) : NULL;	\
+})
+
+/*
+ * Iterate over the list.  Call within an RCU read-side critical section, or
+ * where @cond holds.  @cond is an optional lockdep condition.
+ *
+ * A reader standing on a node that moves follows its new links.  Take a
+ * forward walk of H -> A -> B -> C, where H is the head:
+ *
+ *   - A reader on A when A moves after C steps to H.  Its walk ends there.
+ *     It never sees B or C.
+ *   - A reader on C when C moves to the front steps to A.  It walks A and B
+ *     again, then ends at H.
+ *
+ * Repeated moves can keep a walk from ending.  See "Moving a node" at the top
+ * of this file for the walks that tolerate moves, and for a way to move a node
+ * without this effect.
+ */
+#define rcu_txn_list_for_each_rcu(pos, head, cond...)			\
+	for (pos = rcu_txn_list_next_check(&(head)->node,		\
+					   __rcu_txn_cond(cond));	\
+	     pos != &(head)->node;					\
+	     pos = rcu_txn_list_next_check(pos, __rcu_txn_cond(cond)))
+
+#define rcu_txn_list_for_each_reverse_rcu(pos, head, cond...)		\
+	for (pos = rcu_txn_list_prev_check(&(head)->node,		\
+					   __rcu_txn_cond(cond));	\
+	     pos != &(head)->node;					\
+	     pos = rcu_txn_list_prev_check(pos, __rcu_txn_cond(cond)))
+
+#define rcu_txn_list_for_each_entry_rcu(pos, head, member, cond...)	\
+	for (pos = rcu_txn_list_entry(					\
+			rcu_txn_list_next_check(&(head)->node,		\
+						__rcu_txn_cond(cond)),	\
+			typeof(*(pos)), member);			\
+	     &(pos)->member != &(head)->node;				\
+	     pos = rcu_txn_list_entry(					\
+			rcu_txn_list_next_check(&(pos)->member,		\
+						__rcu_txn_cond(cond)),	\
+			typeof(*(pos)), member))
+
+#define rcu_txn_list_for_each_entry_reverse_rcu(pos, head, member, cond...) \
+	for (pos = rcu_txn_list_entry(					\
+			rcu_txn_list_prev_check(&(head)->node,		\
+						__rcu_txn_cond(cond)),	\
+			typeof(*(pos)), member);			\
+	     &(pos)->member != &(head)->node;				\
+	     pos = rcu_txn_list_entry(					\
+			rcu_txn_list_prev_check(&(pos)->member,		\
+						__rcu_txn_cond(cond)),	\
+			typeof(*(pos)), member))
+
+#endif /* _LINUX_RCU_TXN_LIST_H */
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 79cc5a2b7025..042216c4236a 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -2905,8 +2905,8 @@ config DEBUG_RCU_TXN
 	  pairwise scan of the records to every commit of two records or
 	  more.  On a handle declared disjoint, it also scans the records at
 	  every load and record_chain.  It counts the open local handles of
-	  each context on each CPU.  The edits of rcu_txn_hlist add checks of
-	  their own nodes.
+	  each context on each CPU.  The edits of rcu_txn_hlist and
+	  rcu_txn_list add checks of their own nodes.
 
 	  Say N unless you are debugging a user of RCU pseudo-transactions.
 
@@ -2918,10 +2918,10 @@ config RCU_TXN_KUNIT_TEST
 	help
 	  This builds the KUnit test suite of the single-writer RCU
 	  pseudo-transactions defined in include/linux/rcu_txn.h, and of
-	  rcu_txn_hlist.  It tests the commit of a transaction as readers
-	  observe it, and the lifecycle of a transaction handle, including the
-	  use of a consumed handle.  Its slow cases run readers and writers on
-	  several CPUs.
+	  rcu_txn_hlist and rcu_txn_list.  It tests the commit of a transaction
+	  as readers observe it, and the lifecycle of a transaction handle,
+	  including the use of a consumed handle.  Its slow cases run readers
+	  and writers on several CPUs.
 
 	  If unsure, say N.
 
diff --git a/lib/tests/rcu_txn_kunit.c b/lib/tests/rcu_txn_kunit.c
index b51477885e42..d2fc006ac5b0 100644
--- a/lib/tests/rcu_txn_kunit.c
+++ b/lib/tests/rcu_txn_kunit.c
@@ -21,6 +21,7 @@
 #include <linux/panic.h>
 #include <linux/rcu_txn.h>
 #include <linux/rcu_txn_hlist.h>
+#include <linux/rcu_txn_list.h>
 #include <linux/rcupdate.h>
 #include <linux/sched.h>
 #include <linux/sched/clock.h>
@@ -1543,6 +1544,1064 @@ static void rcu_txn_test_hlist_ghost_anchor(struct kunit *test)
 	KUNIT_EXPECT_TRUE(test, rcu_txn_hlist_unhashed(n9, true));
 }
 
+/*
+ * <linux/rcu_txn_list.h>
+ */
+
+struct ln {
+	struct rcu_txn_list_node node;
+	int key;
+};
+
+/* Freed with the test: a removed node stays valid for any reader. */
+static struct rcu_txn_list_node *ln_new(struct kunit *test, int key)
+{
+	struct ln *n = kunit_kzalloc(test, sizeof(*n), GFP_KERNEL);
+
+	KUNIT_ASSERT_NOT_NULL(test, n);
+	n->key = key;
+	return &n->node;
+}
+
+/* Build the list @keys by appending. */
+static void list_build(struct kunit *test, struct rcu_txn_list_head *head,
+		       const int *keys, int nr)
+{
+	int i;
+
+	for (i = 0; i < nr; i++)
+		rcu_txn_list_add_tail_rcu(ln_new(test, keys[i]), head);
+}
+
+/* The test is the list's only writer, and owns every node until it ends. */
+static struct rcu_txn_list_node *list_find(struct rcu_txn_list_head *head,
+					   int key)
+{
+	struct ln *n;
+
+	rcu_txn_list_for_each_entry_rcu(n, head, node, true)
+		if (n->key == key)
+			return &n->node;
+	return NULL;
+}
+
+/*
+ * Check that the forward walk gives @want and the backward walk its mirror.
+ * Check that next and prev are mutual inverses at every edge of the ring,
+ * sentinel included.
+ */
+static void list_expect(struct kunit *test, struct rcu_txn_list_head *head,
+			const int *want, int nr)
+{
+	struct rcu_txn_list_node *p, *q;
+	struct ln *n;
+	int i = 0;
+
+	rcu_txn_list_for_each_entry_rcu(n, head, node, true) {
+		if (i < nr)
+			KUNIT_EXPECT_EQ(test, n->key, want[i]);
+		i++;
+	}
+	KUNIT_EXPECT_EQ(test, i, nr);
+	rcu_txn_list_for_each_entry_reverse_rcu(n, head, node, true) {
+		i--;
+		if (i >= 0)
+			KUNIT_EXPECT_EQ(test, n->key, want[i]);
+	}
+	KUNIT_EXPECT_EQ(test, i, 0);
+	p = &head->node;
+	do {
+		q = rcu_txn_list_next_check(p, true);
+		KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(q, true), p);
+		p = q;
+	} while (p != &head->node);
+}
+
+/* The value that the next of a removed node holds, when @next follows it. */
+static void *list_dead(struct rcu_txn_list_node *next)
+{
+	return (void *)((unsigned long)next | RCU_TXN_LIST_DEAD);
+}
+
+/*
+ * Walk forward from @from to the head, as a reader standing on @from does.
+ * Check that the walk gives @want.  @from may be a removed node.  No step may
+ * return a pointer that carries the proxy tag or the unlinked mark.
+ */
+static void list_expect_from(struct kunit *test, struct rcu_txn_list_head *head,
+			     struct rcu_txn_list_node *from, const int *want,
+			     int nr)
+{
+	struct rcu_txn_list_node *p = from;
+	int i;
+
+	for (i = 0; i <= nr; i++) {
+		p = rcu_txn_list_next_check(p, true);
+		KUNIT_ASSERT_EQ(test, (unsigned long)p &
+				(RCU_TXN_LIST_TAG | RCU_TXN_LIST_DEAD), 0);
+		if (p == &head->node)
+			break;
+		if (i < nr)
+			KUNIT_EXPECT_EQ(test,
+					container_of(p, struct ln, node)->key,
+					want[i]);
+	}
+	KUNIT_EXPECT_EQ(test, i, nr);
+}
+
+/* Step forward with a load-acquire, as a reader does. */
+static struct rcu_txn_list_node *
+list_next_acquire(struct rcu_txn_list_node *node)
+{
+	struct rcu_txn_list_node *next;
+
+	rcu_read_lock();
+	next = rcu_txn_list_next_acquire_rcu(node);
+	rcu_read_unlock();
+	return next;
+}
+
+/* Test the unlinked mark of @node, as a reader does. */
+static bool list_unlinked_rcu(struct rcu_txn_list_node *node)
+{
+	bool unlinked;
+
+	rcu_read_lock();
+	unlinked = rcu_txn_list_unlinked(node);
+	rcu_read_unlock();
+	return unlinked;
+}
+
+static void rcu_txn_test_list_add(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	RCU_TXN_LIST_HEAD(tail);
+	static const int at_head[] = { 3, 2, 1 };
+	static const int keys[] = { 1, 2, 3 };
+	static const int middle[] = { 1, 8, 2, 9, 3 };
+	int i;
+
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_empty(&head, true));
+	list_expect(test, &head, NULL, 0);
+	rcu_read_lock();
+	KUNIT_EXPECT_NULL(test, rcu_txn_list_first_or_null_rcu(&head, struct ln,
+								node));
+	KUNIT_EXPECT_NULL(test, rcu_txn_list_last_or_null_rcu(&head, struct ln,
+							       node));
+	rcu_read_unlock();
+
+	for (i = 1; i <= 3; i++)
+		rcu_txn_list_add_rcu(ln_new(test, i), &head);
+	list_expect(test, &head, at_head, ARRAY_SIZE(at_head));
+
+	list_build(test, &tail, keys, ARRAY_SIZE(keys));
+	list_expect(test, &tail, keys, ARRAY_SIZE(keys));
+	rcu_read_lock();
+	KUNIT_EXPECT_EQ(test, rcu_txn_list_first_or_null_rcu(&tail, struct ln,
+							     node)->key, 1);
+	KUNIT_EXPECT_EQ(test, rcu_txn_list_last_or_null_rcu(&tail, struct ln,
+							    node)->key, 3);
+	/* The load-acquire accessors step as the plain ones do. */
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_acquire_rcu(&tail.node),
+			    rcu_txn_list_next_rcu(&tail.node));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_acquire_rcu(&tail.node),
+			    rcu_txn_list_prev_rcu(&tail.node));
+	rcu_read_unlock();
+
+	rcu_txn_list_add_after_rcu(ln_new(test, 9), list_find(&tail, 2));
+	rcu_txn_list_add_before_rcu(ln_new(test, 8), list_find(&tail, 2));
+	list_expect(test, &tail, middle, ARRAY_SIZE(middle));
+}
+
+static void rcu_txn_test_list_del(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	static const int middle[] = { 1, 2, 4, 5 };
+	static const int ends[] = { 2, 4 };
+	static const int after[] = { 4, 5 };
+	struct rcu_txn_list_node *removed;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	removed = list_find(&head, 3);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(removed, true));
+	rcu_txn_list_del_rcu(removed);
+	list_expect(test, &head, middle, ARRAY_SIZE(middle));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(removed, true));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(list_find(&head, 2),
+						       true));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(list_find(&head, 4),
+						       true));
+	/* A reader standing on the removed node leaves in either direction. */
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(removed, true),
+			    list_find(&head, 4));
+	KUNIT_EXPECT_PTR_EQ(test, list_next_acquire(removed),
+			    list_find(&head, 4));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(removed, true),
+			    list_find(&head, 2));
+	list_expect_from(test, &head, removed, after, ARRAY_SIZE(after));
+
+	rcu_txn_list_del_rcu(list_find(&head, 1));	/* first */
+	rcu_txn_list_del_rcu(list_find(&head, 5));	/* last */
+	list_expect(test, &head, ends, ARRAY_SIZE(ends));
+
+	rcu_txn_list_del_rcu(list_find(&head, 2));
+	rcu_txn_list_del_rcu(list_find(&head, 4));
+	list_expect(test, &head, NULL, 0);
+}
+
+static void rcu_txn_test_list_replace(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 22, 3 };
+	struct rcu_txn_list_node *old, *new = ln_new(test, 22);
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	old = list_find(&head, 2);
+	rcu_txn_list_replace_rcu(old, new);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+	/* The replace marks the old node, not the new one. */
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(old, true));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(new, true));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(old, true),
+			    list_find(&head, 3));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(old, true),
+			    list_find(&head, 1));
+}
+
+/*
+ * Run the install, commit and settle steps of a delete by hand.  Check what a
+ * reader sees of its two edges.  Both directions are old until the single
+ * flip, and new after it.
+ *
+ * Ring: head <-> A <-> B <-> head.  Delete A:
+ *   forward edge:  head->next: A -> B
+ *   backward edge: B->prev:    A -> head
+ */
+static void rcu_txn_test_list_proxy_phases(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2 };
+	static const int want[] = { 2 };
+	struct rcu_txn_list_node *a, *b;
+	struct rcu_txn_record rec[2];
+	struct rcu_txn_group group;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	a = list_find(&head, 1);
+	b = list_find(&head, 2);
+
+	__rcu_txn_group_init(&group);
+	__rcu_txn_record_set(&rec[0], rcu_txn_slot(&head.node.next), a, b,
+			     RCU_TXN_LIST_TAG);
+	__rcu_txn_record_set(&rec[1], rcu_txn_slot(&b->prev), a, &head.node,
+			     RCU_TXN_LIST_TAG);
+	__rcu_txn_record_install(&group, &rec[0]);
+	__rcu_txn_record_install(&group, &rec[1]);
+
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(&head.node, true), a);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(b, true), a);
+
+	__rcu_txn_group_commit(&group);	/* one flip switches both edges */
+
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(&head.node, true), b);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(b, true), &head.node);
+
+	/* No reader holds a proxy here: the records need no grace period. */
+	__rcu_txn_record_settle(&rec[0]);
+	__rcu_txn_record_settle(&rec[1]);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/*
+ * Run the commit of rcu_txn_list_del_prepare() step by step.  It has three
+ * records.  The third one marks the removed node.  A reader sees the node
+ * linked and both edges old until the single flip.  After the flip, it sees
+ * the node unlinked and both edges new.
+ *
+ * Ring: head <-> A <-> B <-> C <-> head.  Delete B.
+ */
+static void rcu_txn_test_list_del_phases(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 3 };
+	static const int after[] = { 3 };
+	struct rcu_txn_list_node *a, *b, *c;
+	struct rcu_txn txn;
+	unsigned int i;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	a = list_find(&head, 1);
+	b = list_find(&head, 2);
+	c = list_find(&head, 3);
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txn, 3));
+	rcu_txn_list_del_prepare(&txn, b);
+	KUNIT_ASSERT_EQ(test, txn.nr, 3);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_pending_unlinked(&txn, b));
+	for (i = 0; i < txn.nr; i++)
+		__rcu_txn_record_install(&txn.desc->group, &txn.records[i]);
+
+	/* The next of B holds a proxy.  Its old target has no mark. */
+	KUNIT_EXPECT_TRUE(test, rcu_txn_is_proxy(rcu_access_pointer(b->next),
+						 RCU_TXN_LIST_TAG));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(b, true));
+	KUNIT_EXPECT_FALSE(test, list_unlinked_rcu(b));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(a, true), b);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(c, true), b);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(b, true), c);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(b, true), a);
+
+	__rcu_txn_group_commit(&txn.desc->group);	/* one flip */
+
+	/* The new target of that proxy carries the mark.  A step clears it. */
+	KUNIT_EXPECT_TRUE(test, rcu_txn_is_proxy(rcu_access_pointer(b->next),
+						 RCU_TXN_LIST_TAG));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(b, true));
+	KUNIT_EXPECT_TRUE(test, list_unlinked_rcu(b));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(a, true), c);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(c, true), a);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(b, true), c);
+	KUNIT_EXPECT_PTR_EQ(test, list_next_acquire(b), c);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(b, true), a);
+
+	/* No reader holds a proxy here: the records need no grace period. */
+	for (i = 0; i < txn.nr; i++)
+		__rcu_txn_record_settle(&txn.records[i]);
+	__rcu_txn_free_desc(txn.desc);
+	__rcu_txn_done(&txn);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(b->next), list_dead(c));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(b, true));
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+	list_expect_from(test, &head, b, after, ARRAY_SIZE(after));
+}
+
+/*
+ * Delete the adjacent 2 and 3 from 1..5 in one transaction, in either order.
+ * A reader standing on 2 steps to the removed 3, then to 4.
+ */
+static void list_compose_adjacent_del(struct kunit *test, bool reverse)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	static const int want[] = { 1, 4, 5 };
+	static const int after[] = { 3, 4, 5 };
+	struct rcu_txn_list_node *e2, *e3;
+	struct rcu_txn txn;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e2 = list_find(&head, 2);
+	e3 = list_find(&head, 3);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	if (!reverse) {
+		rcu_txn_list_del_prepare(&txn, e2);
+		rcu_txn_list_del_prepare(&txn, e3);	/* e2's neighbour */
+		/*
+		 * &1->next is chained.  &3->prev, &4->prev, &2->next and
+		 * &3->next are one record each.
+		 */
+		KUNIT_EXPECT_EQ(test, txn.nr, 5);
+	} else {
+		rcu_txn_list_del_prepare(&txn, e3);
+		rcu_txn_list_del_prepare(&txn, e2);
+		/*
+		 * &4->prev and &2->next are chained.  &3->next and &1->next
+		 * are one record each.
+		 */
+		KUNIT_EXPECT_EQ(test, txn.nr, 4);
+	}
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e3, true));
+	if (!reverse)
+		list_expect_from(test, &head, e2, after, ARRAY_SIZE(after));
+	else
+		list_expect_from(test, &head, e2, after + 1,
+				 ARRAY_SIZE(after) - 1);
+	list_expect_from(test, &head, e3, after + 1, ARRAY_SIZE(after) - 1);
+}
+
+static void rcu_txn_test_list_compose_adjacent_del(struct kunit *test)
+{
+	list_compose_adjacent_del(test, false);
+}
+
+static void rcu_txn_test_list_compose_adjacent_del_reverse(struct kunit *test)
+{
+	list_compose_adjacent_del(test, true);
+}
+
+/*
+ * Delete 2 and insert 9 into the same gap in one transaction: both edges of
+ * the gap are written twice.
+ */
+static void rcu_txn_test_list_compose_del_and_add(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 9, 3 };
+	struct rcu_txn_list_node *e1, *e2, *n9 = ln_new(test, 9);
+	struct rcu_txn txn;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = list_find(&head, 1);
+	e2 = list_find(&head, 2);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_del_prepare(&txn, e2);
+	rcu_txn_list_add_after_prepare(&txn, n9, e1);
+	/* The two edges of the gap, and the mark in &2->next. */
+	KUNIT_EXPECT_EQ(test, txn.nr, 3);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(n9, true));
+	/* A reader standing on 2 leaves past 9. */
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(e2, true),
+			    list_find(&head, 3));
+}
+
+/*
+ * Add 9 after 1, then delete a node next to it, in one transaction.  The
+ * delete reads the links that the add left pending.
+ */
+static void rcu_txn_test_list_compose_add_then_del(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int succ[] = { 1, 9, 3 };		/* then delete 2 */
+	static const int anchor[] = { 9, 3 };		/* then delete 1 */
+	static const int itself[] = { 3 };		/* then delete 9 */
+	struct rcu_txn_list_node *e1, *e2, *e3, *n9;
+	struct rcu_txn txn;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = list_find(&head, 1);
+	e2 = list_find(&head, 2);
+	e3 = list_find(&head, 3);
+
+	n9 = ln_new(test, 9);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_add_after_prepare(&txn, n9, e1);
+	rcu_txn_list_del_prepare(&txn, e2);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, succ, ARRAY_SIZE(succ));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(n9, true));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(e2, true), e3);
+
+	/* Delete the anchor of the add. */
+	rcu_txn_list_del_rcu(n9);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_add_after_prepare(&txn, n9, e1);
+	rcu_txn_list_del_prepare(&txn, e1);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, anchor, ARRAY_SIZE(anchor));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e1, true));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(n9, true));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(e1, true), n9);
+
+	/* Delete the node that the transaction has just added. */
+	rcu_txn_list_del_rcu(n9);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_add_before_prepare(&txn, n9, e3);
+	rcu_txn_list_del_prepare(&txn, n9);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, itself, ARRAY_SIZE(itself));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(n9, true));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(n9->next), list_dead(e3));
+}
+
+/*
+ * Add 9 after 1, then move 3 after 9, in one transaction.  The move is
+ * anchored on a node that is linked only in the transaction.
+ */
+static void rcu_txn_test_list_compose_add_then_move(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 9, 3, 2 };
+	struct rcu_txn_list_node *e3, *n9 = ln_new(test, 9);
+	struct rcu_txn txn;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e3 = list_find(&head, 3);
+	rcu_txn_list_node_init(n9);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_add_after_prepare(&txn, n9, list_find(&head, 1));
+	rcu_txn_list_move_after_prepare(&txn, e3, n9);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(e3, true));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(n9, true));
+}
+
+/*
+ * Move 3 to the front, then delete it, in one transaction.  The mark chains
+ * onto the next that the move gave to 3.
+ */
+static void rcu_txn_test_list_compose_move_then_del(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 2 };
+	struct rcu_txn_list_node *e1, *e3;
+	struct rcu_txn txn;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = list_find(&head, 1);
+	e3 = list_find(&head, 3);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_move_after_prepare(&txn, e3, &head.node);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_pending_unlinked(&txn, e3));
+	rcu_txn_list_del_prepare(&txn, e3);
+	/* The delete chains onto three of the six records of the move. */
+	KUNIT_EXPECT_EQ(test, txn.nr, 6);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e3, true));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(e3->next), list_dead(e1));
+}
+
+/* Three consecutive deletes in one transaction: &1->next is chained twice. */
+static void rcu_txn_test_list_compose_triple_del(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	static const int want[] = { 1, 5 };
+	struct rcu_txn_list_node *e[3];
+	struct rcu_txn txn;
+	int i;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	for (i = 0; i < ARRAY_SIZE(e); i++)
+		e[i] = list_find(&head, i + 2);		/* 2, 3, 4 */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	for (i = 0; i < ARRAY_SIZE(e); i++)
+		rcu_txn_list_del_prepare(&txn, e[i]);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/* The moves of a node, in a transaction of their own. */
+static void rcu_txn_test_list_move(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3, 4, 5 };
+	static const int front[] = { 4, 1, 2, 3, 5 };
+	static const int tail[] = { 1, 2, 3, 5, 4 };
+	static const int past_next[] = { 1, 3, 2, 5, 4 };
+	struct rcu_txn_list_node *e1, *e2, *e3, *e4;
+	struct rcu_txn txn;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = list_find(&head, 1);
+	e2 = list_find(&head, 2);
+	e3 = list_find(&head, 3);
+	e4 = list_find(&head, 4);
+
+	rcu_txn_list_move_rcu(e4, &head);
+	list_expect(test, &head, front, ARRAY_SIZE(front));
+	rcu_txn_list_move_tail_rcu(e4, &head);
+	list_expect(test, &head, tail, ARRAY_SIZE(tail));
+	/* Past its next, then back before it: @pos is next to the node. */
+	rcu_txn_list_move_after_rcu(e2, e3);
+	list_expect(test, &head, past_next, ARRAY_SIZE(past_next));
+	rcu_txn_list_move_before_rcu(e2, e3);
+	list_expect(test, &head, tail, ARRAY_SIZE(tail));
+
+	/* Where it already is: nothing is recorded. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_move_after_prepare(&txn, e2, e1);
+	rcu_txn_list_move_before_prepare(&txn, e1, e2);
+	KUNIT_EXPECT_EQ(test, txn.nr, 0);
+	rcu_txn_cancel(&txn);
+}
+
+/*
+ * Check what a reader sees of the six edges of a move, across install, commit
+ * and settle.  It sees the old list until the single flip, and the new one
+ * after.  This includes the links of the moved node itself.
+ *
+ * Ring: head <-> A <-> B <-> C <-> D <-> head.  Move D after A.
+ */
+static void rcu_txn_test_list_move_phases(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3, 4 };
+	static const int want[] = { 1, 4, 2, 3 };
+	struct rcu_txn_list_node *a, *b, *c, *d, *h = &head.node;
+	struct rcu_txn txn;
+	unsigned int i;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	a = list_find(&head, 1);
+	b = list_find(&head, 2);
+	c = list_find(&head, 3);
+	d = list_find(&head, 4);
+
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_ASSERT_TRUE(test, rcu_txn_reserve(&txn, 6));
+	rcu_txn_list_move_after_prepare(&txn, d, a);
+	KUNIT_ASSERT_EQ(test, txn.nr, 6);
+	for (i = 0; i < txn.nr; i++)
+		__rcu_txn_record_install(&txn.desc->group, &txn.records[i]);
+
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(a, true), b);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(b, true), a);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(c, true), d);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(h, true), d);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(d, true), h);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(d, true), c);
+
+	/* One flip switches the six edges. */
+	__rcu_txn_group_commit(&txn.desc->group);
+
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(a, true), d);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(b, true), d);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(c, true), h);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(h, true), c);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(d, true), b);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(d, true), a);
+
+	/* No reader holds a proxy here: the records need no grace period. */
+	for (i = 0; i < txn.nr; i++)
+		__rcu_txn_record_settle(&txn.records[i]);
+	__rcu_txn_free_desc(txn.desc);
+	__rcu_txn_done(&txn);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/* Two moves to the front in one transaction: their edges chain. */
+static void rcu_txn_test_list_compose_moves(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3, 4 };
+	static const int want[] = { 4, 3, 1, 2 };
+	struct rcu_txn txn;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_move_after_prepare(&txn, list_find(&head, 3), &head.node);
+	rcu_txn_list_move_after_prepare(&txn, list_find(&head, 4), &head.node);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/*
+ * A transaction declared disjoint turns off what makes edits compose.
+ * CONFIG_DEBUG_RCU_TXN then warns when an edit loads or records a link that an
+ * earlier edit already recorded.  Here the transaction deletes 2 and then 3,
+ * which share links.  The second delete warns three times:
+ *
+ *   - the load of &3->prev;
+ *   - the load of &2->next, by the check of CONFIG_DEBUG_RCU_TXN that 3 is
+ *     linked;
+ *   - the record of &2->next.
+ */
+static void rcu_txn_test_list_debug_disjoint_compose(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3, 4 };
+	struct rcu_txn_list_node *e2, *e3;
+	struct rcu_txn txn;
+
+	need_debug(test);
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e2 = list_find(&head, 2);
+	e3 = list_find(&head, 3);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_declare_disjoint(&txn);
+	rcu_txn_list_del_prepare(&txn, e2);
+	kunit_warning_suppress(test) {
+		rcu_txn_list_del_prepare(&txn, e3);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 3);
+	}
+	rcu_txn_cancel(&txn);
+	list_expect(test, &head, keys, ARRAY_SIZE(keys));
+}
+
+/*
+ * On 1 -> 2 -> 3, delete node 2, then add it again after 1, in the same
+ * transaction.  This is a caller bug, and only CONFIG_DEBUG_RCU_TXN warns
+ * about it.  The add is at the place that 2 has, so its plain stores leave
+ * the links of 2 as they are.  The test cancels the transaction, and the list
+ * is unchanged.  A commit would leave 2 in the list with the unlinked mark.
+ */
+static void rcu_txn_test_list_debug_del_then_add(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	struct rcu_txn_list_node *e2;
+	struct rcu_txn txn;
+
+	need_debug(test);
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e2 = list_find(&head, 2);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_del_prepare(&txn, e2);
+	kunit_warning_suppress(test) {
+		rcu_txn_list_add_after_prepare(&txn, e2, list_find(&head, 1));
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+	list_expect(test, &head, keys, ARRAY_SIZE(keys));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(e2, true));
+}
+
+/*
+ * Reach the check that only CONFIG_DEBUG_RCU_TXN makes: the neighbours of a
+ * node to delete must point back to it.
+ *
+ * On 1 -> 2 -> 3, a first transaction deletes 2 and adds 9 after 1.  It
+ * commits.  The list is 1 -> 9 -> 3.  Node 2 is unlinked, and still points
+ * to 1 and 3.  In every build, the unlinked mark would make a second delete
+ * of 2 a skipped operation.  So the test clears the mark of 2 by hand.
+ *
+ * A second transaction then deletes 2.  It warns once: 1 and 3 do not point
+ * back to 2.  The warning does not stop the delete.  So the test cancels
+ * this transaction.  Its commit would link 1 to 3 and drop node 9.
+ */
+static void rcu_txn_test_list_debug_unlinked(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 9, 3 };
+	struct rcu_txn_list_node *e2;
+	struct rcu_txn txn;
+
+	need_debug(test);
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e2 = list_find(&head, 2);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_del_prepare(&txn, e2);
+	rcu_txn_list_add_after_prepare(&txn, ln_new(test, 9),
+				       list_find(&head, 1));
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	RCU_INIT_POINTER(e2->next, list_find(&head, 3));
+	rcu_txn_init(&txn, GFP_KERNEL);
+	kunit_warning_suppress(test) {
+		rcu_txn_list_del_prepare(&txn, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+	}
+	rcu_txn_cancel(&txn);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+}
+
+/*
+ * The unlinked state of a node through its life.  The node is unlinked after
+ * its initialization, linked after an add, and unlinked again after a delete
+ * or a replace.  A move keeps it linked.
+ */
+static void rcu_txn_test_list_unlinked(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int gone[] = { 1, 3 };
+	static const int back[] = { 2, 1, 3 };
+	static const int replaced[] = { 2, 1, 33 };
+	static const int moved[] = { 1, 33, 2 };
+	struct rcu_txn_list_node fresh = RCU_TXN_LIST_NODE_INIT;
+	struct rcu_txn_list_node *e1, *e2, *e3, *n33 = ln_new(test, 33);
+	struct rcu_txn txn;
+
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(&fresh, true));
+	rcu_txn_list_node_init(n33);
+	KUNIT_EXPECT_TRUE(test, list_unlinked_rcu(n33));
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = list_find(&head, 1);
+	e2 = list_find(&head, 2);
+	e3 = list_find(&head, 3);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_FALSE(test, list_unlinked_rcu(e2));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(&head.node, true));
+
+	/* A cancelled delete leaves the node linked. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_del_prepare(&txn, e2);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_pending_unlinked(&txn, e2));
+	rcu_txn_cancel(&txn);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(e2, true));
+
+	/* A delete marks its node from the commit on, not before. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_pending_unlinked(&txn, e2));
+	rcu_txn_list_del_prepare(&txn, e2);
+	/* The two edges, and the mark in &2->next. */
+	KUNIT_EXPECT_EQ(test, txn.nr, 3);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_pending_unlinked(&txn, e2));
+	/* The pending next is read without the mark. */
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_pending(&txn, &e2->next), e3);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_TRUE(test, list_unlinked_rcu(e2));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(e2->next), list_dead(e3));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(e2->prev), e1);
+	list_expect(test, &head, gone, ARRAY_SIZE(gone));
+
+	/* An add links the node again.  It clears the mark. */
+	rcu_txn_list_add_rcu(e2, &head);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(e2->next), e1);
+	list_expect(test, &head, back, ARRAY_SIZE(back));
+
+	/* A replace marks the old node, not the new one. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_replace_prepare(&txn, e3, n33);
+	KUNIT_EXPECT_EQ(test, txn.nr, 3);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e3, true));
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(n33, true));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(e3->next),
+			    list_dead(&head.node));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_next_check(e3, true),
+			    &head.node);
+	KUNIT_EXPECT_PTR_EQ(test, rcu_txn_list_prev_check(e3, true), e1);
+	list_expect(test, &head, replaced, ARRAY_SIZE(replaced));
+
+	/* A move keeps the node linked. */
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_move_before_prepare(&txn, e2, &head.node);
+	KUNIT_EXPECT_EQ(test, txn.nr, 6);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_pending_unlinked(&txn, e2));
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(e2->next), &head.node);
+	list_expect(test, &head, moved, ARRAY_SIZE(moved));
+	rcu_txn_list_move_rcu(e2, &head);
+	KUNIT_EXPECT_FALSE(test, rcu_txn_list_unlinked(e2, true));
+	list_expect(test, &head, replaced, ARRAY_SIZE(replaced));
+}
+
+/*
+ * Operations on an unlinked node, and operations anchored on one.  Each one
+ * warns once and does nothing, with or without CONFIG_DEBUG_RCU_TXN.  The
+ * list is as it was.
+ *
+ * On 1 -> 2 -> 3, the test first deletes 2, then adds 9 after 1.  The list
+ * is 1 -> 9 -> 3, and 2 still points to 1 and 3.  So a second delete of 2
+ * that went through would link 1 to 3 and drop node 9.
+ */
+static void rcu_txn_test_list_unlinked_skipped(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 9, 3 };
+	struct rcu_txn_list_node *e1, *e2, *e3;
+	struct rcu_txn_list_node *n8 = ln_new(test, 8), *n9 = ln_new(test, 9);
+
+	/* CHECK_DATA_CORRUPTION() is then a BUG. */
+	if (IS_ENABLED(CONFIG_BUG_ON_DATA_CORRUPTION))
+		kunit_skip(test, "CONFIG_BUG_ON_DATA_CORRUPTION is on");
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = list_find(&head, 1);
+	e2 = list_find(&head, 2);
+	e3 = list_find(&head, 3);
+	rcu_txn_list_node_init(n8);
+	rcu_txn_list_del_rcu(e2);
+	rcu_txn_list_add_after_rcu(n9, e1);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+	kunit_warning_suppress(test) {
+		rcu_txn_list_del_rcu(e2);		/* a second delete */
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+		rcu_txn_list_replace_rcu(e2, n8);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 2);
+		rcu_txn_list_move_rcu(e2, &head);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 3);
+		rcu_txn_list_move_tail_rcu(e2, &head);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 4);
+		/* Anchored on the unlinked node. */
+		rcu_txn_list_add_after_rcu(n8, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 5);
+		rcu_txn_list_add_before_rcu(n8, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 6);
+		rcu_txn_list_move_after_rcu(e3, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 7);
+		rcu_txn_list_move_before_rcu(e3, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 8);
+		/* A node that was never added. */
+		rcu_txn_list_del_rcu(n8);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 9);
+	}
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(n8, true));
+	/* The links of node 2 are as its delete left them. */
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(e2->next), list_dead(e3));
+	KUNIT_EXPECT_PTR_EQ(test, rcu_access_pointer(e2->prev), e1);
+}
+
+/*
+ * A zeroed node that never went through rcu_txn_list_node_init() carries no
+ * unlinked mark.  Its next is NULL, which also means unlinked.  A delete, a
+ * replace and a move of it each warn once and do nothing.  So does an add
+ * anchored on it.  Without the NULL test, each one would dereference NULL.
+ */
+static void rcu_txn_test_list_zeroed_skipped(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	struct rcu_txn_list_node *zeroed = ln_new(test, 7);
+	struct rcu_txn_list_node *n8 = ln_new(test, 8);
+	struct rcu_txn txn;
+
+	/* CHECK_DATA_CORRUPTION() is then a BUG. */
+	if (IS_ENABLED(CONFIG_BUG_ON_DATA_CORRUPTION))
+		kunit_skip(test, "CONFIG_BUG_ON_DATA_CORRUPTION is on");
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	KUNIT_ASSERT_NULL(test, rcu_access_pointer(zeroed->next));
+	/* Stop here if the node passes for linked: the edits would crash. */
+	KUNIT_ASSERT_TRUE(test, rcu_txn_list_unlinked(zeroed, true));
+	KUNIT_ASSERT_TRUE(test, list_unlinked_rcu(zeroed));
+	rcu_txn_init(&txn, GFP_KERNEL);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_pending_unlinked(&txn, zeroed));
+	rcu_txn_cancel(&txn);
+	kunit_warning_suppress(test) {
+		rcu_txn_list_del_rcu(zeroed);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+		rcu_txn_list_replace_rcu(zeroed, n8);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 2);
+		rcu_txn_list_move_rcu(zeroed, &head);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 3);
+		rcu_txn_list_move_tail_rcu(zeroed, &head);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 4);
+		/* Anchored on the zeroed node. */
+		rcu_txn_list_add_after_rcu(n8, zeroed);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 5);
+	}
+	list_expect(test, &head, keys, ARRAY_SIZE(keys));
+	KUNIT_EXPECT_NULL(test, rcu_access_pointer(zeroed->next));
+	KUNIT_EXPECT_NULL(test, rcu_access_pointer(zeroed->prev));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(n8, true));
+}
+
+/*
+ * The same, for a node that an earlier edit of the transaction deleted.  Each
+ * edit warns once and records nothing.  The delete still commits.
+ */
+static void rcu_txn_test_list_ghost_anchor(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static const int want[] = { 1, 3 };
+	struct rcu_txn_list_node *e1, *e2, *e3, *n9 = ln_new(test, 9);
+	struct rcu_txn txn;
+	unsigned int nr;
+
+	/* CHECK_DATA_CORRUPTION() is then a BUG. */
+	if (IS_ENABLED(CONFIG_BUG_ON_DATA_CORRUPTION))
+		kunit_skip(test, "CONFIG_BUG_ON_DATA_CORRUPTION is on");
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e1 = list_find(&head, 1);
+	e2 = list_find(&head, 2);
+	e3 = list_find(&head, 3);
+	rcu_txn_list_node_init(n9);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	rcu_txn_list_del_prepare(&txn, e2);
+	nr = txn.nr;
+	kunit_warning_suppress(test) {
+		rcu_txn_list_add_after_prepare(&txn, n9, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 1);
+		rcu_txn_list_add_before_prepare(&txn, n9, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 2);
+		rcu_txn_list_replace_prepare(&txn, e2, n9);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 3);
+		rcu_txn_list_del_prepare(&txn, e2);	/* a second delete */
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 4);
+		rcu_txn_list_move_after_prepare(&txn, e2, e1);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 5);
+		rcu_txn_list_move_after_prepare(&txn, e3, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 6);
+		rcu_txn_list_move_before_prepare(&txn, e1, e2);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 7);
+	}
+	KUNIT_EXPECT_EQ(test, txn.nr, nr);
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), 0);
+	list_expect(test, &head, want, ARRAY_SIZE(want));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(e2, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(n9, true));
+}
+
+/*
+ * A single operation that finds no descriptor is not done.  It warns, and the
+ * list is unchanged.  The test first opens as many local handles as the pool
+ * holds.  The operation then warns in two places.  rcu_txn_init_local()
+ * warns once per boot.  CHECK_DATA_CORRUPTION() warns each time.
+ *
+ * All these handles are open in the task context.  So with
+ * CONFIG_DEBUG_RCU_TXN, each one warns too, except the first one.  That is
+ * RCU_TXN_LOCAL_POOL - 1 more warnings.
+ */
+static void rcu_txn_test_list_rcu_skipped(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	static struct rcu_txn txns[RCU_TXN_LOCAL_POOL];
+	struct rcu_txn_list_node *n9 = ln_new(test, 9);
+	unsigned int every_time = 1;
+	int i;
+
+	/* CHECK_DATA_CORRUPTION() is then a BUG. */
+	if (IS_ENABLED(CONFIG_BUG_ON_DATA_CORRUPTION))
+		kunit_skip(test, "CONFIG_BUG_ON_DATA_CORRUPTION is on");
+	if (IS_ENABLED(CONFIG_DEBUG_RCU_TXN))
+		every_time += RCU_TXN_LOCAL_POOL - 1;
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	kunit_warning_suppress(test) {
+		for (i = 0; i < RCU_TXN_LOCAL_POOL; i++)
+			rcu_txn_init_local(&txns[i]);
+		rcu_txn_list_add_tail_rcu(n9, &head);
+		for (i = RCU_TXN_LOCAL_POOL - 1; i >= 0; i--)
+			rcu_txn_cancel(&txns[i]);
+		EXPECT_ONE_WARNING_AND(test, every_time);
+	}
+	list_expect(test, &head, keys, ARRAY_SIZE(keys));
+	/* A later delete of n9 must find it unlinked, and refuse. */
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(n9, true));
+}
+
+/*
+ * Run out of memory, then edit the list.  An add, an add_before and a
+ * replace leave their new node unlinked.  An edit anchored on a node that
+ * the transaction added after the failure is skipped without a warning.
+ * commit() reports -ENOMEM.
+ */
+static void rcu_txn_test_list_oom(struct kunit *test)
+{
+	RCU_TXN_LIST_HEAD(head);
+	static const int keys[] = { 1, 2, 3 };
+	struct rcu_txn_list_node *e2, *n9, *n10, *n11, *n12;
+	struct rcu_txn txn;
+
+	list_build(test, &head, keys, ARRAY_SIZE(keys));
+	e2 = list_find(&head, 2);
+	n9 = ln_new(test, 9);
+	n10 = ln_new(test, 10);
+	n11 = ln_new(test, 11);
+	n12 = ln_new(test, 12);
+	rcu_txn_init(&txn, GFP_KERNEL);
+	txn.state = RCU_TXN_OOM;
+	kunit_warning_suppress(test) {
+		rcu_txn_list_add_after_prepare(&txn, n9, e2);
+		rcu_txn_list_add_before_prepare(&txn, n10, e2);
+		rcu_txn_list_replace_prepare(&txn, e2, n11);
+		rcu_txn_list_add_after_prepare(&txn, n12, n9);
+		rcu_txn_list_del_prepare(&txn, n9);
+		KUNIT_EXPECT_SUPPRESSED_WARNING_COUNT(test, 0);
+	}
+	KUNIT_EXPECT_EQ(test, rcu_txn_commit(&txn), -ENOMEM);
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(n9, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(n10, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(n11, true));
+	KUNIT_EXPECT_TRUE(test, rcu_txn_list_unlinked(n12, true));
+	list_expect(test, &head, keys, ARRAY_SIZE(keys));
+}
+
 /*
  * Expect no new lockdep or might_sleep() report since @tainted and @locks
  * were sampled.
@@ -4045,6 +5104,30 @@ static struct kunit_case rcu_txn_test_cases[] = {
 	KUNIT_CASE(rcu_txn_test_hlist_oom_anchor),
 	KUNIT_CASE(rcu_txn_test_hlist_rcu_unhashed),
 	KUNIT_CASE(rcu_txn_test_hlist_ghost_anchor),
+	KUNIT_CASE(rcu_txn_test_list_add),
+	KUNIT_CASE(rcu_txn_test_list_del),
+	KUNIT_CASE(rcu_txn_test_list_replace),
+	KUNIT_CASE(rcu_txn_test_list_proxy_phases),
+	KUNIT_CASE(rcu_txn_test_list_del_phases),
+	KUNIT_CASE(rcu_txn_test_list_compose_adjacent_del),
+	KUNIT_CASE(rcu_txn_test_list_compose_adjacent_del_reverse),
+	KUNIT_CASE(rcu_txn_test_list_compose_del_and_add),
+	KUNIT_CASE(rcu_txn_test_list_compose_add_then_del),
+	KUNIT_CASE(rcu_txn_test_list_compose_add_then_move),
+	KUNIT_CASE(rcu_txn_test_list_compose_move_then_del),
+	KUNIT_CASE(rcu_txn_test_list_compose_triple_del),
+	KUNIT_CASE(rcu_txn_test_list_move),
+	KUNIT_CASE(rcu_txn_test_list_move_phases),
+	KUNIT_CASE(rcu_txn_test_list_compose_moves),
+	KUNIT_CASE(rcu_txn_test_list_debug_disjoint_compose),
+	KUNIT_CASE(rcu_txn_test_list_debug_del_then_add),
+	KUNIT_CASE(rcu_txn_test_list_debug_unlinked),
+	KUNIT_CASE(rcu_txn_test_list_unlinked),
+	KUNIT_CASE(rcu_txn_test_list_unlinked_skipped),
+	KUNIT_CASE(rcu_txn_test_list_zeroed_skipped),
+	KUNIT_CASE(rcu_txn_test_list_ghost_anchor),
+	KUNIT_CASE(rcu_txn_test_list_rcu_skipped),
+	KUNIT_CASE(rcu_txn_test_list_oom),
 	KUNIT_CASE(rcu_txn_test_commit_atomic),
 	KUNIT_CASE(rcu_txn_test_resolve_nest),
 	KUNIT_CASE(rcu_txn_test_resolve_wait),
-- 
2.47.3

