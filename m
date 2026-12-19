Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695562;
	b=jw9bcYRSdc7KU0AE0f1R6b8VK8/CcAoMxbf91RVuFTx4bMMGf92bE1cmRO9PBM0sjAj2
	 a/FcjK+s6d2H3lyjyt7DNs3d+BNsdQcANRS37Pib86LStsf8p/Gi7xy8Ghz1MsLKm6us5
	 BoiFOBe81cKGIrUG5n939aVwuDCLhnCaEbA0LNGxexcXYARGPbS6zf0caZIp9MIXExu2R
	 MhLbDpJe6qP6HIt0tFV4y15Brv9n1BoJE8a51QO88+d44aQO2ivhlSnVXESLrm9mihk5N
	 83yCh1G5LdDymnQ3Nw9qXlrYy8obOJvx3fadq6MxohXid3bp+Ok2qUlqja1NFg23bYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695562;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s7X6/u9lEJ5OCo6VUXbE3gItotqpOkEKokmL0vE8Iu8=;
	b=OVg9AaxslYGFTz87b2wLyqdDxq8kPworcCwnls3SqdvkjE64tamc6b0BOExVCi78sJ2v
	 9qASVkZplSR5SNdrk6dkAq97lh8HJeDpBg4dcUcZM2YhxGsQcl7aKaUPkA9XLwIm8zLqP
	 NliG2fBcMidFIzqTu9XF85Lpa/M+WBlNsdVpHUN2FMeRKbGM7c5jDPetMYWWbXln/boKF
	 T7va/jk94Bun8KHmKS/rHHyp+MwgTeJE/thQtW/YoGRiofmdFMXIbkYqlptUy68V4O7I/
	 nHr3pY8NTn6lRfMQ+WvM/9ZqMVOaVhiEVxGu6cPW7cLdlIR/Dp+Zl7Gc10wplpf/F2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=qMbV+T74;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC50E606A6B9;
	Sat, 19 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC50E606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=qMbV+T74
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695557;
	bh=s7X6/u9lEJ5OCo6VUXbE3gItotqpOkEKokmL0vE8Iu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=qMbV+T74xV8IWpbeZK3BnU/NJyAWrx7mdRJhDUisixiIfsIAqVjecc+GEpJH8b933
	 hF269V7FAT32S88R6trqK85rU+KquuJvDu7Zb6gyNNrR26LwFpVWq7+I+R2DAqH3ZK
	 UWeQWRjBhvkmlggEL+oMUJooQ5il5N1TI3VIFEq77Sus+UKju6jDq41JheOHVSFtHD
	 A4LvoDhODp4iQf8Ccmp/QlpJ6m4w9iMvhKTCP/zht9TzVZPS90omJtq/dQzgv7TBkc
	 8VhC28IxIthxtKEOsgLQFPkQtpFWkARJI02+/0iadfp7lVmOirPH4L3BsUetrs0oHe
	 7pt/VWP0sDsgw==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DN61ySzj9Y;
	Sat, 19 Dec 2026 10:52:36 -0500 (EST)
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
Subject: [RFC PATCH v2 13/15] Documentation/litmus-tests: Add RCU pseudo-transaction tests
Date: Sat, 19 Dec 2026 10:52:26 -0500
Message-ID: <20261219155230.1085431-14-mathieu.desnoyers@efficios.com>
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

RCU pseudo-transactions rely on memory ordering.  Each step of a
commit is a store-release.  It pairs with the reader's load-acquire,
or with its rcu_dereference() for the settle.  A reader resolves a
proxy within a resolve section.  A descriptor is freed or reused only
after a grace period, or after a wait for the resolve sections.  Model
these rules with the Linux kernel memory model (tools/memory-model).
herd7 then checks each rule over every execution that the model
allows.

Add 37 litmus tests.  15 of them model the code.  Each one states an
outcome that the code must forbid.  They cover these cases:

 - a commit, from the install to the settle;
 - the free of a descriptor after a grace period;
 - a reader that loads two slots of one transaction;
 - a reader that steps back in an rcu_txn_list;
 - the reuse of a descriptor from a per-CPU pool, after a grace period
   or after a steal.

Documentation/litmus-tests/README describes each test.

The other 22 tests are error-injection variants.  Each variant drops one
ordering or one step that its test relies on.  herd7 must then find the
outcome possible.  This shows that the result depends on what was
dropped.  The suffix of a variant names what it drops:

 - +once-*: a store-release becomes WRITE_ONCE(), or a load-acquire
   becomes READ_ONCE();
 - +nosync: the grace period, or the wait of a steal;
 - +noreload: the second load of the slot, within the resolve section;
 - +nolock: the reader's RCU read-side critical section;
 - +noirqoff: the interrupts disabled within the resolve section;
 - +unordered: the dependency or the smp_rmb() between the reader's two
   slots, and the load-acquire of its first load.

The flip is a store-release.  A reader loads the selector with a
load-acquire.  Without it, a reader of two slots can resolve the first
to its new target, then find the second old.
RCU-txn+monotonic+acquire+once-resolve shows this.  Some tests still
pass without the load-acquire, but the code needs it.  The selector is 0
or 1, and a compiler may turn proxy->ptr[sel] into a branch, which
orders no later load.

The models differ from the code in these ways:

 - A record is three variables.  Litmus C has no arrays, so the selector
   holds the address of the chosen target, not an index.  The reader
   loads the record through the proxy, as __rcu_txn_proxy_resolve()
   does.  The loads of the group and of the target are plain, as in the
   code.  See the header of RCU-txn+install.
 - The RCU-txn+monotonic+* and RCU-txn+list+step-back* tests resolve
   two slots whose records share one selector.  Their reader branches
   on the selector, has no resolve section, and loads its second slot
   once.  The header of RCU-txn+monotonic+dep says why, and why the
   result still holds for the code.
 - herd7 has no interrupts and no synchronize_srcu_atomic().  A resolve
   section is a plain SRCU read-side critical section.  A steal waits
   with synchronize_srcu(), which waits for the same readers.  Where a
   reader holds no RCU read-side critical section of its own, an
   rcu_read_lock() around the resolve section stands for the interrupts
   disabled.
 - kfree_rcu() and call_rcu_hurry() are not modeled.  The writer waits
   for the grace period, then does what the callback does.

In the tests of the reuse, the stores to a record and the reader's loads
of it are plain, as in the code.  In RCU-txn+recycle and
RCU-txn+recycle+own-section, the stores run in another process than the
one that waited for the grace period.  This is the owning CPU, which
finds the batch marked done.  These two tests rely on
"tools/memory-model: Let a grace period bound a plain load" for this
hand-off.  Without it, herd7 reports a data race between the reader's
loads of the record and the reuse.

List the tests in Documentation/litmus-tests/README.  Say how to run
them in Documentation/RCU/rcu_txn.rst.  Point the comments on resolve
sections and on local transactions, in include/linux/rcu_txn.h and
lib/rcu_txn.c, to them.  Add the tests to the MAINTAINERS entry.

herd7 7.58 (tools/memory-model, linux-kernel.cfg) gives each of the 37
tests the result that its header states.  This is Never for the 15 tests
and Sometimes for the 22 variants.  13 variants also report a data race,
and their headers say so.  In each one, a plain store to the record runs
while a reader reads the record, because of what the variant drops.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 Documentation/RCU/rcu_txn.rst                 |  12 ++
 Documentation/litmus-tests/README             | 111 ++++++++++++++++++
 .../rcu/RCU-txn+install+once-install.litmus   |  64 ++++++++++
 .../litmus-tests/rcu/RCU-txn+install.litmus   |  95 +++++++++++++++
 .../RCU-txn+list+step-back+once-flip.litmus   |  83 +++++++++++++
 .../RCU-txn+list+step-back+once-settle.litmus |  84 +++++++++++++
 .../rcu/RCU-txn+list+step-back.litmus         | 103 ++++++++++++++++
 ...-txn+monotonic+acquire+once-resolve.litmus |  86 ++++++++++++++
 .../rcu/RCU-txn+monotonic+acquire.litmus      |  90 ++++++++++++++
 .../RCU-txn+monotonic+dep+once-flip.litmus    |  84 +++++++++++++
 .../RCU-txn+monotonic+dep+once-settle.litmus  |  85 ++++++++++++++
 ...U-txn+monotonic+dep+rev+once-settle.litmus |  85 ++++++++++++++
 .../rcu/RCU-txn+monotonic+dep+rev.litmus      |  89 ++++++++++++++
 .../rcu/RCU-txn+monotonic+dep.litmus          | 110 +++++++++++++++++
 .../rcu/RCU-txn+monotonic+rmb.litmus          |  87 ++++++++++++++
 .../rcu/RCU-txn+monotonic+unordered.litmus    |  90 ++++++++++++++
 .../rcu/RCU-txn+publish+once-install.litmus   |  69 +++++++++++
 .../rcu/RCU-txn+publish+once-settle.litmus    |  68 +++++++++++
 .../litmus-tests/rcu/RCU-txn+publish.litmus   |  81 +++++++++++++
 .../rcu/RCU-txn+recycle+nosync.litmus         |  77 ++++++++++++
 .../rcu/RCU-txn+recycle+once-mark.litmus      |  80 +++++++++++++
 ...CU-txn+recycle+own-section+noirqoff.litmus |  78 ++++++++++++
 .../rcu/RCU-txn+recycle+own-section.litmus    |  86 ++++++++++++++
 .../litmus-tests/rcu/RCU-txn+recycle.litmus   |  96 +++++++++++++++
 .../rcu/RCU-txn+remove+nolock.litmus          |  80 +++++++++++++
 .../rcu/RCU-txn+remove+nosync.litmus          |  73 ++++++++++++
 .../rcu/RCU-txn+remove+once-install.litmus    |  74 ++++++++++++
 .../litmus-tests/rcu/RCU-txn+remove.litmus    |  81 +++++++++++++
 ...CU-txn+reuse+monotonic+once-install.litmus |  82 +++++++++++++
 .../rcu/RCU-txn+reuse+monotonic.litmus        |  89 ++++++++++++++
 .../rcu/RCU-txn+steal+noreload.litmus         |  67 +++++++++++
 .../rcu/RCU-txn+steal+nosync.litmus           |  66 +++++++++++
 .../rcu/RCU-txn+steal+reuse+nosync.litmus     |  86 ++++++++++++++
 .../rcu/RCU-txn+steal+reuse.litmus            |  99 ++++++++++++++++
 .../litmus-tests/rcu/RCU-txn+steal.litmus     |  80 +++++++++++++
 .../rcu/RCU-txn+sync+free+nosync.litmus       |  64 ++++++++++
 .../RCU-txn+sync+free+section+noreload.litmus |  67 +++++++++++
 .../rcu/RCU-txn+sync+free+section.litmus      |  70 +++++++++++
 .../litmus-tests/rcu/RCU-txn+sync+free.litmus |  69 +++++++++++
 MAINTAINERS                                   |   1 +
 include/linux/rcu_txn.h                       |   3 +-
 lib/rcu_txn.c                                 |   9 +-
 42 files changed, 3151 insertions(+), 2 deletions(-)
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

diff --git a/Documentation/RCU/rcu_txn.rst b/Documentation/RCU/rcu_txn.rst
index 04d3b6d49996..8f24e685451b 100644
--- a/Documentation/RCU/rcu_txn.rst
+++ b/Documentation/RCU/rcu_txn.rst
@@ -375,6 +375,18 @@ Run it with::
 		--kconfig_add CONFIG_DEBUG_ATOMIC_SLEEP=y \
 		'rcu_txn*'
 
+The litmus tests ``Documentation/litmus-tests/rcu/RCU-txn+*.litmus`` check
+memory ordering with the Linux kernel memory model.  They cover a commit,
+resolve sections, the reuse of a descriptor and ``rcu_txn_list``.
+``Documentation/litmus-tests/README`` describes them and their
+error-injection variants.  herd7 takes several minutes on some of them,
+longer than the default timeout of one minute.
+Install herd7 as ``tools/memory-model/README`` says, then run::
+
+	cd tools/memory-model
+	scripts/checktheselitmus.sh --timeout 1h -- \
+		../../Documentation/litmus-tests/rcu/RCU-txn+*.litmus
+
 API
 ===
 
diff --git a/Documentation/litmus-tests/README b/Documentation/litmus-tests/README
index 7207bd73133b..50cb23036641 100644
--- a/Documentation/litmus-tests/README
+++ b/Documentation/litmus-tests/README
@@ -91,6 +91,117 @@ RCU+sync+handoff+after.litmus
     critical section that begins after it.  This holds even when a
     process other than the one that waited does the store.
 
+The RCU-txn tests model RCU pseudo-transactions (include/linux/rcu_txn.h).
+A reader resolves a proxy as rcu_txn_dereference() does: it enters a
+resolve section, then loads the slot again with a load-acquire.  It loads
+the record through the proxy, as __rcu_txn_proxy_resolve() does: see
+RCU-txn+install.  The loads of the group and of the target are plain, and
+the load of the selector is a load-acquire.  Some tests differ from this:
+
+  - The RCU-txn+monotonic+* and RCU-txn+list+step-back* tests resolve two
+    slots whose records share one selector.  Their reader branches on the
+    selector, then loads the old or the new target from the record, not
+    through the proxy.  To keep herd7 fast, it has no resolve section, and
+    it loads its second slot once.  The header of RCU-txn+monotonic+dep
+    says why the result still holds.
+  - RCU-txn+steal+reuse and RCU-txn+reuse+monotonic resolve slot a only.
+    Their reader loads slot b without resolving it.  It must find the
+    proxy or the new target there.
+  - The +noreload variants drop the second load on purpose.
+
+RCU-txn+install.litmus
+    Demonstrates that the install of an RCU pseudo-transaction
+    (include/linux/rcu_txn.h) publishes its record: a reader that finds a
+    proxy reads the record initialized.
+
+RCU-txn+monotonic+dep.litmus
+RCU-txn+monotonic+acquire.litmus
+RCU-txn+monotonic+rmb.litmus
+    Demonstrate that the slots of one RCU pseudo-transaction resolve old,
+    then new.  They never resolve new, then old.  The reader orders its
+    two loads in one of three ways:
+     - the second load depends on the first (+dep);
+     - the reader loads the first slot as rcu_txn_dereference_acquire()
+       does: a load-acquire, then rcu_txn_resolve() (+acquire);
+     - the reader calls smp_rmb() between its two rcu_txn_dereference()
+       (+rmb).
+
+RCU-txn+monotonic+dep+rev.litmus
+    As RCU-txn+monotonic+dep, but the writer records the two slots in
+    the other order.
+
+RCU-txn+list+step-back.litmus
+    Demonstrates that a reader of an rcu_txn_list never skips a node that
+    is being inserted.  The reader steps forward onto the node, forward
+    again onto its successor, then back.  It comes back to the inserted
+    node, not to its predecessor.  The test has the shape of
+    RCU-txn+monotonic+dep, with the names of a list.
+    NOTE: herd7 took 5 to 7 minutes on each of the +monotonic+dep* and
+    +list+step-back* tests, in testing.
+
+RCU-txn+sync+free.litmus
+RCU-txn+sync+free+section.litmus
+    Demonstrate that a reader never reads the record of an RCU
+    pseudo-transaction once it is freed after a grace period.  The reader
+    reads the record within a resolve section only.  In +section, the
+    reader has no other RCU read-side critical section.
+
+RCU-txn+publish.litmus
+RCU-txn+remove.litmus
+    Demonstrate RCU pseudo-transactions end to end, with the writer doing
+    every step.  A reader sees the record initialized and a published
+    object built.  It never reads a removed object or the record once they
+    are freed after a grace period.
+
+RCU-txn+steal.litmus
+RCU-txn+steal+reuse.litmus
+    Demonstrate that a reader never reads the record of a local
+    transaction's descriptor once it is stolen and reused.  A pool
+    steals its descriptors back when it runs out.  A steal does not wait
+    for a grace period.  It waits for the resolve sections in flight.  In
+    +reuse, a second transaction reuses the descriptor and installs the
+    same proxy in slot a again.
+
+RCU-txn+recycle.litmus
+    Demonstrates that a reader never reads the record of a local
+    transaction's descriptor once its CPU reuses it.  The descriptor goes
+    back to the pool of its CPU a grace period after its settle.
+
+RCU-txn+recycle+own-section.litmus
+    The same, with a reader that holds no RCU read-side critical section
+    around the resolve section.  The resolve section is an RCU read-side
+    critical section of its own, because it disables interrupts.  herd7
+    has no interrupts, so rcu_read_lock() stands for them.
+
+RCU-txn+reuse+monotonic.litmus
+    Demonstrates that a transaction on a reused descriptor still resolves
+    old, then new.  The selector of the descriptor holds 1 from its
+    earlier transaction.  The writer stores 0 to it again before the
+    install.
+
+RCU-txn+*+once-*.litmus
+RCU-txn+monotonic+unordered.litmus
+RCU-txn+remove+nolock.litmus
+RCU-txn+remove+nosync.litmus
+RCU-txn+sync+free+nosync.litmus
+RCU-txn+sync+free+section+noreload.litmus
+RCU-txn+steal+noreload.litmus
+RCU-txn+steal+nosync.litmus
+RCU-txn+steal+reuse+nosync.litmus
+RCU-txn+recycle+nosync.litmus
+RCU-txn+recycle+own-section+noirqoff.litmus
+    Error injection into the above RCU-txn tests.  Each variant drops one
+    ordering, or one step, that its test relies on.  herd7 then finds the
+    outcome possible.  This shows that the model catches the missing
+    ordering or step.  Two variants drop more than one.
+    RCU-txn+recycle+once-mark drops a pair: the store-release that marks
+    a batch of descriptors done, and the load-acquire of that mark.  This
+    pair orders the plain stores of the reuse after the grace period.
+    RCU-txn+monotonic+unordered drops every order between the reader's
+    two slots: the dependency, the smp_rmb() and the load-acquire of the
+    first load.  Where a variant lets a plain store to the record run
+    while a reader reads the record, herd7 also reports a data race.
+
 SRCU (/srcu directory)
 ----------------------
 
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+install+once-install.litmus b/Documentation/litmus-tests/rcu/RCU-txn+install+once-install.litmus
new file mode 100644
index 000000000000..1304f32b5efa
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+install+once-install.litmus
@@ -0,0 +1,64 @@
+C RCU-txn+install+once-install
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * Without the store-release of the install, a reader can find the proxy
+ * before the record it points at is written.  herd7 also reports a data
+ * race between the writer's plain stores to the record and the reader.
+ *
+ * Error injection into RCU-txn+install.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &jv;
+int *rg = &junk;
+int *ro = &junk;
+int *rn = &junk;
+int o = 1;
+int n = 1;
+int *a = &o;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *o, int *n)
+{
+	*sel = ro;			// __rcu_txn_group_init()
+	*ro = o;			// __rcu_txn_record_set()
+	*rn = n;
+	*rg = sel;			// __rcu_txn_record_install(): r->group,
+	WRITE_ONCE(*a, rg);		// then the proxy, unordered
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {			// a proxy
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:r2=jv \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+install.litmus b/Documentation/litmus-tests/rcu/RCU-txn+install.litmus
new file mode 100644
index 000000000000..3f6cdff894ec
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+install.litmus
@@ -0,0 +1,95 @@
+C RCU-txn+install
+
+(*
+ * Result: Never
+ *
+ * The install of a proxy publishes its record.  A reader that finds the
+ * proxy in the slot reads the record's group, the selector's initial 0 and
+ * the record's old target.  It never reads what was there before.
+ *
+ * The reader is rcu_txn_dereference().  It loads the slot and tests the
+ * value.  For a proxy, it enters a resolve section and loads the slot
+ * again, with a load-acquire.  It resolves what the slot holds then.  See
+ * __rcu_txn_resolve_slow().  A resolve section is an atomic SRCU read-side
+ * critical section with interrupts disabled.  herd7 has no interrupts, so
+ * it is a plain SRCU one here.
+ *
+ * The record is modeled by three variables.  rg holds its group, which is
+ * the address of the selector.  ro and rn hold its old and new targets.
+ * When the slot holds the proxy, it holds the address of rg.  The reader's
+ * tag test compares the loaded value with that address.  Before the writer
+ * runs, each of these variables holds garbage: junk, or jv for the
+ * selector.
+ *
+ * The reader resolves the proxy as __rcu_txn_proxy_resolve() does.  It
+ * loads the proxy's group, then the selector through it with a
+ * load-acquire, then the target that the selector picks.  Each load of the
+ * record depends on the address of the proxy.  The loads of the group and
+ * of the target are plain, as in the code.  Litmus C has no arrays or
+ * structures, so the model uses stand-ins:
+ *
+ *  - The selector holds the address of the chosen target, &ro for 0 and
+ *    &rn for 1, not an index.  The flip stores &rn.
+ *  - "r2 + (r0 - r0)" is the address of proxy->ptr[selector].  It depends
+ *    on the selector and, as in the code, on the proxy.
+ *  - Every pointer is declared "int *", as herd7 accepts only one "*" in
+ *    the initial state.
+ *  - junk points to jv.  A reader that loads junk as the group still loads
+ *    its selector from a valid address.
+ *
+ * The writer sets the selector and the record with plain stores, as in the
+ * code.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &jv;
+int *rg = &junk;
+int *ro = &junk;
+int *rn = &junk;
+int o = 1;
+int n = 1;
+int *a = &o;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *o, int *n)
+{
+	*sel = ro;			// __rcu_txn_group_init()
+	*ro = o;			// __rcu_txn_record_set()
+	*rn = n;
+	*rg = sel;			// __rcu_txn_record_install(): r->group,
+	rcu_assign_pointer(*a, rg);	// then the proxy
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {			// a proxy
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:r2=jv \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+list+step-back+once-flip.litmus b/Documentation/litmus-tests/rcu/RCU-txn+list+step-back+once-flip.litmus
new file mode 100644
index 000000000000..e9803532974f
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+list+step-back+once-flip.litmus
@@ -0,0 +1,83 @@
+C RCU-txn+list+step-back+once-flip
+
+(*
+ * Result: Sometimes
+ *
+ * Without the store-release of the flip, a reader can resolve P->next to its
+ * new target, then find N->prev still holding its old one.
+ *
+ * Error injection into RCU-txn+list+step-back.  The rest is the same.
+ *)
+
+{
+int sel = 0;
+int nodep = 0;
+int noden = 0;
+int *nprev = &nodep;
+int *pnext = &noden;
+int *rpg = &sel;
+int *rpo = &noden;
+int *rpn = &nprev;
+int *rng = &sel;
+int *rno = &nodep;
+int *rnn = &nprev;
+}
+
+P0(int **pnext, int **nprev, int **rpg, int **rng, int *sel)
+{
+	rcu_assign_pointer(*pnext, rpg);	// install
+	rcu_assign_pointer(*nprev, rng);
+	WRITE_ONCE(*sel, 1);			// flip, unordered
+	rcu_assign_pointer(*pnext, nprev);	// settle: P->next = X
+	rcu_assign_pointer(*nprev, nprev);	// N->prev = X
+}
+
+P1(int **pnext, int **nprev, int **rpg, int **rpo, int **rpn,
+   int **rng, int **rno, int **rnn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *t;
+	int *s0;
+	int *s1;
+	int s2;
+	int *back;
+
+	rcu_read_lock();
+	v = rcu_dereference(*pnext);	// forward from P
+	if (v == rpg) {
+		r0 = smp_load_acquire(pnext);
+		if (r0 == rpg) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				t = *rpn;
+			} else {
+				t = *rpo;
+			}
+		} else {
+			t = r0;
+		}
+	} else {
+		t = v;
+	}
+	if (t == nprev) {	// onto X, then onto N
+		s0 = smp_load_acquire(t);	// back from N
+		if (s0 == rng) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				back = *rnn;
+			} else {
+				back = *rno;
+			}
+		} else {
+			back = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:t=nprev /\ 1:back=nodep)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+list+step-back+once-settle.litmus b/Documentation/litmus-tests/rcu/RCU-txn+list+step-back+once-settle.litmus
new file mode 100644
index 000000000000..4e64a8a491c3
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+list+step-back+once-settle.litmus
@@ -0,0 +1,84 @@
+C RCU-txn+list+step-back+once-settle
+
+(*
+ * Result: Sometimes
+ *
+ * The settle of P->next is a WRITE_ONCE(), not a store-release.  A reader
+ * can find the new target settled there.  It can then find N->prev still
+ * holding its old one.
+ *
+ * Error injection into RCU-txn+list+step-back.  The rest is the same.
+ *)
+
+{
+int sel = 0;
+int nodep = 0;
+int noden = 0;
+int *nprev = &nodep;
+int *pnext = &noden;
+int *rpg = &sel;
+int *rpo = &noden;
+int *rpn = &nprev;
+int *rng = &sel;
+int *rno = &nodep;
+int *rnn = &nprev;
+}
+
+P0(int **pnext, int **nprev, int **rpg, int **rng, int *sel)
+{
+	rcu_assign_pointer(*pnext, rpg);	// install
+	rcu_assign_pointer(*nprev, rng);
+	smp_store_release(sel, 1);		// flip
+	WRITE_ONCE(*pnext, nprev);		// settle, unordered
+	rcu_assign_pointer(*nprev, nprev);	// N->prev = X
+}
+
+P1(int **pnext, int **nprev, int **rpg, int **rpo, int **rpn,
+   int **rng, int **rno, int **rnn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *t;
+	int *s0;
+	int *s1;
+	int s2;
+	int *back;
+
+	rcu_read_lock();
+	v = rcu_dereference(*pnext);	// forward from P
+	if (v == rpg) {
+		r0 = smp_load_acquire(pnext);
+		if (r0 == rpg) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				t = *rpn;
+			} else {
+				t = *rpo;
+			}
+		} else {
+			t = r0;
+		}
+	} else {
+		t = v;
+	}
+	if (t == nprev) {	// onto X, then onto N
+		s0 = smp_load_acquire(t);	// back from N
+		if (s0 == rng) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				back = *rnn;
+			} else {
+				back = *rno;
+			}
+		} else {
+			back = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:t=nprev /\ 1:back=nodep)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+list+step-back.litmus b/Documentation/litmus-tests/rcu/RCU-txn+list+step-back.litmus
new file mode 100644
index 000000000000..c73249206bb9
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+list+step-back.litmus
@@ -0,0 +1,103 @@
+C RCU-txn+list+step-back
+
+(*
+ * Result: Never
+ *
+ * An insertion of X between P and N into an rcu_txn_list switches P->next
+ * and N->prev in one transaction.  A reader stands on P.  It steps forward
+ * onto X, forward again onto N, then back.  It comes back to X.  It never
+ * finds the new forward edge, then the old backward one.  That would take
+ * it back to P, past X.
+ *
+ * A node is modeled by the address of the link that a reader follows from
+ * it.  P's next link is pnext, and N's prev link is nprev.  The reader only
+ * stands on P, so P is modeled by nodep.  The old target of pnext is N,
+ * which the reader does not follow here: it is noden.  The records of the
+ * two slots are rp* and rn* (see RCU-txn+install).
+ *
+ * X->next is built pointing at N before the insertion, and never changes.
+ * The reader's load of it only carries the address dependency from P->next
+ * to N->prev.  So this load is folded.  X is modeled by the address of
+ * nprev.  This is the link that the reader loads once it stepped from X
+ * onto N.  With the load of X->next in the model, herd7 ran for more than
+ * an hour on this test.  Folded, the test has the shape of
+ * RCU-txn+monotonic+dep, with the names of a list.
+ *
+ * The reader resolves P->next and N->prev as the reader of
+ * RCU-txn+monotonic+dep resolves slots a and b.  It branches on the
+ * selector, has no resolve section, and loads N->prev once.  That header
+ * says why.
+ *)
+
+{
+int sel = 0;
+int nodep = 0;
+int noden = 0;
+int *nprev = &nodep;
+int *pnext = &noden;
+int *rpg = &sel;
+int *rpo = &noden;
+int *rpn = &nprev;
+int *rng = &sel;
+int *rno = &nodep;
+int *rnn = &nprev;
+}
+
+P0(int **pnext, int **nprev, int **rpg, int **rng, int *sel)
+{
+	rcu_assign_pointer(*pnext, rpg);	// install
+	rcu_assign_pointer(*nprev, rng);
+	smp_store_release(sel, 1);		// flip
+	rcu_assign_pointer(*pnext, nprev);	// settle: P->next = X
+	rcu_assign_pointer(*nprev, nprev);	// N->prev = X
+}
+
+P1(int **pnext, int **nprev, int **rpg, int **rpo, int **rpn,
+   int **rng, int **rno, int **rnn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *t;
+	int *s0;
+	int *s1;
+	int s2;
+	int *back;
+
+	rcu_read_lock();
+	v = rcu_dereference(*pnext);	// forward from P
+	if (v == rpg) {
+		r0 = smp_load_acquire(pnext);
+		if (r0 == rpg) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				t = *rpn;
+			} else {
+				t = *rpo;
+			}
+		} else {
+			t = r0;
+		}
+	} else {
+		t = v;
+	}
+	if (t == nprev) {	// onto X, then onto N
+		s0 = smp_load_acquire(t);	// back from N
+		if (s0 == rng) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				back = *rnn;
+			} else {
+				back = *rno;
+			}
+		} else {
+			back = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:t=nprev /\ 1:back=nodep)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+monotonic+acquire+once-resolve.litmus b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+acquire+once-resolve.litmus
new file mode 100644
index 000000000000..0604aaf570d1
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+acquire+once-resolve.litmus
@@ -0,0 +1,86 @@
+C RCU-txn+monotonic+acquire+once-resolve
+
+(*
+ * Result: Sometimes
+ *
+ * The reader resolves slot a without the load-acquire of the selector.
+ * Then nothing orders its load of slot b after its load of the selector.
+ * The reader can resolve slot a to its new target, then find slot b still
+ * holding its old one.
+ *
+ * Error injection into RCU-txn+monotonic+acquire.  The rest is the same.
+ *)
+
+{
+int sel = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &aold;
+int *ran = &b;
+int *rbg = &sel;
+int *rbo = &bold;
+int *rbn = &bnew;
+}
+
+P0(int **a, int **b, int **rag, int **rbg, int *sel, int *bnew)
+{
+	rcu_assign_pointer(*a, rag);	// install
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, 1);	// flip
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, int **rao, int **ran,
+   int **rbg, int **rbo, int **rbn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *ta;
+	int *s0;
+	int *s1;
+	int s2;
+	int *tb;
+
+	rcu_read_lock();
+	v = smp_load_acquire(a);
+	if (v == rag) {
+		r0 = smp_load_acquire(a);
+		if (r0 == rag) {
+			r1 = *r0;
+			r2 = READ_ONCE(*r1);
+			if (r2) {
+				ta = *ran;
+			} else {
+				ta = *rao;
+			}
+		} else {
+			ta = r0;
+		}
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = smp_load_acquire(b);
+		if (s0 == rbg) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				tb = *rbn;
+			} else {
+				tb = *rbo;
+			}
+		} else {
+			tb = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:tb=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+monotonic+acquire.litmus b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+acquire.litmus
new file mode 100644
index 000000000000..ef886f6dde4e
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+acquire.litmus
@@ -0,0 +1,90 @@
+C RCU-txn+monotonic+acquire
+
+(*
+ * Result: Never
+ *
+ * As RCU-txn+monotonic+dep, but the reader loads slot b independently of
+ * slot a.  It orders its loads with load-acquires.  It loads slot a with a
+ * load-acquire and passes the value to rcu_txn_resolve().  If the value is
+ * a proxy, rcu_txn_resolve() loads the slot again, with a load-acquire as
+ * well.  If the slot still holds the proxy, the reader loads the selector
+ * with a load-acquire.  So each load that decides slot a's target is
+ * ordered before the load of slot b.
+ *
+ * The transaction, the records and what the reader leaves out are those of
+ * RCU-txn+monotonic+dep.
+ *)
+
+{
+int sel = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &aold;
+int *ran = &b;
+int *rbg = &sel;
+int *rbo = &bold;
+int *rbn = &bnew;
+}
+
+P0(int **a, int **b, int **rag, int **rbg, int *sel, int *bnew)
+{
+	rcu_assign_pointer(*a, rag);	// install
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, 1);	// flip
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, int **rao, int **ran,
+   int **rbg, int **rbo, int **rbn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *ta;
+	int *s0;
+	int *s1;
+	int s2;
+	int *tb;
+
+	rcu_read_lock();
+	v = smp_load_acquire(a);
+	if (v == rag) {
+		r0 = smp_load_acquire(a);
+		if (r0 == rag) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				ta = *ran;
+			} else {
+				ta = *rao;
+			}
+		} else {
+			ta = r0;
+		}
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = smp_load_acquire(b);
+		if (s0 == rbg) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				tb = *rbn;
+			} else {
+				tb = *rbo;
+			}
+		} else {
+			tb = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:tb=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+once-flip.litmus b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+once-flip.litmus
new file mode 100644
index 000000000000..3bc6f70e6835
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+once-flip.litmus
@@ -0,0 +1,84 @@
+C RCU-txn+monotonic+dep+once-flip
+
+(*
+ * Result: Sometimes
+ *
+ * Without the store-release of the flip, a reader can resolve slot a to its
+ * new target, then find slot b still holding its old one.
+ *
+ * Error injection into RCU-txn+monotonic+dep.  The rest is the same.
+ *)
+
+{
+int sel = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &aold;
+int *ran = &b;
+int *rbg = &sel;
+int *rbo = &bold;
+int *rbn = &bnew;
+}
+
+P0(int **a, int **b, int **rag, int **rbg, int *sel, int *bnew)
+{
+	rcu_assign_pointer(*a, rag);	// install
+	rcu_assign_pointer(*b, rbg);
+	WRITE_ONCE(*sel, 1);		// flip, unordered
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, int **rao, int **ran,
+   int **rbg, int **rbo, int **rbn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *ta;
+	int *s0;
+	int *s1;
+	int s2;
+	int *tb;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		r0 = smp_load_acquire(a);
+		if (r0 == rag) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				ta = *ran;
+			} else {
+				ta = *rao;
+			}
+		} else {
+			ta = r0;
+		}
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = smp_load_acquire(ta);
+		if (s0 == rbg) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				tb = *rbn;
+			} else {
+				tb = *rbo;
+			}
+		} else {
+			tb = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:tb=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+once-settle.litmus b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+once-settle.litmus
new file mode 100644
index 000000000000..f15cd6c522fa
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+once-settle.litmus
@@ -0,0 +1,85 @@
+C RCU-txn+monotonic+dep+once-settle
+
+(*
+ * Result: Sometimes
+ *
+ * The settle of slot a is a WRITE_ONCE(), not a store-release.  A reader
+ * can find the new target settled there.  It can then find slot b still
+ * holding its old one.
+ *
+ * Error injection into RCU-txn+monotonic+dep.  The rest is the same.
+ *)
+
+{
+int sel = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &aold;
+int *ran = &b;
+int *rbg = &sel;
+int *rbo = &bold;
+int *rbn = &bnew;
+}
+
+P0(int **a, int **b, int **rag, int **rbg, int *sel, int *bnew)
+{
+	rcu_assign_pointer(*a, rag);	// install
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, 1);	// flip
+	WRITE_ONCE(*a, b);		// settle, unordered
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, int **rao, int **ran,
+   int **rbg, int **rbo, int **rbn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *ta;
+	int *s0;
+	int *s1;
+	int s2;
+	int *tb;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		r0 = smp_load_acquire(a);
+		if (r0 == rag) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				ta = *ran;
+			} else {
+				ta = *rao;
+			}
+		} else {
+			ta = r0;
+		}
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = smp_load_acquire(ta);
+		if (s0 == rbg) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				tb = *rbn;
+			} else {
+				tb = *rbo;
+			}
+		} else {
+			tb = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:tb=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+rev+once-settle.litmus b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+rev+once-settle.litmus
new file mode 100644
index 000000000000..d40d35c7597a
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+rev+once-settle.litmus
@@ -0,0 +1,85 @@
+C RCU-txn+monotonic+dep+rev+once-settle
+
+(*
+ * Result: Sometimes
+ *
+ * The settle of slot a is a WRITE_ONCE(), not a store-release.  Slot a is
+ * settled last here.  A reader can find the new target settled there.  It
+ * can then find slot b still holding its old one.
+ *
+ * Error injection into RCU-txn+monotonic+dep+rev.  The rest is the same.
+ *)
+
+{
+int sel = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &aold;
+int *ran = &b;
+int *rbg = &sel;
+int *rbo = &bold;
+int *rbn = &bnew;
+}
+
+P0(int **a, int **b, int **rag, int **rbg, int *sel, int *bnew)
+{
+	rcu_assign_pointer(*b, rbg);	// install: slot b first
+	rcu_assign_pointer(*a, rag);
+	smp_store_release(sel, 1);	// flip
+	rcu_assign_pointer(*b, bnew);	// settle: slot b first
+	WRITE_ONCE(*a, b);		// unordered: a points to b's node
+}
+
+P1(int **a, int **b, int **rag, int **rao, int **ran,
+   int **rbg, int **rbo, int **rbn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *ta;
+	int *s0;
+	int *s1;
+	int s2;
+	int *tb;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		r0 = smp_load_acquire(a);
+		if (r0 == rag) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				ta = *ran;
+			} else {
+				ta = *rao;
+			}
+		} else {
+			ta = r0;
+		}
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = smp_load_acquire(ta);
+		if (s0 == rbg) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				tb = *rbn;
+			} else {
+				tb = *rbo;
+			}
+		} else {
+			tb = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:tb=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+rev.litmus b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+rev.litmus
new file mode 100644
index 000000000000..18c2f3992dfe
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep+rev.litmus
@@ -0,0 +1,89 @@
+C RCU-txn+monotonic+dep+rev
+
+(*
+ * Result: Never
+ *
+ * As RCU-txn+monotonic+dep, with the two records in the other order.  The
+ * writer installs and settles slot b before slot a.  The reader still
+ * resolves slot a first.  An rcu_txn_list records the forward edge of an
+ * insertion or a deletion first.  So a reader that steps backward, then
+ * forward, first resolves the edge that was recorded last.  The reader of
+ * this test does the same with slot a.
+ *
+ * The transaction, the records and what the reader leaves out are those of
+ * RCU-txn+monotonic+dep.
+ *)
+
+{
+int sel = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &aold;
+int *ran = &b;
+int *rbg = &sel;
+int *rbo = &bold;
+int *rbn = &bnew;
+}
+
+P0(int **a, int **b, int **rag, int **rbg, int *sel, int *bnew)
+{
+	rcu_assign_pointer(*b, rbg);	// install: slot b first
+	rcu_assign_pointer(*a, rag);
+	smp_store_release(sel, 1);	// flip
+	rcu_assign_pointer(*b, bnew);	// settle: slot b first
+	rcu_assign_pointer(*a, b);	// a now points to b's node
+}
+
+P1(int **a, int **b, int **rag, int **rao, int **ran,
+   int **rbg, int **rbo, int **rbn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *ta;
+	int *s0;
+	int *s1;
+	int s2;
+	int *tb;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		r0 = smp_load_acquire(a);
+		if (r0 == rag) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				ta = *ran;
+			} else {
+				ta = *rao;
+			}
+		} else {
+			ta = r0;
+		}
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = smp_load_acquire(ta);
+		if (s0 == rbg) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				tb = *rbn;
+			} else {
+				tb = *rbo;
+			}
+		} else {
+			tb = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:tb=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep.litmus b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep.litmus
new file mode 100644
index 000000000000..1298dcd51a04
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+dep.litmus
@@ -0,0 +1,110 @@
+C RCU-txn+monotonic+dep
+
+(*
+ * Result: Never
+ *
+ * A reader resolves slot a to its new target, then follows that target to
+ * slot b.  It resolves slot b to its new target as well.  Along a chain of
+ * dependent loads, the slots of one transaction resolve old, then new.
+ * They never resolve new, then old.
+ *
+ * One transaction switches slot a from aold to b, and slot b from bold to
+ * bnew.  The writer installs both proxies, flips the selector, then settles
+ * both slots.  ra* and rb* are the two records (see RCU-txn+install).
+ * They are already set when the writer starts.  A node is modeled by the
+ * address of the link that a reader follows from it.  So b, the new target
+ * of slot a, is the node whose link is slot b.
+ *
+ * The reader resolves each slot as rcu_txn_dereference() does, with three
+ * changes.  The first is needed because the two records share one selector.
+ * The other two keep herd7 fast.
+ *
+ *  - The reader branches on the selector, then loads the old or the new
+ *    target from the record, not through the proxy.  A selector which holds
+ *    the address of a target, as in RCU-txn+install, can name the targets
+ *    of one record only.  So here the selector is 0 or 1, as in the code.
+ *    A compiler may make the same branch of proxy->ptr[selector], so the
+ *    reader orders no more than the code does.  The records do not change,
+ *    so the reader finds the target that the proxy gives.
+ *  - The reader has no resolve section.  Nothing waits for it in this test.
+ *    See RCU-txn+steal for the section.
+ *  - The reader loads slot b once, with a load-acquire as in the code's
+ *    second load.  That load can find every value that the code's first
+ *    load can find.  When it finds a target, the reader loads nothing after
+ *    it, so the load-acquire orders nothing more.  The first load matters
+ *    for the life of a descriptor, which RCU-txn+steal checks.
+ *)
+
+{
+int sel = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &aold;
+int *ran = &b;
+int *rbg = &sel;
+int *rbo = &bold;
+int *rbn = &bnew;
+}
+
+P0(int **a, int **b, int **rag, int **rbg, int *sel, int *bnew)
+{
+	rcu_assign_pointer(*a, rag);	// install
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, 1);	// flip
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, int **rao, int **ran,
+   int **rbg, int **rbo, int **rbn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *ta;
+	int *s0;
+	int *s1;
+	int s2;
+	int *tb;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		r0 = smp_load_acquire(a);
+		if (r0 == rag) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				ta = *ran;
+			} else {
+				ta = *rao;
+			}
+		} else {
+			ta = r0;
+		}
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = smp_load_acquire(ta);
+		if (s0 == rbg) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				tb = *rbn;
+			} else {
+				tb = *rbo;
+			}
+		} else {
+			tb = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:tb=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+monotonic+rmb.litmus b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+rmb.litmus
new file mode 100644
index 000000000000..16e9caf56885
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+rmb.litmus
@@ -0,0 +1,87 @@
+C RCU-txn+monotonic+rmb
+
+(*
+ * Result: Never
+ *
+ * As RCU-txn+monotonic+dep, but the reader loads slot b independently of
+ * slot a.  It orders its two loads with smp_rmb() between its two calls to
+ * rcu_txn_dereference().
+ *
+ * The transaction, the records and what the reader leaves out are those of
+ * RCU-txn+monotonic+dep.
+ *)
+
+{
+int sel = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &aold;
+int *ran = &b;
+int *rbg = &sel;
+int *rbo = &bold;
+int *rbn = &bnew;
+}
+
+P0(int **a, int **b, int **rag, int **rbg, int *sel, int *bnew)
+{
+	rcu_assign_pointer(*a, rag);	// install
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, 1);	// flip
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, int **rao, int **ran,
+   int **rbg, int **rbo, int **rbn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *ta;
+	int *s0;
+	int *s1;
+	int s2;
+	int *tb;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		r0 = smp_load_acquire(a);
+		if (r0 == rag) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				ta = *ran;
+			} else {
+				ta = *rao;
+			}
+		} else {
+			ta = r0;
+		}
+	} else {
+		ta = v;
+	}
+	smp_rmb();
+	if (ta == b) {
+		s0 = smp_load_acquire(b);
+		if (s0 == rbg) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				tb = *rbn;
+			} else {
+				tb = *rbo;
+			}
+		} else {
+			tb = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:tb=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+monotonic+unordered.litmus b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+unordered.litmus
new file mode 100644
index 000000000000..2acce27fafad
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+monotonic+unordered.litmus
@@ -0,0 +1,90 @@
+C RCU-txn+monotonic+unordered
+
+(*
+ * Result: Sometimes
+ *
+ * The reader loads slot b independently of slot a.  When it finds slot a
+ * already settled, nothing orders its load of slot b after that load.  It
+ * can then find slot a's new target, then slot b still holding its old one.
+ *
+ * Error injection into RCU-txn+monotonic+dep, RCU-txn+monotonic+acquire and
+ * RCU-txn+monotonic+rmb.  The reader has no dependency between its two
+ * loads and no smp_rmb().  Its first load of slot a is not a load-acquire.
+ *
+ * The transaction, the records and what the reader leaves out are those of
+ * RCU-txn+monotonic+dep.
+ *)
+
+{
+int sel = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &aold;
+int *ran = &b;
+int *rbg = &sel;
+int *rbo = &bold;
+int *rbn = &bnew;
+}
+
+P0(int **a, int **b, int **rag, int **rbg, int *sel, int *bnew)
+{
+	rcu_assign_pointer(*a, rag);	// install
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, 1);	// flip
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, int **rao, int **ran,
+   int **rbg, int **rbo, int **rbn)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int r2;
+	int *ta;
+	int *s0;
+	int *s1;
+	int s2;
+	int *tb;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		r0 = smp_load_acquire(a);
+		if (r0 == rag) {
+			r1 = *r0;
+			r2 = smp_load_acquire(r1);
+			if (r2) {
+				ta = *ran;
+			} else {
+				ta = *rao;
+			}
+		} else {
+			ta = r0;
+		}
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = smp_load_acquire(b);
+		if (s0 == rbg) {
+			s1 = *s0;
+			s2 = smp_load_acquire(s1);
+			if (s2) {
+				tb = *rbn;
+			} else {
+				tb = *rbo;
+			}
+		} else {
+			tb = s0;
+		}
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:tb=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+publish+once-install.litmus b/Documentation/litmus-tests/rcu/RCU-txn+publish+once-install.litmus
new file mode 100644
index 000000000000..ee51bd8de80e
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+publish+once-install.litmus
@@ -0,0 +1,69 @@
+C RCU-txn+publish+once-install
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * Without the store-release of the install, a reader can find the proxy
+ * before the record it points at is written.  herd7 also reports a data
+ * race between the writer's plain stores to the record and the reader.
+ *
+ * Error injection into RCU-txn+publish.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &jv;
+int *rg = &junk;
+int *ro = &junk;
+int *rn = &junk;
+int n = 0;
+int *a = 0;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n)
+{
+	WRITE_ONCE(*n, 1);		// build the new object
+	*sel = ro;			// __rcu_txn_group_init()
+	*ro = NULL;			// __rcu_txn_record_set()
+	*rn = n;
+	*rg = sel;			// __rcu_txn_record_install(): r->group,
+	WRITE_ONCE(*a, rg);		// then the proxy, unordered
+	smp_store_release(sel, rn);	// __rcu_txn_group_commit()
+	rcu_assign_pointer(*a, n);	// __rcu_txn_record_settle()
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int d;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	if (t)
+		d = READ_ONCE(*t);
+	rcu_read_unlock();
+}
+
+exists ((1:r0=rg /\ (1:r1=junk \/ 1:r2=jv \/ 1:t=junk)) \/ (1:t=n /\ 1:d=0))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+publish+once-settle.litmus b/Documentation/litmus-tests/rcu/RCU-txn+publish+once-settle.litmus
new file mode 100644
index 000000000000..36305b0637ce
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+publish+once-settle.litmus
@@ -0,0 +1,68 @@
+C RCU-txn+publish+once-settle
+
+(*
+ * Result: Sometimes
+ *
+ * Without the store-release of the settle, a reader can find the new object
+ * in the slot before the object is built.
+ *
+ * Error injection into RCU-txn+publish.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &jv;
+int *rg = &junk;
+int *ro = &junk;
+int *rn = &junk;
+int n = 0;
+int *a = 0;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n)
+{
+	WRITE_ONCE(*n, 1);		// build the new object
+	*sel = ro;			// __rcu_txn_group_init()
+	*ro = NULL;			// __rcu_txn_record_set()
+	*rn = n;
+	*rg = sel;			// __rcu_txn_record_install(): r->group,
+	rcu_assign_pointer(*a, rg);	// then the proxy
+	smp_store_release(sel, rn);	// __rcu_txn_group_commit()
+	WRITE_ONCE(*a, n);		// settle, unordered
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int d;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	if (t)
+		d = READ_ONCE(*t);
+	rcu_read_unlock();
+}
+
+exists ((1:r0=rg /\ (1:r1=junk \/ 1:r2=jv \/ 1:t=junk)) \/ (1:t=n /\ 1:d=0))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+publish.litmus b/Documentation/litmus-tests/rcu/RCU-txn+publish.litmus
new file mode 100644
index 000000000000..eb6908bb8a1f
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+publish.litmus
@@ -0,0 +1,81 @@
+C RCU-txn+publish
+
+(*
+ * Result: Never
+ *
+ * A transaction publishes a new object, end to end.  The writer builds the
+ * object, initializes the record and installs the proxy.  Then it flips the
+ * selector and settles the slot.  A reader that finds the proxy reads the
+ * record initialized.  A reader that reaches the object reads it built.  It
+ * may reach the object through the proxy, or in the slot once settled.
+ *
+ * Slot a switches from NULL to the new object n.  The writer builds n by
+ * storing 1 to it.  The record is rg, ro and rn.  Its initial garbage and
+ * the reader are those of RCU-txn+install.
+ *
+ * This test has no variant without the flip's store-release.  The object
+ * is built before the install.  For a reader that finds the proxy, the
+ * install's store-release is enough: it reads the object built.  So the
+ * result would still be Never.  The flip's store-release orders the
+ * installs of a transaction before its selector.  This matters for a
+ * reader that resolves several slots of the transaction: see
+ * RCU-txn+monotonic+dep+once-flip.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &jv;
+int *rg = &junk;
+int *ro = &junk;
+int *rn = &junk;
+int n = 0;
+int *a = 0;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n)
+{
+	WRITE_ONCE(*n, 1);		// build the new object
+	*sel = ro;			// __rcu_txn_group_init()
+	*ro = NULL;			// __rcu_txn_record_set()
+	*rn = n;
+	*rg = sel;			// __rcu_txn_record_install(): r->group,
+	rcu_assign_pointer(*a, rg);	// then the proxy
+	smp_store_release(sel, rn);	// __rcu_txn_group_commit()
+	rcu_assign_pointer(*a, n);	// __rcu_txn_record_settle()
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int d;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	if (t)
+		d = READ_ONCE(*t);
+	rcu_read_unlock();
+}
+
+exists ((1:r0=rg /\ (1:r1=junk \/ 1:r2=jv \/ 1:t=junk)) \/ (1:t=n /\ 1:d=0))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+recycle+nosync.litmus b/Documentation/litmus-tests/rcu/RCU-txn+recycle+nosync.litmus
new file mode 100644
index 000000000000..d697e8a49d71
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+recycle+nosync.litmus
@@ -0,0 +1,77 @@
+C RCU-txn+recycle+nosync
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * The batch is marked done without a grace period after the settle.  The
+ * owning CPU can then reuse the descriptor while a reader is still within
+ * its resolve section.  The reader can read the record reused.  herd7
+ * also reports a data race between the reuse and the reader.
+ *
+ * Error injection into RCU-txn+recycle.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+int done = 0;
+}
+
+P0(int **a, int **sel, int **rn, int *n, int *done)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle, then call_rcu_hurry()
+					// no grace period
+	smp_store_release(done, 1);	// the batch is done
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+P2(int **rg, int **ro, int **rn, int **junk, int *done)
+{
+	int r0;
+
+	r0 = smp_load_acquire(done);	// rcu_txn_local_reap()
+	if (r0) {			// RCU_TXN_BATCH_DONE
+		*rg = junk;		// reuse
+		*ro = junk;
+		*rn = junk;
+	}
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+recycle+once-mark.litmus b/Documentation/litmus-tests/rcu/RCU-txn+recycle+once-mark.litmus
new file mode 100644
index 000000000000..69668c983cfc
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+recycle+once-mark.litmus
@@ -0,0 +1,80 @@
+C RCU-txn+recycle+once-mark
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * As RCU-txn+recycle, but the callback marks the batch with WRITE_ONCE(),
+ * and the owning CPU loads the mark with READ_ONCE().  The reuse is still
+ * under a branch on the mark.  In the model, this control dependency does
+ * not order plain stores.  So the owning CPU can reuse the descriptor
+ * while a reader is still within its resolve section.  The reader can read
+ * the record reused.  herd7 also reports a data race between the reuse and
+ * the reader.
+ *
+ * Error injection into RCU-txn+recycle.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+int done = 0;
+}
+
+P0(int **a, int **sel, int **rn, int *n, int *done)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle, then call_rcu_hurry()
+	synchronize_rcu();		// the callback runs
+	WRITE_ONCE(*done, 1);		// the batch is done, unordered
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+P2(int **rg, int **ro, int **rn, int **junk, int *done)
+{
+	int r0;
+
+	r0 = READ_ONCE(*done);		// rcu_txn_local_reap(), unordered
+	if (r0) {			// RCU_TXN_BATCH_DONE
+		*rg = junk;		// reuse
+		*ro = junk;
+		*rn = junk;
+	}
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+recycle+own-section+noirqoff.litmus b/Documentation/litmus-tests/rcu/RCU-txn+recycle+own-section+noirqoff.litmus
new file mode 100644
index 000000000000..a6e40194b5cb
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+recycle+own-section+noirqoff.litmus
@@ -0,0 +1,78 @@
+C RCU-txn+recycle+own-section+noirqoff
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * The resolve section does not disable interrupts.  It is then no RCU
+ * read-side critical section, and the reader holds none from its caller.
+ * The grace period of the batch does not wait for the reader.  The owning
+ * CPU can reuse the descriptor while the reader is still within its
+ * resolve section.  The reader can read the record reused.  herd7 also
+ * reports a data race between the reuse and the reader.
+ *
+ * Error injection into RCU-txn+recycle+own-section.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+int done = 0;
+}
+
+P0(int **a, int **sel, int **rn, int *n, int *done)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle, then call_rcu_hurry()
+	synchronize_rcu();		// the callback runs
+	smp_store_release(done, 1);	// the batch is done
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	v = READ_ONCE(*a);		// no RCU read-side critical section
+	if (v == rg) {
+						// interrupts left enabled
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+}
+
+P2(int **rg, int **ro, int **rn, int **junk, int *done)
+{
+	int r0;
+
+	r0 = smp_load_acquire(done);	// rcu_txn_local_reap()
+	if (r0) {			// RCU_TXN_BATCH_DONE
+		*rg = junk;		// reuse
+		*ro = junk;
+		*rn = junk;
+	}
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+recycle+own-section.litmus b/Documentation/litmus-tests/rcu/RCU-txn+recycle+own-section.litmus
new file mode 100644
index 000000000000..93a7801edfc7
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+recycle+own-section.litmus
@@ -0,0 +1,86 @@
+C RCU-txn+recycle+own-section
+
+(*
+ * Result: Never
+ *
+ * As RCU-txn+recycle, but the reader loads the slot outside any RCU
+ * read-side critical section.  The resolve section does not rely on one
+ * from its caller.  It is an RCU read-side critical section of its own,
+ * because srcu_read_lock_atomic_irqsave() disables interrupts.  So the
+ * grace period of the batch still waits for it.  A reader never reads the
+ * record reused.
+ *
+ * herd7 has no interrupts.  The rcu_read_lock() and rcu_read_unlock()
+ * around the resolve section stand for the interrupts disabled, then
+ * enabled again.  The reader uses only the value loaded within the resolve
+ * section.  The first load only tells it whether the slot holds a proxy.
+ *
+ * The result relies on the interrupts disabled within the resolve section:
+ * see RCU-txn+recycle+own-section+noirqoff.  The rest is as described in
+ * RCU-txn+recycle.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+int done = 0;
+}
+
+P0(int **a, int **sel, int **rn, int *n, int *done)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle, then call_rcu_hurry()
+	synchronize_rcu();		// the callback runs
+	smp_store_release(done, 1);	// the batch is done
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	v = READ_ONCE(*a);		// no RCU read-side critical section
+	if (v == rg) {
+		rcu_read_lock();		// interrupts disabled
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+		rcu_read_unlock();		// interrupts enabled again
+	} else {
+		t = v;
+	}
+}
+
+P2(int **rg, int **ro, int **rn, int **junk, int *done)
+{
+	int r0;
+
+	r0 = smp_load_acquire(done);	// rcu_txn_local_reap()
+	if (r0) {			// RCU_TXN_BATCH_DONE
+		*rg = junk;		// reuse
+		*ro = junk;
+		*rn = junk;
+	}
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+recycle.litmus b/Documentation/litmus-tests/rcu/RCU-txn+recycle.litmus
new file mode 100644
index 000000000000..279efd089b10
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+recycle.litmus
@@ -0,0 +1,96 @@
+C RCU-txn+recycle
+
+(*
+ * Result: Never
+ *
+ * A descriptor that is not stolen goes back to its CPU's pool a grace
+ * period after its settle.  The pool puts its settled descriptors in a
+ * batch, and calls call_rcu_hurry() once for the batch.  The callback may
+ * run on another CPU, as with rcu_nocbs.  It only marks the batch done.
+ * The owning CPU reuses the descriptors once it finds this mark.  A reader
+ * resolves the proxy within a resolve section, as in RCU-txn+steal.  It
+ * never reads the record reused.
+ *
+ * The record's proxy is installed in slot a when the writer starts, and
+ * the selector holds 0.  call_rcu_hurry() is not in the model.  P0 is the
+ * writer, then the callback: it flips and settles, waits for the grace
+ * period itself, then marks the batch done.  P2 is a later
+ * rcu_txn_init_local() on the owning CPU.  If it finds the batch done, it
+ * stores junk into the record, as a new transaction may.  These are plain
+ * stores, as in the code.
+ *
+ * The result relies on the grace period: see RCU-txn+recycle+nosync.  It
+ * also relies on how the batch is marked.  The callback marks the batch
+ * with a store-release, and the owning CPU loads the mark with a
+ * load-acquire.  This pair orders the plain stores of the reuse after the
+ * grace period: see RCU-txn+recycle+once-mark.
+ *
+ * The reader loads the record with plain loads, as in the code.  herd7
+ * takes rcu_read_unlock() as the bound of these loads, and the mark
+ * carries the order to the owning CPU: see RCU+sync+handoff.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+int done = 0;
+}
+
+P0(int **a, int **sel, int **rn, int *n, int *done)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle, then call_rcu_hurry()
+	synchronize_rcu();		// the callback runs
+	smp_store_release(done, 1);	// the batch is done
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+P2(int **rg, int **ro, int **rn, int **junk, int *done)
+{
+	int r0;
+
+	r0 = smp_load_acquire(done);	// rcu_txn_local_reap()
+	if (r0) {			// RCU_TXN_BATCH_DONE
+		*rg = junk;		// reuse
+		*ro = junk;
+		*rn = junk;
+	}
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+remove+nolock.litmus b/Documentation/litmus-tests/rcu/RCU-txn+remove+nolock.litmus
new file mode 100644
index 000000000000..16fdeccf09c1
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+remove+nolock.litmus
@@ -0,0 +1,80 @@
+C RCU-txn+remove+nolock
+
+(*
+ * Result: Sometimes
+ *
+ * The reader has no RCU read-side critical section around the load of the
+ * slot and the use of the object.  So the grace period does not wait for
+ * the reader.  The reader can then read the object after it is freed.
+ *
+ * The record is still safe.  The reader only reads it within a resolve
+ * section.  This section disables interrupts, so it is an RCU read-side
+ * critical section of its own.  rcu_read_lock() stands for it here.  See
+ * RCU-txn+sync+free+section.  So the outcome here is about the object
+ * alone.
+ *
+ * Error injection into RCU-txn+remove.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &jv;
+int *rg = &junk;
+int *ro = &junk;
+int *rn = &junk;
+int o = 1;
+int *a = &o;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *o, int **junk)
+{
+	*sel = ro;			// __rcu_txn_group_init()
+	*ro = o;			// __rcu_txn_record_set()
+	*rn = NULL;
+	*rg = sel;			// __rcu_txn_record_install(): r->group,
+	rcu_assign_pointer(*a, rg);	// then the proxy
+	smp_store_release(sel, rn);	// __rcu_txn_group_commit()
+	rcu_assign_pointer(*a, NULL);	// __rcu_txn_record_settle()
+	synchronize_rcu();		// both kfree_rcu()
+	WRITE_ONCE(*o, 0);		// the allocator reuses the object
+	*sel = 2;			// and the descriptor
+	*rg = junk;
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int d;
+	int idx;
+
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		rcu_read_lock();	// interrupts off
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+		rcu_read_unlock();
+	} else {
+		t = v;
+	}
+	if (t)
+		d = READ_ONCE(*t);
+}
+
+exists (1:t=o /\ 1:d=0)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+remove+nosync.litmus b/Documentation/litmus-tests/rcu/RCU-txn+remove+nosync.litmus
new file mode 100644
index 000000000000..43d6cb0da593
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+remove+nosync.litmus
@@ -0,0 +1,73 @@
+C RCU-txn+remove+nosync
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * Without a grace period between the settle and the frees, a reader can read
+ * the record or the object after it is freed.  herd7 also reports a data
+ * race between the stores to the freed record and the reader.
+ *
+ * Error injection into RCU-txn+remove.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &jv;
+int *rg = &junk;
+int *ro = &junk;
+int *rn = &junk;
+int o = 1;
+int *a = &o;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *o, int **junk)
+{
+	*sel = ro;			// __rcu_txn_group_init()
+	*ro = o;			// __rcu_txn_record_set()
+	*rn = NULL;
+	*rg = sel;			// __rcu_txn_record_install(): r->group,
+	rcu_assign_pointer(*a, rg);	// then the proxy
+	smp_store_release(sel, rn);	// __rcu_txn_group_commit()
+	rcu_assign_pointer(*a, NULL);	// __rcu_txn_record_settle()
+	WRITE_ONCE(*o, 0);		// the allocator reuses the object
+	*sel = 2;			// and the descriptor
+	*rg = junk;
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int d;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	if (t)
+		d = READ_ONCE(*t);
+	rcu_read_unlock();
+}
+
+exists ((1:r0=rg /\ (1:r1=junk \/ 1:r2=jv \/ 1:t=junk)) \/ (1:t=o /\ 1:d=0))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+remove+once-install.litmus b/Documentation/litmus-tests/rcu/RCU-txn+remove+once-install.litmus
new file mode 100644
index 000000000000..ca28a800b284
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+remove+once-install.litmus
@@ -0,0 +1,74 @@
+C RCU-txn+remove+once-install
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * Without the store-release of the install, a reader can find the proxy
+ * before the record it points at is written.  herd7 also reports a data
+ * race between the writer's plain stores to the record and the reader.
+ *
+ * Error injection into RCU-txn+remove.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &jv;
+int *rg = &junk;
+int *ro = &junk;
+int *rn = &junk;
+int o = 1;
+int *a = &o;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *o, int **junk)
+{
+	*sel = ro;			// __rcu_txn_group_init()
+	*ro = o;			// __rcu_txn_record_set()
+	*rn = NULL;
+	*rg = sel;			// __rcu_txn_record_install(): r->group,
+	WRITE_ONCE(*a, rg);		// then the proxy, unordered
+	smp_store_release(sel, rn);	// __rcu_txn_group_commit()
+	rcu_assign_pointer(*a, NULL);	// __rcu_txn_record_settle()
+	synchronize_rcu();		// both kfree_rcu()
+	WRITE_ONCE(*o, 0);		// the allocator reuses the object
+	*sel = 2;			// and the descriptor
+	*rg = junk;
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int d;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	if (t)
+		d = READ_ONCE(*t);
+	rcu_read_unlock();
+}
+
+exists ((1:r0=rg /\ (1:r1=junk \/ 1:r2=jv \/ 1:t=junk)) \/ (1:t=o /\ 1:d=0))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+remove.litmus b/Documentation/litmus-tests/rcu/RCU-txn+remove.litmus
new file mode 100644
index 000000000000..183c4e080a86
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+remove.litmus
@@ -0,0 +1,81 @@
+C RCU-txn+remove
+
+(*
+ * Result: Never
+ *
+ * A transaction removes an object, end to end.  The writer initializes the
+ * record, installs the proxy, flips the selector and settles the slot to
+ * NULL.  Then it frees the descriptor and the object after a grace period,
+ * as their kfree_rcu() does.  A reader that finds the proxy reads the record
+ * initialized and not yet freed.  A reader may reach the object in the slot
+ * before the install, or through the proxy.  It never reads the object
+ * freed.
+ *
+ * Slot a switches from the object o to NULL.  The record is rg, ro and rn.
+ * Its initial garbage and the reader are those of RCU-txn+install.  Freeing
+ * stores 0 into the object and garbage into the descriptor, as the
+ * allocator may.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &jv;
+int *rg = &junk;
+int *ro = &junk;
+int *rn = &junk;
+int o = 1;
+int *a = &o;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *o, int **junk)
+{
+	*sel = ro;			// __rcu_txn_group_init()
+	*ro = o;			// __rcu_txn_record_set()
+	*rn = NULL;
+	*rg = sel;			// __rcu_txn_record_install(): r->group,
+	rcu_assign_pointer(*a, rg);	// then the proxy
+	smp_store_release(sel, rn);	// __rcu_txn_group_commit()
+	rcu_assign_pointer(*a, NULL);	// __rcu_txn_record_settle()
+	synchronize_rcu();		// both kfree_rcu()
+	WRITE_ONCE(*o, 0);		// the allocator reuses the object
+	*sel = 2;			// and the descriptor
+	*rg = junk;
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int d;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	if (t)
+		d = READ_ONCE(*t);
+	rcu_read_unlock();
+}
+
+exists ((1:r0=rg /\ (1:r1=junk \/ 1:r2=jv \/ 1:t=junk)) \/ (1:t=o /\ 1:d=0))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+reuse+monotonic+once-install.litmus b/Documentation/litmus-tests/rcu/RCU-txn+reuse+monotonic+once-install.litmus
new file mode 100644
index 000000000000..f22fcbdd29e6
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+reuse+monotonic+once-install.litmus
@@ -0,0 +1,82 @@
+C RCU-txn+reuse+monotonic+once-install
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * The install of slot a is a WRITE_ONCE(), not a store-release.  A reader
+ * can find the proxy, then the stale 1 that the descriptor's earlier
+ * transaction left in the selector.  It can also read a stale target.  It
+ * resolves slot a to new before slot b holds its proxy.  herd7 also
+ * reports a data race between the writer's plain stores and the reader.
+ *
+ * Error injection into RCU-txn+reuse+monotonic.  The rest is the same.
+ *)
+
+{
+int *sel = &ran;
+int x1 = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &x1;
+int *ran = &x1;
+int *rbg = &sel;
+int *rbo = &x1;
+int *rbn = &x1;
+}
+
+P0(int **a, int **b, int **rag, int **rao, int **ran, int **rbg,
+   int **rbo, int **rbn, int **sel, int *aold, int *bold, int *bnew)
+{
+	*sel = rao;			// __rcu_txn_group_init()
+	*rao = aold;			// __rcu_txn_record_set()
+	*ran = b;
+	*rbo = bold;
+	*rbn = bnew;
+	*rag = sel;			// install
+	WRITE_ONCE(*a, rag);		// unordered
+	*rbg = sel;
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, ran);	// flip
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, int *x1, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *ta;
+	int *s0;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rag) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			ta = *r3;			// proxy->ptr[selector]
+		} else {
+			ta = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = rcu_dereference(*ta);	// slot b, not resolved
+	}
+	rcu_read_unlock();
+}
+
+exists ((1:ta=b /\ 1:s0=bold) \/ 1:ta=x1)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+reuse+monotonic.litmus b/Documentation/litmus-tests/rcu/RCU-txn+reuse+monotonic.litmus
new file mode 100644
index 000000000000..b2054c5f2220
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+reuse+monotonic.litmus
@@ -0,0 +1,89 @@
+C RCU-txn+reuse+monotonic
+
+(*
+ * Result: Never
+ *
+ * A transaction runs on a descriptor that comes back from a pool.  An
+ * earlier transaction left the selector at 1 and its own targets in the
+ * records (x1).  rcu_txn_init_local() stores 0 to the selector again, with
+ * a plain store (__rcu_txn_group_init()).  The writer then sets the
+ * records, installs, flips and settles.  The install's store-release orders
+ * the selector's 0 and the records before a reader that finds a proxy.  So
+ * the reader never resolves through the stale 1, and never reads a stale
+ * target.
+ *
+ * The transaction is the one of RCU-txn+monotonic+dep.  The slots hold no
+ * proxy when the writer starts.  So no reader is within a resolve section
+ * on the descriptor: see RCU-txn+steal+reuse for that.
+ *
+ * The reader checks slot b as in RCU-txn+steal+reuse.
+ *)
+
+{
+int *sel = &ran;
+int x1 = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *a = &aold;
+int *rag = &sel;
+int *rao = &x1;
+int *ran = &x1;
+int *rbg = &sel;
+int *rbo = &x1;
+int *rbn = &x1;
+}
+
+P0(int **a, int **b, int **rag, int **rao, int **ran, int **rbg,
+   int **rbo, int **rbn, int **sel, int *aold, int *bold, int *bnew)
+{
+	*sel = rao;			// __rcu_txn_group_init()
+	*rao = aold;			// __rcu_txn_record_set()
+	*ran = b;
+	*rbo = bold;
+	*rbn = bnew;
+	*rag = sel;			// install
+	rcu_assign_pointer(*a, rag);
+	*rbg = sel;
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, ran);	// flip
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, int *x1, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *ta;
+	int *s0;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rag) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			ta = *r3;			// proxy->ptr[selector]
+		} else {
+			ta = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = rcu_dereference(*ta);	// slot b, not resolved
+	}
+	rcu_read_unlock();
+}
+
+exists ((1:ta=b /\ 1:s0=bold) \/ 1:ta=x1)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+steal+noreload.litmus b/Documentation/litmus-tests/rcu/RCU-txn+steal+noreload.litmus
new file mode 100644
index 000000000000..9a3fc877635b
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+steal+noreload.litmus
@@ -0,0 +1,67 @@
+C RCU-txn+steal+noreload
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * The reader resolves the proxy it loaded before its resolve section.  It
+ * does not load the slot again within it.  The steal need not wait for a
+ * section that begins after the settle.  So the reader can read the stolen
+ * record.  herd7 also reports a data race between the reuse and the reader.
+ *
+ * Error injection into RCU-txn+steal.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n, int **junk,
+   struct srcu_struct *s)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle, then retire to the pool
+	synchronize_srcu(s);		// __rcu_txn_synchronize_resolve()
+	*rg = junk;			// reuse
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = v;			// resolve the proxy loaded before
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+steal+nosync.litmus b/Documentation/litmus-tests/rcu/RCU-txn+steal+nosync.litmus
new file mode 100644
index 000000000000..0b00b1f7e8a0
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+steal+nosync.litmus
@@ -0,0 +1,66 @@
+C RCU-txn+steal+nosync
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * A steal that does not wait for the resolve sections in flight lets a
+ * reader read the stolen record once a new transaction reuses it.  herd7
+ * also reports a data race between the reuse and the reader.
+ *
+ * Error injection into RCU-txn+steal.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n, int **junk,
+   struct srcu_struct *s)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle, then retire to the pool
+					// no wait
+	*rg = junk;			// reuse
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+steal+reuse+nosync.litmus b/Documentation/litmus-tests/rcu/RCU-txn+steal+reuse+nosync.litmus
new file mode 100644
index 000000000000..67fd62164e4a
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+steal+reuse+nosync.litmus
@@ -0,0 +1,86 @@
+C RCU-txn+steal+reuse+nosync
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * The steal does not wait for the resolve sections in flight.  A reader
+ * within a section on the first transaction's proxy reads the records of
+ * the second one.  It resolves slot a to the second transaction's new
+ * target before slot b holds its proxy.  herd7 also reports a data race
+ * between the second transaction's plain stores and the reader.
+ *
+ * Error injection into RCU-txn+steal+reuse.  The rest is the same.
+ *)
+
+{
+int *sel = &rao;
+int x1 = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *rag = &sel;
+int *rao = &x1;
+int *ran = &aold;
+int *rbg = &sel;
+int *rbo = &x1;
+int *rbn = &x1;
+int *a = &rag;
+}
+
+P0(int **a, int **b, int **rag, int **rao, int **ran, int **rbg,
+   int **rbo, int **rbn, int **sel, int *aold, int *bold, int *bnew,
+   struct srcu_struct *s)
+{
+	smp_store_release(sel, ran);	// first transaction: flip
+	rcu_assign_pointer(*a, aold);	// settle, then retire to the pool
+					// no wait
+	*sel = rao;			// __rcu_txn_group_init()
+	*rao = aold;			// __rcu_txn_record_set()
+	*ran = b;
+	*rbo = bold;
+	*rbn = bnew;
+	*rag = sel;			// install
+	rcu_assign_pointer(*a, rag);
+	*rbg = sel;
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, ran);	// flip
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *ta;
+	int *s0;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rag) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			ta = *r3;			// proxy->ptr[selector]
+		} else {
+			ta = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = rcu_dereference(*ta);	// slot b, not resolved
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:s0=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+steal+reuse.litmus b/Documentation/litmus-tests/rcu/RCU-txn+steal+reuse.litmus
new file mode 100644
index 000000000000..1efe7d14f830
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+steal+reuse.litmus
@@ -0,0 +1,99 @@
+C RCU-txn+steal+reuse
+
+(*
+ * Result: Never
+ *
+ * As RCU-txn+steal, where the reuse is a whole transaction.  Slot a holds
+ * the proxy of a first transaction (x1 -> aold) when the writer starts.  The
+ * writer flips and settles it.  It steals the descriptor back: it waits for
+ * the resolve sections in flight.  Then a second transaction reuses the
+ * same records and the same selector.  It switches slot a again
+ * (aold -> b), and slot b (bold -> bnew).  Slot a holds the same proxy
+ * value twice.  The selector goes 0, 1, 0, 1.
+ *
+ * A reader within a resolve section on the first proxy never resolves
+ * through the records of the second transaction.  If it did, it could read
+ * the first transaction's 1 in the selector and the second one's new
+ * target, before slot b holds its proxy.
+ *
+ * When the reader gets slot a's new target, it follows it to slot b and
+ * loads that slot without resolving it.  It must find the proxy or the new
+ * target there.  The old target means that slot a resolved to new before
+ * the install of slot b.  This keeps the test small.  Slot b's proxy
+ * shares the selector, but the reader never resolves it.  So the values of
+ * the selector name the targets of slot a's record only: see
+ * RCU-txn+install.
+ *)
+
+{
+int *sel = &rao;
+int x1 = 0;
+int aold = 0;
+int bold = 0;
+int bnew = 0;
+int *b = &bold;
+int *rag = &sel;
+int *rao = &x1;
+int *ran = &aold;
+int *rbg = &sel;
+int *rbo = &x1;
+int *rbn = &x1;
+int *a = &rag;
+}
+
+P0(int **a, int **b, int **rag, int **rao, int **ran, int **rbg,
+   int **rbo, int **rbn, int **sel, int *aold, int *bold, int *bnew,
+   struct srcu_struct *s)
+{
+	smp_store_release(sel, ran);	// first transaction: flip
+	rcu_assign_pointer(*a, aold);	// settle, then retire to the pool
+	synchronize_srcu(s);		// __rcu_txn_synchronize_resolve()
+	*sel = rao;			// __rcu_txn_group_init()
+	*rao = aold;			// __rcu_txn_record_set()
+	*ran = b;
+	*rbo = bold;
+	*rbn = bnew;
+	*rag = sel;			// install
+	rcu_assign_pointer(*a, rag);
+	*rbg = sel;
+	rcu_assign_pointer(*b, rbg);
+	smp_store_release(sel, ran);	// flip
+	rcu_assign_pointer(*a, b);	// settle: a now points to b's node
+	rcu_assign_pointer(*b, bnew);
+}
+
+P1(int **a, int **b, int **rag, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *ta;
+	int *s0;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rag) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rag) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			ta = *r3;			// proxy->ptr[selector]
+		} else {
+			ta = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		ta = v;
+	}
+	if (ta == b) {
+		s0 = rcu_dereference(*ta);	// slot b, not resolved
+	}
+	rcu_read_unlock();
+}
+
+exists (1:ta=b /\ 1:s0=bold)
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+steal.litmus b/Documentation/litmus-tests/rcu/RCU-txn+steal.litmus
new file mode 100644
index 000000000000..867ad30949d4
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+steal.litmus
@@ -0,0 +1,80 @@
+C RCU-txn+steal
+
+(*
+ * Result: Never
+ *
+ * A descriptor may be stolen back before its grace period ends, when its
+ * CPU's pool runs out.  See the local transactions of lib/rcu_txn.c.  A
+ * reader that finds a proxy resolves it within a resolve section, as
+ * __rcu_txn_resolve_slow() does.  This is an atomic SRCU read-side critical
+ * section.  Within it, the reader loads the slot again and resolves what
+ * the slot now holds.  After the settle, the steal waits for the sections
+ * in flight.  It calls __rcu_txn_synchronize_resolve(), which uses
+ * synchronize_srcu_atomic().  So the reader never reads the stolen record,
+ * which a new transaction may then reuse.
+ *
+ * The record is rg, ro and rn (see RCU-txn+install).  Its proxy is
+ * installed in slot a when the writer starts, and the selector holds 0.
+ * After the steal, the writer stores junk into the record, as a new
+ * transaction may.  These are plain stores, as in the code.  See
+ * RCU-txn+steal+reuse for a whole second transaction.
+ *
+ * herd7 models synchronize_srcu_atomic() as synchronize_srcu().  Both wait
+ * for the same readers.  The first spins and the second sleeps.  herd7 has
+ * no interrupts either, so a resolve section does not disable them here.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n, int **junk,
+   struct srcu_struct *s)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle, then retire to the pool
+	synchronize_srcu(s);		// __rcu_txn_synchronize_resolve()
+	*rg = junk;			// reuse
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+sync+free+nosync.litmus b/Documentation/litmus-tests/rcu/RCU-txn+sync+free+nosync.litmus
new file mode 100644
index 000000000000..ab00d49b7b16
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+sync+free+nosync.litmus
@@ -0,0 +1,64 @@
+C RCU-txn+sync+free+nosync
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * Without a grace period between the settle and the free, a reader within a
+ * resolve section can read the record after it is freed.  herd7 also reports
+ * a data race between the stores to the freed record and the reader.
+ *
+ * Error injection into RCU-txn+sync+free.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n, int **junk)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle
+	*rg = junk;
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+sync+free+section+noreload.litmus b/Documentation/litmus-tests/rcu/RCU-txn+sync+free+section+noreload.litmus
new file mode 100644
index 000000000000..968441ee1fff
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+sync+free+section+noreload.litmus
@@ -0,0 +1,67 @@
+C RCU-txn+sync+free+section+noreload
+
+(*
+ * Result: Sometimes DATARACE
+ *
+ * The reader resolves the proxy it loaded before its resolve section.  It
+ * does not load the slot again within it.  The grace period need not wait
+ * for a section that begins after the settle.  So the reader can read the
+ * record after it is freed.  herd7 also reports a data race between the
+ * stores to the freed record and the reader.
+ *
+ * Error injection into RCU-txn+sync+free+section.  The rest is the same.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n, int **junk)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle
+	synchronize_rcu();		// kfree_rcu() of the descriptor
+	*rg = junk;
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		rcu_read_lock();	// interrupts off
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = v;			// resolve the proxy loaded before
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+		rcu_read_unlock();
+	} else {
+		t = v;
+	}
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+sync+free+section.litmus b/Documentation/litmus-tests/rcu/RCU-txn+sync+free+section.litmus
new file mode 100644
index 000000000000..e15bfafcd5a9
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+sync+free+section.litmus
@@ -0,0 +1,70 @@
+C RCU-txn+sync+free+section
+
+(*
+ * Result: Never
+ *
+ * As RCU-txn+sync+free, but the reader has no RCU read-side critical
+ * section of its own.  It still never reads the freed record.  It reads the
+ * record only within a resolve section.  This section disables interrupts,
+ * so it is an RCU read-side critical section.  rcu_read_lock() stands for it
+ * here, because herd7 has no interrupts.  Within the section, the reader
+ * loads the slot again.  It resolves a proxy only if the slot still holds
+ * it.
+ *
+ * A reader must still use the target it resolves within an RCU read-side
+ * critical section of its own: see RCU-txn+remove+nolock.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n, int **junk)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle
+	synchronize_rcu();		// kfree_rcu() of the descriptor
+	*rg = junk;
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		rcu_read_lock();	// interrupts off
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+		rcu_read_unlock();
+	} else {
+		t = v;
+	}
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/Documentation/litmus-tests/rcu/RCU-txn+sync+free.litmus b/Documentation/litmus-tests/rcu/RCU-txn+sync+free.litmus
new file mode 100644
index 000000000000..59dd41c80a46
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-txn+sync+free.litmus
@@ -0,0 +1,69 @@
+C RCU-txn+sync+free
+
+(*
+ * Result: Never
+ *
+ * A record outlives every reader that may read it.  rcu_txn_commit() frees
+ * the descriptor with kfree_rcu() after the settle.  A reader loads a slot
+ * and resolves it within one RCU read-side critical section.  Such a reader
+ * never reads the freed record.
+ *
+ * The record is rg, ro and rn, and the reader is the one of the code (see
+ * RCU-txn+install).  The record is installed when the writer starts.  After
+ * the flip, the settle and a grace period, the writer stores junk into the
+ * record.  The allocator may do this once kfree_rcu() has run.
+ *)
+
+{
+int jv = 9;
+int *junk = &jv;
+int *sel = &ro;
+int o = 1;
+int n = 1;
+int *rg = &sel;
+int *ro = &o;
+int *rn = &n;
+int *a = &rg;
+}
+
+P0(int **a, int **rg, int **ro, int **rn, int **sel, int *n, int **junk)
+{
+	smp_store_release(sel, rn);	// flip
+	rcu_assign_pointer(*a, n);	// settle
+	synchronize_rcu();		// kfree_rcu() of the descriptor
+	*rg = junk;
+	*ro = junk;
+	*rn = junk;
+}
+
+P1(int **a, int **rg, struct srcu_struct *s)
+{
+	int *v;
+	int *r0;
+	int *r1;
+	int *r2;
+	int *r3;
+	int *t;
+	int idx;
+
+	rcu_read_lock();
+	v = rcu_dereference(*a);
+	if (v == rg) {
+		idx = srcu_read_lock(s);	// enter the resolve section
+		r0 = smp_load_acquire(a);	// load the slot again
+		if (r0 == rg) {
+			r1 = *r0;			// proxy->group
+			r2 = smp_load_acquire(r1);	// group->selector
+			r3 = r2 + (r0 - r0);		// &proxy->ptr[selector]
+			t = *r3;			// proxy->ptr[selector]
+		} else {
+			t = r0;
+		}
+		srcu_read_unlock(s, idx);	// leave it
+	} else {
+		t = v;
+	}
+	rcu_read_unlock();
+}
+
+exists (1:r0=rg /\ (1:r1=junk \/ 1:t=junk))
diff --git a/MAINTAINERS b/MAINTAINERS
index 8ee37dc83c50..d79734e4e35c 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23492,6 +23492,7 @@ M:	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
 L:	rcu@vger.kernel.org
 S:	Maintained
 F:	Documentation/RCU/rcu_txn.rst
+F:	Documentation/litmus-tests/rcu/RCU-txn+*
 F:	include/linux/rcu_txn*.h
 F:	lib/rcu_txn*
 F:	lib/tests/rcu_txn_kunit.c
diff --git a/include/linux/rcu_txn.h b/include/linux/rcu_txn.h
index a5245f753a55..3f89508df09c 100644
--- a/include/linux/rcu_txn.h
+++ b/include/linux/rcu_txn.h
@@ -118,7 +118,8 @@
  *    and restores them when it ends, so it is also an RCU read-side critical
  *    section.  The reader reads the descriptor only within the section.  So
  *    the protection of the descriptor does not depend on the caller's own
- *    critical section.
+ *    critical section.  RCU-txn+recycle+own-section.litmus, in
+ *    Documentation/litmus-tests/rcu/, shows this protection.
  *    This needs RCU to watch the CPU: a reader must not resolve from the idle
  *    loop, or from a CPU that RCU sees as offline.  Any other context may
  *    resolve, NMI included.
diff --git a/lib/rcu_txn.c b/lib/rcu_txn.c
index b63e909e4ff2..e796c52a3cfc 100644
--- a/lib/rcu_txn.c
+++ b/lib/rcu_txn.c
@@ -46,6 +46,8 @@
  * __rcu_txn_synchronize_resolve().  The readers of the domain are NMI-safe.
  *
  * What a section protects is in "Readers and reclaim", in <linux/rcu_txn.h>.
+ * RCU-txn+steal.litmus, in Documentation/litmus-tests/rcu/, checks that a
+ * reader within a resolve section never reads a record that a steal took back.
  */
 DEFINE_STATIC_SRCU_ATOMIC(rcu_txn_resolve_srcu);
 
@@ -247,6 +249,10 @@ EXPORT_SYMBOL_IF_KUNIT(__rcu_txn_synchronize_resolve);
  * - The sections in flight.  If one began before the grace period, the wait
  *   flips the index and checks the counters again.  It spins with udelay()
  *   between checks: srcu_retry_check_delay, 5 us by default.
+ *
+ * RCU-txn+steal.litmus and RCU-txn+recycle.litmus, in
+ * Documentation/litmus-tests/rcu/, check that a reader never reads a
+ * descriptor that a steal or a reap gave back for reuse.
  */
 
 /*
@@ -390,7 +396,8 @@ static void rcu_txn_local_batch_done(struct rcu_head *rcu)
 	/*
 	 * This runs a grace period after the settles of the batch's
 	 * descriptors.  Store-release (D) pairs with the load-acquire (C) of
-	 * rcu_txn_local_reap().
+	 * rcu_txn_local_reap().  The pair orders the plain stores of a reuse
+	 * after this grace period: see RCU-txn+recycle+once-mark.litmus.
 	 */
 	smp_store_release(&b->state, RCU_TXN_BATCH_DONE);
 }
-- 
2.47.3

