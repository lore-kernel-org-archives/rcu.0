Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695561;
	b=zJ6YRt6RYAfcA/J1pLAg9R/c8W2LZuEBT4ZZuBzURmQjHYlsR7d6yLyC0TsRrcrA3iyJ
	 6RZal2ey7G+ao8KrMyp5k111xCSkODo54K9CDTSEcJkBD+BH74jw/0J1PMWr1OESrVG0v
	 QlG7z98NyL8Y4Cflb2I/cIxAF5EfT67X5DS47X/d6moLPzW2HChVUtLC2qu5fxfUSO6ny
	 jSbYIKNK9VPVGh7amDcopG+zwvu6rBshBLxrhAdykRv6J3YkANW443X/KzmafEQ0Ox1bu
	 NOf0C5kcVChGgZTButwDatmV4PT3xB4D53hPNbgJ5KbkofrEUbOnpsL8Hmd3MFjeXnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695561;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e2qn6DVwAxKgFN2jW+d3wYarompttztx4Tl57y70kro=;
	b=e27O55sFoJCJtfbYrqOByVUpLCR/Bccb8/+ixPCIzagQrTM0dZCT78YLp9E8kUFbW0Tx
	 cK4aErz9SbcF9wycxiFWx+Luomgbr63lOp5g6daX6++ISrvmOG/9e8eGwaBEHS6ybH8Ij
	 gU7q06BmuFKUuJv/5wJnWkXDA2CW2bAG7hQw8qnePpr3O4VM/86Z+al2z2UGhwikZdoqa
	 wx6QehJUZcd+UxbL8OTUnSeTWpHpsLzTf85Z2aAACav0aNp0OjwmP3uKt/jVXZ1GC+OXA
	 mMsMh+PyPLAMYmuC4wk9xAkvuVQRHqJmPWvvcND2ETfyl0OziZ2/0osfZrOWV4hzk3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bIK8d9dM;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AD1606A6B8;
	Sat, 19 Dec 2026 15:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6AD1606A6B8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=bIK8d9dM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1797695556;
	bh=e2qn6DVwAxKgFN2jW+d3wYarompttztx4Tl57y70kro=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=bIK8d9dMvcSgnLDLkQw33aOjnGYeoo2+5ls0tGuo6iohZUQl4y+KPBcQEkjLbcJ14
	 xuXaCn7V5fRRbIOz3drTZTxYAo9nFZGLj4Kc2zfHqEPG/xPLTNXSal5jB26uS1izEl
	 siOKCJGzF0ar8WnvGJLFAP9U7mHg7X5yuuPbdq6lZdKhNOA9nuFkadX8CAeac9fnI5
	 zkZAiU7za3x7Z+t1N+V467kqLxcByc0VY6CS3MMUXGI9aHR8bwO5q/2l5RwqyM01sT
	 /WtB46N7AFyZ4/wQm8BcXWeM7bjSLYEysbOe9qmnhSrMbSUAalPXitc0wb21vt7r5K
	 iLSt/AvTHEj/A==
Received: from thinkos.internal.efficios.com (unknown [IPv6:2606:6d00:100:4000:cacb:9855:de1f:ded2])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4js8DN3LLGzjd7;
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
Subject: [RFC PATCH v2 12/15] tools/memory-model: Let a grace period bound a plain load
Date: Sat, 19 Dec 2026 10:52:25 -0500
Message-ID: <20261219155230.1085431-13-mathieu.desnoyers@efficios.com>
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

An RCU reader loads a pointer in its critical section, then loads
through it.  An updater makes the pointer point elsewhere and waits for
a grace period.  After that, the object can be written again.  The grace
period ends after the reader's rcu_read_unlock(), so after its load
through the pointer.  So that load can be a plain load.

herd7 agrees when the process that waited for the grace period also does
the store.  It reports a data race when another process does the store,
after a hand-off through a store-release and a load-acquire.

Real code does this: an RCU callback marks an object free, and another
CPU reuses it.  The descriptor pool of rcu_txn in this series does so
(RCU-txn+recycle in the next patch).  herd7 then reports a false data
race.  Without this change, a test can silence it only with READ_ONCE()
on a load that the kernel code does not need to mark.

The diagram shows it.  P1 is the reader.  P0 makes the pointer y point
to z instead of x, waits for a grace period, then sets the done mark.
P2 stores to x once it finds the mark.

  P1                        P0                    P2
  rcu_read_lock()
  r0 = rcu_dereference(y): x
                            rcu_assign_pointer(y, z)
                            synchronize_rcu()
                              waits for P1
  r1 = *r0  (plain load)
  rcu_read_unlock()
                              returns
                            smp_store_release(done, 1)
                                              smp_load_acquire(done): 1
                                              x = 0  (plain store)

P1 found x in y, so its critical section began before the grace period.
The grace period then ends after its rcu_read_unlock().  With
READ_ONCE() in place of the plain load, herd7 reports no race.  So the
model already orders P1's load before P2's store, through the done mark.
Only the bound of the plain load is missing.

The data-race rules need a marked access to bound a plain access.
Commit 0031e38adf38 ("tools/memory-model: Add data-race detection")
defined these bounds.  A plain store is bounded through fence.  A plain
load is bounded through nonrw-fence, in r-pre-bounded and
r-post-bounded.  nonrw-fence is strong-fence plus release and acquire.
Commit 15aa25cbf0cc ("tools/memory-model: Change definition of
rcu-fence") then added rcu-fence to fence and to strong-fence.  Its
changelog says that this should have no effect on the model.  But
nonrw-fence is defined earlier in the file, from the first strong-fence.
The later "let strong-fence = strong-fence | rcu-fence" makes a new
strong-fence.  It does not change nonrw-fence.  So nonrw-fence kept the
old strong-fence, without rcu-fence.

A grace period still bounds the plain loads of the process that waits
for it: gp is in strong-fence.  rcu-fence orders a reader in another
process against the grace period.  It bounds a plain store, but not a
plain load.

Commit 4289ee7d5a83 ("tools/memory-model: Improve data-race detection")
came next.  Its changelog says that rcu-fence can order accesses in
different threads.  It says that this makes rcu-fence relevant to
data-race detection.  Neither changelog says that loads and stores
should differ here.

When P0 does the store itself, the check passes anyway.  rw-xbstar
accepts fence alone, from the load to the store, without any bound.
That term came from the same commit.  This is why only the hand-off case
reports a race.

Fix this by adding rcu-fence to nonrw-fence as well.  rcu-fence then
bounds a reader's plain load, as it already bounds a plain store.  Below
the new line, only r-pre-bounded and r-post-bounded use nonrw-fence.  So
the change affects only the bounds of plain loads.  It bounds them in
both directions.  A load in a reader that ends before a grace period is
bounded, and so is a load in a reader that begins after one.

Add RCU+sync+handoff.litmus, the test of the diagram.  Add
RCU+sync+handoff+after.litmus for the other direction: a reader that
begins after the grace period loads with a plain load what another
process stored before it.  Without this change, herd7 7.58 reports a
data race on each test, and the result is Sometimes.  With this change,
it reports no race, and the result is Never.  The other 49 litmus tests
of tools/memory-model/litmus-tests and of Documentation/litmus-tests
give the same results with and without this change.

Fixes: 15aa25cbf0cc ("tools/memory-model: Change definition of rcu-fence")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
---
 Documentation/litmus-tests/README             | 12 ++++
 .../rcu/RCU+sync+handoff+after.litmus         | 57 +++++++++++++++++++
 .../litmus-tests/rcu/RCU+sync+handoff.litmus  | 56 ++++++++++++++++++
 tools/memory-model/linux-kernel.cat           |  1 +
 4 files changed, 126 insertions(+)
 create mode 100644 Documentation/litmus-tests/rcu/RCU+sync+handoff+after.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU+sync+handoff.litmus

diff --git a/Documentation/litmus-tests/README b/Documentation/litmus-tests/README
index 4d4ec9c6f2cc..7207bd73133b 100644
--- a/Documentation/litmus-tests/README
+++ b/Documentation/litmus-tests/README
@@ -79,6 +79,18 @@ RCU+sync+free.litmus
     Both the above litmus tests demonstrate the RCU grace period guarantee
     that an RCU read-side critical section can never span a grace period.
 
+RCU+sync+handoff.litmus
+    Demonstrates that a plain load in an RCU read-side critical section
+    does not race with a plain store that follows a grace period.  This
+    holds even when a process other than the one that waited does the
+    store.
+
+RCU+sync+handoff+after.litmus
+    The other direction of RCU+sync+handoff.  A plain store that precedes
+    a grace period does not race with a plain load in an RCU read-side
+    critical section that begins after it.  This holds even when a
+    process other than the one that waited does the store.
+
 SRCU (/srcu directory)
 ----------------------
 
diff --git a/Documentation/litmus-tests/rcu/RCU+sync+handoff+after.litmus b/Documentation/litmus-tests/rcu/RCU+sync+handoff+after.litmus
new file mode 100644
index 000000000000..dcf426de1a65
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU+sync+handoff+after.litmus
@@ -0,0 +1,57 @@
+C RCU+sync+handoff+after
+
+(*
+ * Result: Never
+ *
+ * This litmus test demonstrates that a plain store that precedes a grace
+ * period does not race with a plain load in an RCU read-side critical
+ * section that begins after it.  This holds even when the store is done by
+ * a process other than the one that waited for the grace period.  It is
+ * the other direction of RCU+sync+handoff.
+ *
+ * P0 stores to x.  Then it sets a mark with a store-release.  P1 loads the
+ * mark with a load-acquire.  If it finds the mark set, it waits for a grace
+ * period, then sets a flag.
+ *
+ * P2 loads the flag, then loads x with a plain load if the flag is set.
+ * If P2 found the flag set, its critical section began after the grace
+ * period began, so after the store of P0.  So the grace period bounds this
+ * load, and P2 cannot miss the store of P0.
+ *)
+
+{
+int x = 0;
+int flag = 0;
+int done = 0;
+}
+
+P0(int *x, int *done)
+{
+	*x = 1;
+	smp_store_release(done, 1);
+}
+
+P1(int *done, int *flag)
+{
+	int r0;
+
+	r0 = smp_load_acquire(done);
+	if (r0) {
+		synchronize_rcu();
+		WRITE_ONCE(*flag, 1);
+	}
+}
+
+P2(int *x, int *flag)
+{
+	int r0;
+	int r1 = 1;
+
+	rcu_read_lock();
+	r0 = READ_ONCE(*flag);
+	if (r0)
+		r1 = *x;
+	rcu_read_unlock();
+}
+
+exists (1:r0=1 /\ 2:r0=1 /\ 2:r1=0)
diff --git a/Documentation/litmus-tests/rcu/RCU+sync+handoff.litmus b/Documentation/litmus-tests/rcu/RCU+sync+handoff.litmus
new file mode 100644
index 000000000000..163595c2d395
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU+sync+handoff.litmus
@@ -0,0 +1,56 @@
+C RCU+sync+handoff
+
+(*
+ * Result: Never
+ *
+ * This litmus test demonstrates that a plain load in an RCU read-side
+ * critical section does not race with a plain store that follows a grace
+ * period.  This holds even when the store is done by a process other than
+ * the one that waited for the grace period.
+ *
+ * P0 makes the pointer y point to z instead of x, and waits for a grace
+ * period.  Then it sets a mark with a store-release.  P2 loads the mark
+ * with a load-acquire.  If it finds the mark set, it stores to x.  Real
+ * code does this: an RCU callback marks an object free, and another CPU
+ * reuses it.
+ *
+ * P1 loads x through the pointer with a plain load.  If P1 found x in y,
+ * the grace period ends after its rcu_read_unlock(), so after this load.
+ * So the grace period bounds this load, and P1 cannot see the store of P2.
+ *)
+
+{
+int x = 1;
+int *y = &x;
+int z = 1;
+int done = 0;
+}
+
+P0(int *z, int **y, int *done)
+{
+	rcu_assign_pointer(*y, z);
+	synchronize_rcu();
+	smp_store_release(done, 1);
+}
+
+P1(int **y)
+{
+	int *r0;
+	int r1;
+
+	rcu_read_lock();
+	r0 = rcu_dereference(*y);
+	r1 = *r0;
+	rcu_read_unlock();
+}
+
+P2(int *x, int *done)
+{
+	int r0;
+
+	r0 = smp_load_acquire(done);
+	if (r0)
+		*x = 0;
+}
+
+exists (1:r0=x /\ 1:r1=0)
diff --git a/tools/memory-model/linux-kernel.cat b/tools/memory-model/linux-kernel.cat
index d7e7bf13c831..0b1a6ceb0ef2 100644
--- a/tools/memory-model/linux-kernel.cat
+++ b/tools/memory-model/linux-kernel.cat
@@ -164,6 +164,7 @@ let rec rcu-order = rcu-gp | srcu-gp |
 let rcu-fence = po ; rcu-order ; po?
 let fence = fence | rcu-fence
 let strong-fence = strong-fence | rcu-fence
+let nonrw-fence = nonrw-fence | rcu-fence
 
 (* rb orders instructions just as pb does *)
 let rb = prop ; rcu-fence ; hb* ; pb* ; [Marked]
-- 
2.47.3

