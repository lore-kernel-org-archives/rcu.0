Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695560;
	b=H8Z1AsDJRPXThisQhRum42xPGV6JHZ/cY49t2dwoVvB4FHv+0hN/ZlKIMB4wMMklWtvl
	 oWW6QVczXfcZk+0ZaBmoCUBPHdyVzAe8526a/mWl2mmOqRxC4kKEsTPY7LI5IU3F0OcQT
	 8qzJhD0Xjat6h3Z4nPLDqUiZvtJU1ID+U0bwBfAW5/Pn5kJAg7UJM8HVa6/PVnyHZkPGB
	 3R4FHqrE7tNTAkZzVAIhzdVo223aVJSN2t5KY1pH8ddP7XRjHQMjZnoN3+bhYOC8Ec/yv
	 MoMCgfeq4me63NebKuUjD0Q0PbkV3oLi9SqyCESkVRJC9ErROpcIB/6DuaLrvgHgCLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695560;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HkUupR5ZBH7SiJKhJrJkW28Q+W7ujfWYKRq+VpFsJ7Y=;
	b=LJBLb86xmKIfZYQvn7YUxP0BUMHxr1C1/ewtZFWvNBZF+bykvE3LFtWRlCfiZntbNslV
	 P4PyQKs6ieBpA7Vfmio83E1OSOrjtkr2++2pGy73mlF3UqM9hYtJAPe60xPnoGuyTu29g
	 IU5sp0nYphe1xj19Ntc9HzDARPi4MMn4qGZOCD9r2DJqsQAgro+J4H5OIeW6eTkbVfJhS
	 UnNaOWbAXME7UfZkLnH6qbQOPTdU/xcD1qKIgl2RVC7fqmejCNs78PlxGfIPd01ZWshZG
	 cvxXVMysr0Oj3Anw0+aVAxqYWc30zT2wNtF3SC9maVZqIBVHv0yDrZCkR0WcVwyWSpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RvaxSR9v;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC813606A333;
	Sat, 19 Dec 2026 15:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC813606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RvaxSR9v
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695550;
	bh=HkUupR5ZBH7SiJKhJrJkW28Q+W7ujfWYKRq+VpFsJ7Y=;
	h=From:To:Cc:Subject:Date:From;
	b=RvaxSR9vckHU2rrPdLd0OHIUTkMj8j7FVXUfM+5+tlRuL5inC929QXQ23rxcqHTEF
	 p3442YC1VAI7blVSJWql18hT0FBRYVLLDPtKRWMvVcyv+pQhPI2WmGk4DSPIwqFP5K
	 z0yds8+u531z3DD7xiyq5bkLkyXxdKaM8jWhMJ81zE21Qrvk7pg83yXjsSi7js3XHy
	 0IHdlMo5Q9R/XLMs3ZT8c2NKfXCFSr3O93LSatfD2nQuvFElsPLtcO0oqGr3fUNydi
	 NKb2AlbMOUYEOypH39qo/aBPdKQtMxTHnQjULd/KGBLcWD/fGyXAisgtlnjviH/+r/
	 2kytXhTZuK0UA==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DG3hGLzjCC;
	Sat, 19 Dec 2026 10:52:30 -0500 (EST)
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
Subject: [RFC PATCH v2 00/15] RCU pseudo-transactions
Date: Sat, 19 Dec 2026 10:52:13 -0500
Message-ID: <20261219155230.1085431-1-mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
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

Hi,

In these times of AI-driven bug-fix churn, I have postponed sending
v2 of this series for a few weeks.  At this stage, it is perhaps
overdue.  This series aims to push the boundaries of what can be done
to simplify locking, existence guarantees and synchronization schemes.
So first of all, there is _no rush_ of any kind to provide feedback on
this.  Feel free to try it out if you feel like it.

This is the second version of RCU pseudo-transactions [1, 2, 3].

rcu_assign_pointer() publishes one pointer atomically.  An update that
re-points several pointers exposes its intermediate states to RCU
readers.  Moving an object between two hash buckets is such an update.
So is an insertion into a doubly-linked list.  Each data structure
that is ported to RCU needs its own answer to the question "what if a
reader observes this intermediate state?".

An RCU pseudo-transaction switches a set of RCU-protected pointers from
their old values to their new values.  For readers, the switch takes
effect at a single store.  The overhead on the read side is low.  The
abstraction reduces the mental challenge of adapting data structures to
RCU.  It also widens the applicability of RCU to more classes of data
structures.  I name this "pseudo" because it lacks three features of
classic transactions.  The writers of a slot exclude each other.
Readers get no snapshot.  There is no abort.

Here are the key highlights:

- It publishes several pointers atomically to concurrent RCU readers.

- It allows composing data structures: a node can be published
  atomically into many data structures (e.g. a hash bucket list and
  an LRU list).

- It removes ordering requirements on the publication of several
  objects with respect to the RCU traversal order.

- It can be used as a building block for fine-grained data structure
  locking (see the second sample, patch 15).

- It enables RCU traversals of cyclic graphs with arbitrary traversal
  order.

- It can remove the retry loops of sequence locks, and reader-writer
  locks, where readers need coherent links rather than a snapshot of
  several fields.  Readers then make wait-free progress.  A sequence
  lock that also protects data, or gives a snapshot, stays.

- It removes the need to copy data structure nodes for updates:
  several pointers can be updated in place, on memory that cannot be
  reallocated.  A data field that must change with them goes behind a
  pointer.

There are a few areas where I suspect this abstraction could help in
the Linux kernel.  In the VFS layer: dentry rename, kernfs rename and
the mount tree.  Perhaps also the mm_struct VMA tree and per-VMA
locking.  I'm interested to hear whether this is useful in other
subsystems.

How it works
============

A slot is an RCU-protected pointer that a transaction switches.  A
transaction records one {slot, old, new} triple per slot.  This is a
record.  The records of a transaction live in one descriptor.  They
form a flip group.  The group has one word, its selector, which starts
at 0.  rcu_txn_commit() first stores into each slot a tagged pointer
to its record.  This tagged pointer is called a proxy.  It stands for
the old value while the selector is 0.  Once the selector is 1, every
proxy of the group stands for its new value.

A tag marks a proxy in a slot.  The data structure chooses the tag: a
spare low bit, or a reserved type code in a tagged pointer.  It never
stores a live value that carries the tag.  rcu_txn_list and
rcu_txn_hlist use bit 0.  NULL is a plain value.

- Updater.  The caller excludes the other writers of each slot, as
  for any RCU update.
  - A slot appears at most once per transaction.
  - rcu_txn_commit() runs three steps.  It works in atomic context.
    1. Install: store into each slot its proxy.  (store-release)
    2. Commit, also called the flip: store 1 into the selector.
       (store-release)
    3. Settle: store the new value into each slot.  (store-release)
  - A local transaction is recommended for up to 8 records.  It
    starts with rcu_txn_init_local() and takes its descriptor from a
    per-CPU pool.  A larger transaction starts with rcu_txn_init()
    and allocates its descriptor, with the gfp flags given there.  An
    allocated descriptor is freed with kfree_rcu().

- Reader.  It calls rcu_txn_dereference() in place of
  rcu_dereference().
  - Fast path, no proxy in the slot: load the slot, test the tag,
    branch not taken.
  - Slow path, a proxy in the slot: enter a resolve section and load the
    slot again.  If it still holds a proxy, select old or new by the
    selector of its group.  A resolve section is a read-side critical
    section of an atomic SRCU domain, with interrupts disabled.  The
    NMI-safe atomic SRCU readers come from a series queued in the -rcu
    tree [5].  The reader is still wait-free.  Patch 5 has the steps.
  - A reader that loads one slot before the flip and another after
    it sees old then new values, never the reverse.  This holds along
    a chain of dependent loads.  For loads that do not depend on each
    other, the reader orders them with rcu_txn_dereference_acquire()
    or smp_rmb().

Local transactions
==================

A local transaction is recommended for up to 8 records.  It allocates
nothing, so it cannot fail.  It takes its descriptor from a static
pool of its CPU, which holds 64 descriptors of 8 records.  Preemption
stays disabled from rcu_txn_init_local() to the commit.  Each single
operation of rcu_txn_list runs as a local transaction.

A descriptor goes back to its pool a grace period after its commit.  A
reader may still hold a proxy after the settle, and the proxy points
into the descriptor.  A CPU may commit faster than its descriptors
come back.  When its pool has no free descriptor, the next local
transaction steals.  A steal takes the descriptors of the pool back
without waiting for an RCU grace period.  It waits instead for a grace
period of the SRCU domain of the resolve sections, with
synchronize_srcu_atomic().  The resolve sections are short, so this
grace period ends much sooner.  The wait spins with interrupts
disabled.  All resolve sections share one SRCU domain, so the steals
of all CPUs run one at a time.

A local transaction runs in any context but NMI.  So the single
operations of rcu_txn_list cannot run in NMI either.  A caller holds
at most one local handle per context: task, softirq and hardirq.  The
handles then hold at most three descriptors of a pool, and a steal can
always take back the others.  CONFIG_DEBUG_RCU_TXN warns on a second
handle in one context.

These are bugs of the caller: a start in NMI, a ninth record, and open
handles that hold the whole pool.  Each one warns, and the commit then
publishes nothing and returns -ENOMEM.

A transaction that is not local allocates its descriptor, so it can
fail with -ENOMEM.  The choice is the caller's, but a transaction of
more than 8 records must allocate.  The caller can allocate with
rcu_txn_reserve() before it takes its lock.  An insertion of the mutex
sample does this.  It gives up the insertion if the reserve fails.

Costs
=====

The figures below were measured in a KVM guest on an AMD EPYC 9654,
with 16 CPUs.  The kernel has the default mitigations, no lockdep and
no CONFIG_DEBUG_RCU_TXN.  A burst is 16 adds and 16 deletes on one
list, by one writer.  One timestamp is taken before each burst and one
after it.  The writer pauses for two grace periods between bursts.

                                            rcu_txn   plain RCU list
  Burst of 32 updates, total                 3.1 us          0.20 us
    per update                                97 ns           6.3 ns
  A writer that never pauses, per update      37 ns           1.1 ns
  Walk of 16 nodes, no writer, per node     0.74 ns          0.72 ns
  One load through a proxy                    24 ns                -

A burst costs more per update than a writer that never pauses.  Part of
the difference is cache misses on the descriptors of the pool, which go
cold during the pause.

A writer that never pauses steals about once per 64 commits that install
proxies.  Repeated bursts of up to half a pool, 32 commits, do not
steal if a grace period separates them.  The test local_recycle
checks this.

A steal waits with interrupts disabled.  Three things make that wait
longer, and they were not measured.  The wait sums the counters of
every possible CPU, so it grows with their number.  A steal may first
wait for the end of an SRCU grace period that a steal of another CPU
drives.  If a resolve section that began before it is still in flight,
the steal also spins in steps of 5 us, the default
srcu_retry_check_delay.

A pool takes 27776 bytes of static per-CPU data for each possible CPU,
on x86_64 without CONFIG_DEBUG_RCU_TXN.

Where it could apply
====================

Puranjay asked how this fits the dcache, whose hash buckets are
hlist_bl [3].  A bucket with a bit lock gets an rcu_txn_hlist_bl.  It
exists on my branch that converts the dentry cache to rcu_txn.  It is
not part of this series.  hlist_bl locks a bucket with bit 0 of its
head.  rcu_txn_hlist uses that bit as its proxy tag.  So the hlist of
this series is for tables locked some other way, as in the samples.
rcu_txn_hlist_bl keeps bit 0 for its lock, as in list_bl.h.  Its proxy
tag takes bit 1.  The engine is unchanged.  hlist_nulls has a similar
conflict: its end markers use bit 0, and a bit-1 tag would match the
odd ones.  It would need its own encoding.

Background
==========

I have presented this work at LPC [1] and uploaded an article [2]
detailing the idea as a defensive publication.  There are no patent
claims on this work.

I considered various alternatives: Paul McKenney's "existence
guarantees" work (2015), seqlock, rwlocks, RLU, MV-RLU and k-CAS.  The
paper discusses them all.  RCU pseudo-transactions performed better than
these alternatives in my benchmarks.  They have a smaller cache
footprint, and fewer instructions on the read-side fast path.

I have applied this to a partial port of the dentry cache to userspace,
and compared it with a straight userspace port of the current kernel
scheme.  Under concurrent renames, the rcu_txn variant is up to 6.75x
faster for a reverse walk.  Under a leaf name exchange workload, its
writer throughput is up to 21.56x higher, when scaling to 8 writers with
184 concurrent readers.  The LPC slides [1] have the details.

About the development process of this feature: I have used an LLM coding
assistant throughout the development of this feature. The novel
ideas are my own, and I have carefully followed its progress, guided it
towards acceptable solutions when it was hitting walls, and reviewed the
resulting code.

Origin story: I came up with this idea while working on a userspace RCU
trie data structure, which I named Fractal Trie (still in development).
I needed to publish parent/child pointer updates atomically, on nodes
that the application controls.  These nodes were not mine to reallocate.

The patches
===========

This series ports rcu_txn from liburcu to the Linux kernel.  It is
based on the dev branch of Paul McKenney's -rcu tree [6].  That branch
has the atomic SRCU series [5] queued, and the SRCU fix that this
series needs [7].  These are its patches:

- Patch 1: the engine.  It switches a set of slots at one store.
- Patch 2: KUnit tests of the engine.  They stage the three steps of
           a commit by hand, to check what a reader sees between
           them.
- Patch 3: CONFIG_DEBUG_RCU_TXN.  Without it, the engine cannot
           notice a caller that fails to exclude the other writers.
           The option checks this, as far as it can, and how one
           writer uses the API.
- Patch 4: a test of commit and cancel under a raw spinlock and a
           bit spinlock, so that a table with hlist_bl buckets can
           commit under its bucket lock.
- Patch 5: resolve sections, on atomic SRCU.  A writer can then wait
           for the readers of a descriptor without sleeping, and
           reuse it without waiting for an RCU grace period.
- Patch 6: local transactions, from a per-CPU pool of descriptors.
           A small transaction can then not fail for want of memory.
- Patch 7: tests of the pool from several CPUs, from hardirq, and
           against readers in NMI.
- Patch 8: rcu_txn_hlist.  Its edits compose in one commit, on one
           bucket or on many, and with the edits of another structure.
- Patch 9: rcu_txn_list, a doubly-linked list that readers walk in
           both directions.  Its single operations are local
           transactions, so they cannot fail.
- Patch 10: a stress test of one list writer against concurrent
            readers.
- Patch 11: the page in Documentation/RCU.
- Patch 12: a change to the kernel memory model.  A grace period then
            bounds a plain load of an RCU read-side critical
            section.
- Patch 13: 37 litmus tests.  They model the commit, the reader and
            the reuse of a descriptor with the Linux kernel memory
            model.
- Patches 14-15: two cache samples.  Each composes a hash table and
                 a list kept newest first.  The first uses a single
                 mutex.  In the second, a writer finds the nodes of
                 its update under RCU.  It then takes a lock per
                 node, and validates what it found with the locks
                 held.

The new C files are licensed under LGPL-2.1-or-later, as the userspace
rcu_txn in liburcu is, so that code can be shared between the two.

Testing
=======

This is what was run:

- KUnit: the suite has 99 cases.  It passes on x86_64 under QEMU/KVM
  with 4 CPUs.  The kernel has PROVE_LOCKING, PROVE_RAW_LOCK_NESTING,
  DEBUG_ATOMIC_SLEEP and DEBUG_RCU_TXN.  It passes with and without
  PREEMPT_RT.  With PREEMPT_RT, one case is skipped: local_nest.  It
  holds a local handle in a softirq hrtimer, and such a timer runs in
  a thread there.  Without DEBUG_RCU_TXN, 22 cases are skipped.

- Litmus: herd7 7.58 gives each of the 37 tests the result that its
  header states, with the model change of patch 12.  Without it, two
  tests, RCU-txn+recycle and RCU-txn+recycle+own-section, report a data
  race.  So do RCU+sync+handoff and RCU+sync+handoff+after, the tests of
  patch 12.  The other litmus tests of the tree give the same results
  with and without patch 12.

- KASAN and KCSAN: the suite passes under each, on x86_64 under
  QEMU/KVM.  KASAN reported nothing.  KCSAN reported two races in
  kernel/smp.c, on the flags of a call_single_data.
  smp_call_function_single_async() reads them with a plain load while
  the IPI handler clears them.  The tests of patch 7 trigger this
  with their repeated IPIs.

- Samples: each was loaded as a module for 3 seconds (duration_ms=3000),
  then unloaded, with PROVE_LOCKING and DEBUG_RCU_TXN, with and without
  PREEMPT_RT.  They reported no bad lookup, and no disagreement between
  the hash table and the list.  The thread that reads both
  structures reported no error.

I'd specifically like feedback on
=================================

- Where this should live (kernel/rcu/, lib/?).

- Subsystems where this could apply.

- The single SRCU domain of the resolve sections (patch 5).  Writers
  that hold unrelated locks still wait for each other when they steal.

- The write-side cost (see "Costs").  Part of it is cache misses on
  the descriptors of the pool.  A descriptor sized for the common case
  would touch fewer cache lines.

- The change to the kernel memory model (patch 12).  A grace period
  should bound the plain loads of the critical sections that it waits
  for.  herd7 reports a data race when a process other than the one
  that waited for the grace period stores to the object.  A
  descriptor that goes back to its pool has this shape: a callback
  marks its batch done, and the owning CPU reuses it.  Patch 12 has
  the tests, the diagram and the one-line change.  Is the change right
  for the model?

Changes since v1
================

Thanks to Puranjay Mohan for the review of v1 [3].  These are the
changes:

- The single (_rcu) operations of rcu_txn_list no longer allocate.  They
  take no gfp_t and return void.  A removal on a teardown path had no
  way to handle -ENOMEM.  Patches 5, 6 and 9 do this, with resolve
  sections and local transactions.

  Two things differ from what my replies to v1 announced.  The sections
  are on atomic SRCU, not on per-CPU counters.  Paul McKenney suggested
  atomic SRCU for the resolve sections [4].  Atomic SRCU does about what
  those counters would do, but it is a maintained kernel API, not a
  custom copy.  A pool has 64 descriptors of 8 records, not 16 of 6.  In
  bursts, a pool capped at 64 descriptors was faster than one capped at
  16, and one capped at 256 was no faster.  A move of rcu_txn_list
  records 6, so 8 records leave room for an add (2 records) in the same
  transaction.  A delete (3 records) does not fit.

- The Bloom filter patch is dropped.  It doubled the size of a
  descriptor that holds 8 to 10 records.  No user in the series
  records enough slots to need it.

- rcu_txn_hlist:
  - a removed node is unhashed, with a NULL pprev, as after
    hlist_del_init_rcu().  rcu_txn_hlist_unhashed() tests it.  An
    edit anchored on an unhashed node, a second delete included,
    reports through CHECK_DATA_CORRUPTION() and is skipped;
  - an add also records the pprev of the new node.  So a cancelled
    or failed add leaves the node unhashed;
  - a delete or a replace of an _rcu form stores the NULL pprev last,
    with a store-release.  A reader that finds the node unhashed, then
    orders its next load, finds it unlinked too;
  - the header says which slots each operation reads and writes.  A
    caller can lock per node rather than per bucket.

- Once a record of a transaction fails for want of memory, a later
  edit of the hlist or of the list may find a node in its old state.
  That edit is then skipped without a warning, as it is not a bug of
  the caller.  The commit still returns -ENOMEM.

- An allocated descriptor is always freed with kfree_rcu().  A
  kfree() under a raw spinlock could take a spinlock_t in SLUB,
  which lockdep reports.  The atomic-context test now covers this.

- An allocated descriptor starts on a cache-line boundary.

- CONFIG_DEBUG_RCU_TXN:
  - rcu_txn_record_chain() checks the new value for the tag when it
    chains onto a record, as rcu_txn_record() does;
  - the owner of a handle is a task and a context level, not a task
    alone;
  - its Kconfig entry moves to lib/Kconfig.debug.

- rcu_txn_adopt() is removed.  It had no user.

- rcu_txn_list:
  - the header names what a move keeps (per-node coherence) and what
    it does not (per-walk coherence).  It gives the sequence that
    keeps per-walk coherence: delete, wait for a grace period, add.
    Patch 9 has the details;
  - the move forms document that a node cannot move to another list;
  - rcu_txn_dereference_acquire() is added, with
    rcu_txn_list_next_acquire_rcu() and _prev_acquire_rcu().  A
    reader that loads both links of one node uses them for the first
    load.  Both samples do;
  - rcu_txn_list_first_or_null_rcu() and _last_or_null_rcu() replace
    the _entry_rcu() forms, which returned the head of an empty
    list;
  - a delete or a replace marks the removed node as unlinked.
    rcu_txn_list_unlinked() tests it.  An operation on an unlinked
    node reports through CHECK_DATA_CORRUPTION() and is skipped;
  - an add builds the links of its new node only once its records are
    made;
  - the header says that moves repeated during a walk can keep it
    from ending.  A walker that must end caps its steps, or its
    writers move a node in three steps.

- The concurrent list test counts a prev that reaches the head as a
  torn insertion.  Its readers stop through a KUnit action, so a
  failed assertion in the writer cannot free what they walk.  Its
  readers now cross-check the two directions during deletes too.
  They count the loads that went through a proxy, and the test
  requires some when more than one CPU is online.

- Litmus tests: there are 37 tests, up from 21.  Most readers now model
  the resolve section, and load the record through the proxy, as
  __rcu_txn_proxy_resolve() does.  The new tests model the reuse of a
  descriptor and the steal.  RCU-txn+recycle+own-section shows that a
  resolve section protects the descriptor alone, with no RCU read-side
  critical section around it: it disables interrupts.  The stores to a
  record and the loads of the group and of the target are plain, as in
  the code.  Patch 12 is new.  It changes the kernel memory model, so
  that herd7 accepts the plain loads of RCU-txn+recycle and
  RCU-txn+recycle+own-section.

- Samples:
  - each operation of at most 8 records runs as a local transaction.
    So a deletion cannot fail;
  - the mutex sample reserves its records before an insertion, and
    gives up the insertion if that fails.  Its commit then cannot
    fail;
  - an eviction unlinks the tail only while it is still the tail;
  - the per-node lock sample tests deadness with the unhashed hlist
    node, instead of a flag;
  - a second chance counts only when the node moved;
  - an allocation failure, a bad lookup and a hash/LRU disagreement
    are reported apart;
  - a thread that could not start fails the module load;
  - one more thread reads both structures.  It checks that an entry
    of the list is in the hash table until a commit unlinks it from
    both.

- The order of the patches changed.  The atomic-context test, the
  resolve sections and the pool now come before the hlist and the
  list.

- Commit messages and comments are rewritten in shorter sentences.

- The series is rebased on the dev branch of the -rcu tree.

Enjoy!

Mathieu

References:
[1] "RCU Pseudo-Transactions: Bridging the gap between RCU and STM",
    Mathieu Desnoyers,
    Linux Plumbers Conference 2026 Refereed Track, October 2026.
    https://lpc.events/event/20/contributions/2348/

[2] "RCU Pseudo-Transactions and the Single-Writer Flip-Latch:
    Atomic Multi-Slot Publication for Read-Copy-Update Data Structures",
    Mathieu Desnoyers, October 2026.
    https://www.efficios.com/pub/rcu-txn/mathieu-desnoyers-rcu-pseudo-transactions.pdf

[3] v1: https://lore.kernel.org/all/20261016133319.433617-1-mathieu.desnoyers@efficios.com/

[4] https://lore.kernel.org/all/853d8469-94a4-4b33-a0d5-d6d2138fe3ef@paulmck-laptop/

[5] https://lore.kernel.org/all/20261112133731.127221-1-mathieu.desnoyers@efficios.com/

[6] https://git.kernel.org/pub/scm/linux/kernel/git/paulmck/linux-rcu.git/log/?h=dev

[7] https://lore.kernel.org/all/20261214144320.764419-1-mathieu.desnoyers@efficios.com/

Mathieu Desnoyers (15):
  rcu_txn: Add single-writer RCU pseudo-transactions
  rcu_txn: Add KUnit tests
  rcu_txn: Add CONFIG_DEBUG_RCU_TXN
  rcu_txn: Test a commit from atomic context
  rcu_txn: Resolve proxies within resolve sections
  rcu_txn: Add local transactions, from a per-CPU pool of descriptors
  rcu_txn: Test local transactions from several CPUs and from hardirq
  rcu_txn: Add an hlist edited through transactions
  rcu_txn: Add a doubly-linked list coherent in both directions
  rcu_txn: Test a list writer against concurrent readers
  Documentation/RCU: Describe RCU pseudo-transactions
  tools/memory-model: Let a grace period bound a plain load
  Documentation/litmus-tests: Add RCU pseudo-transaction tests
  samples: Add a cache on RCU pseudo-transactions under one mutex
  samples: Add a cache on RCU pseudo-transactions with a lock per node

 Documentation/RCU/index.rst                   |    1 +
 Documentation/RCU/rcu_txn.rst                 |  423 ++
 Documentation/litmus-tests/README             |  123 +
 .../rcu/RCU+sync+handoff+after.litmus         |   57 +
 .../litmus-tests/rcu/RCU+sync+handoff.litmus  |   56 +
 .../rcu/RCU-txn+install+once-install.litmus   |   64 +
 .../litmus-tests/rcu/RCU-txn+install.litmus   |   95 +
 .../RCU-txn+list+step-back+once-flip.litmus   |   83 +
 .../RCU-txn+list+step-back+once-settle.litmus |   84 +
 .../rcu/RCU-txn+list+step-back.litmus         |  103 +
 ...-txn+monotonic+acquire+once-resolve.litmus |   86 +
 .../rcu/RCU-txn+monotonic+acquire.litmus      |   90 +
 .../RCU-txn+monotonic+dep+once-flip.litmus    |   84 +
 .../RCU-txn+monotonic+dep+once-settle.litmus  |   85 +
 ...U-txn+monotonic+dep+rev+once-settle.litmus |   85 +
 .../rcu/RCU-txn+monotonic+dep+rev.litmus      |   89 +
 .../rcu/RCU-txn+monotonic+dep.litmus          |  110 +
 .../rcu/RCU-txn+monotonic+rmb.litmus          |   87 +
 .../rcu/RCU-txn+monotonic+unordered.litmus    |   90 +
 .../rcu/RCU-txn+publish+once-install.litmus   |   69 +
 .../rcu/RCU-txn+publish+once-settle.litmus    |   68 +
 .../litmus-tests/rcu/RCU-txn+publish.litmus   |   81 +
 .../rcu/RCU-txn+recycle+nosync.litmus         |   77 +
 .../rcu/RCU-txn+recycle+once-mark.litmus      |   80 +
 ...CU-txn+recycle+own-section+noirqoff.litmus |   78 +
 .../rcu/RCU-txn+recycle+own-section.litmus    |   86 +
 .../litmus-tests/rcu/RCU-txn+recycle.litmus   |   96 +
 .../rcu/RCU-txn+remove+nolock.litmus          |   80 +
 .../rcu/RCU-txn+remove+nosync.litmus          |   73 +
 .../rcu/RCU-txn+remove+once-install.litmus    |   74 +
 .../litmus-tests/rcu/RCU-txn+remove.litmus    |   81 +
 ...CU-txn+reuse+monotonic+once-install.litmus |   82 +
 .../rcu/RCU-txn+reuse+monotonic.litmus        |   89 +
 .../rcu/RCU-txn+steal+noreload.litmus         |   67 +
 .../rcu/RCU-txn+steal+nosync.litmus           |   66 +
 .../rcu/RCU-txn+steal+reuse+nosync.litmus     |   86 +
 .../rcu/RCU-txn+steal+reuse.litmus            |   99 +
 .../litmus-tests/rcu/RCU-txn+steal.litmus     |   80 +
 .../rcu/RCU-txn+sync+free+nosync.litmus       |   64 +
 .../RCU-txn+sync+free+section+noreload.litmus |   67 +
 .../rcu/RCU-txn+sync+free+section.litmus      |   70 +
 .../litmus-tests/rcu/RCU-txn+sync+free.litmus |   69 +
 MAINTAINERS                                   |   11 +
 include/linux/rcu_txn.h                       | 1157 ++++
 include/linux/rcu_txn_hlist.h                 |  674 ++
 include/linux/rcu_txn_list.h                  | 1003 +++
 lib/Kconfig                                   |    3 +
 lib/Kconfig.debug                             |   33 +
 lib/Makefile                                  |    2 +
 lib/rcu_txn.c                                 |  880 +++
 lib/rcu_txn_internal.h                        |  231 +
 lib/tests/Makefile                            |    1 +
 lib/tests/rcu_txn_kunit.c                     | 5696 +++++++++++++++++
 samples/Kconfig                               |   13 +
 samples/Makefile                              |    1 +
 samples/rcu_txn/Makefile                      |    2 +
 samples/rcu_txn/rcu_txn_cache_mutex.c         |  457 ++
 samples/rcu_txn/rcu_txn_cache_node_lock.c     |  872 +++
 tools/memory-model/linux-kernel.cat           |    1 +
 59 files changed, 14714 insertions(+)
 create mode 100644 Documentation/RCU/rcu_txn.rst
 create mode 100644 Documentation/litmus-tests/rcu/RCU+sync+handoff+after.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU+sync+handoff.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+install+once-install.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+install.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+list+step-back+once-flip.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+list+step-back+once-settle.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+list+step-back.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+monotonic+acquire+once-resolve.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+monotonic+acquire.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+once-flip.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+once-settle.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+rev+once-settle.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+rev.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+monotonic+rmb.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+monotonic+unordered.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+publish+once-install.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+publish+once-settle.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+publish.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+recycle+nosync.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+recycle+once-mark.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+recycle+own-section+noirqoff.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+recycle+own-section.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+recycle.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+remove+nolock.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+remove+nosync.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+remove+once-install.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+remove.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+reuse+monotonic+once-install.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+reuse+monotonic.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+steal+noreload.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+steal+nosync.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+steal+reuse+nosync.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+steal+reuse.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+steal.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+sync+free+nosync.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+sync+free+section+noreload.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+sync+free+section.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-txn+sync+free.litmus
 create mode 100644 include/linux/rcu_txn.h
 create mode 100644 include/linux/rcu_txn_hlist.h
 create mode 100644 include/linux/rcu_txn_list.h
 create mode 100644 lib/rcu_txn.c
 create mode 100644 lib/rcu_txn_internal.h
 create mode 100644 lib/tests/rcu_txn_kunit.c
 create mode 100644 samples/rcu_txn/Makefile
 create mode 100644 samples/rcu_txn/rcu_txn_cache_mutex.c
 create mode 100644 samples/rcu_txn/rcu_txn_cache_node_lock.c


base-commit: e13d2db252dd893641ec46a0673e464c31569b9d
-- 
2.47.3

