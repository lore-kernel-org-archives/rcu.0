Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403559;
	b=5YzwhBJyXbMVD50Guk9ZwTHSAceRTT0oU8QyXSNqYfEjUNA2q75VbuBh7ld6mr6IBGOt
	 tugzWzfKWCngQVTR+4XsEG6FjIpnjRLEJFXgdVu4gJ7B21DKVWP6RyXBpCCRrwTyMJs/F
	 vN3l/XgloaIz0WrXc6SSacs/ByzNbzThPv0r/MhVMRkb+ni5iu6vQliwIESGJaqb//FS8
	 NkU3eDf4ADRAOxaBljYsDWR7S2OokWSfYVP2DxDLpxtk0vHrd1HCf3ZGj/B1Rclrs5MIc
	 vPSIzp8RqdNRyHHX6NrFrt74KX+QiU4u0H3lPbD/U1NQzj7yjvn1KAQxVvVa0T5E78A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403559;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uBlKI8I5Xbqbb4jEZiSzYiB8BazFz7NrCLjRujFe6IQ=;
	b=Ei8luPKQNz5famwYa4WE0Jyd9roxXEboCUws5JoeGvYd9gHlXGWdCZR/Ch+Wikgj7CaG
	 Pjc4te26wX0OLIL4gnm+xqVhsoDM7aQpOdeb/bDzV3YZHN9x4ngUythw13CnjevPmJ9e9
	 eaSbnOIxJf1R1Iwm0ElKfTw+0T8HlT8dgxP+eWdaCbexgBtvM+oRnxd67grExLOA+dVc0
	 NQUt0r4eziUhjc5m+9Vzdh60xlkreEz1Xu6OUHn4CwP4h0LtoOLe+B21zOBcVFDIsNXXN
	 I+UBgtz0ocDLMcKgu/DAyf3tlhFTgGvUr+EXaMiS9FawkiFiAymMVt5z2+YAmnKBKcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RTXC5az1;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4047606A324;
	Sun, 27 Dec 2026 20:32:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4047606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=RTXC5az1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1798403551;
	bh=uBlKI8I5Xbqbb4jEZiSzYiB8BazFz7NrCLjRujFe6IQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RTXC5az1YbWSdjzbCq6LZmHG60f6MTXhjaEqc/w+wbpnsZU8oUFhzmPuSgQXxxskB
	 uqaQJxYyUGFPftCFjyPPQbz5YJ99Kibh2VxKn2b4NjzllVSMJHpiMh8jAgVkFUv2y4
	 8s7yTHsqbSqQqaLcWmeK7ZxQWDH3RoPrUmFauu/ycv+l0AHu3xPP4FHy4RSxHHujeq
	 74ftNWOGpfMTmLFfKsvSM93NLh4uV06/mafyPfhCIwonYFiROGnAUStMxp/BQ+oGg3
	 xiRjcHDvHoxId3UTk+u+9/LPQFQ1nPs35d51fMeyTjVMc2l4qd+6FnzT62uevz7LCn
	 s8SvGfBwXJAtA==
Received: from thinkos.internal.efficios.com (unknown [146.71.12.245])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jyB3f6Vc6zkb3;
	Sun, 27 Dec 2026 15:32:30 -0500 (EST)
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alan Stern <stern@rowland.harvard.edu>,
	Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>,
	Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>,
	lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	Helge Deller <deller@gmx.de>,
	linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>,
	linux-doc@vger.kernel.org
Subject: [RFC PATCH 3/4] rcu: Order initialization before the stores after rcu_assign_pointer()
Date: Sun, 27 Dec 2026 15:32:25 -0500
Message-ID: <054b589321e3d40b24ad8dedc57663f0a5ce154b.1798403086.git.mathieu.desnoyers@efficios.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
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

rcu_assign_pointer() publishes an object with a store-release. This orders
the initialization of the object before this store, but not before the
stores which come later. A later store of the same CPU can publish the
object again through another pointer. An example with an RCU list:

  list_add_rcu(N, E);    /* rcu_assign_pointer() of E->next = N */
  list_del_rcu(E);       /* WRITE_ONCE() of prev->next = N */

On arm64 and parisc, a reader which finds N through prev->next may then see
N before its initialization. It would follow an invalid ->next pointer, and
could crash the kernel. The rotations of an rbtree have the same problem,
after rb_link_node_rcu(). Some networking code does these steps. This was
found by reading the code, and was not reproduced. The LKMM and the arm64
model allow it.

The comment of RCU_INIT_POINTER() allows this second store without any
ordering, if the object did not change since rcu_assign_pointer(). This was
correct when rcu_assign_pointer() had a write barrier, which also ordered
the later stores. Commit 88c1863066cc ("rcu: Define rcu_assign_pointer() in
terms of smp_store_release()") replaced it with a store-release, to order
the earlier reads too. On arm64, the order of the later stores was lost. On
parisc, it was lost when commit e96ebd589deb ("parisc: Implement
__smp_store_release and __smp_load_acquire barriers") replaced the barrier
of the store-release with a single store instruction.

Fix this by adding smp_wmb__before_release() before the store-release. Only
arm64 and parisc get a new barrier. Its cost was not measured.

The barrier is not only in the RCU list and rbtree functions. Other code
has its own RCU lists and trees, which were not checked.

Fixes: 88c1863066cc ("rcu: Define rcu_assign_pointer() in terms of smp_store_release()")
Fixes: e96ebd589deb ("parisc: Implement __smp_store_release and __smp_load_acquire barriers")
Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org
---
 Documentation/RCU/whatisRCU.rst               |  3 +-
 Documentation/litmus-tests/README             | 11 ++++++
 .../rcu/RCU-list-add+assign+del.litmus        | 38 +++++++++++++++++++
 .../rcu/RCU-list-add+release+del.litmus       | 38 +++++++++++++++++++
 .../rcu/RCU-rbtree-link+assign+rotate.litmus  | 35 +++++++++++++++++
 .../rcu/RCU-rbtree-link+release+rotate.litmus | 34 +++++++++++++++++
 include/linux/rcupdate.h                      | 10 ++++-
 .../Documentation/explanation.txt             |  4 +-
 .../Documentation/herd-representation.txt     |  2 +-
 .../Documentation/litmus-tests.txt            |  7 ++--
 tools/memory-model/Documentation/ordering.txt |  5 ++-
 tools/memory-model/Documentation/recipes.txt  |  7 ++--
 tools/memory-model/linux-kernel.def           |  2 +-
 13 files changed, 182 insertions(+), 14 deletions(-)
 create mode 100644 Documentation/litmus-tests/rcu/RCU-list-add+assign+del.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-list-add+release+del.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-rbtree-link+assign+rotate.litmus
 create mode 100644 Documentation/litmus-tests/rcu/RCU-rbtree-link+release+rotate.litmus

diff --git a/Documentation/RCU/whatisRCU.rst b/Documentation/RCU/whatisRCU.rst
index e6767baff2d34..3ff29c87dd142 100644
--- a/Documentation/RCU/whatisRCU.rst
+++ b/Documentation/RCU/whatisRCU.rst
@@ -267,7 +267,8 @@ rcu_assign_pointer()
 	Its ordering properties are that of a store-release operation,
 	that is, any prior loads and stores required to initialize the
 	structure are ordered before the store that publishes the pointer
-	to that structure.
+	to that structure.  Prior stores are also ordered before the later
+	stores of the same CPU.
 
 	Perhaps just as important, rcu_assign_pointer() serves to document
 	(1) which pointers are protected by RCU and (2) the point at which
diff --git a/Documentation/litmus-tests/README b/Documentation/litmus-tests/README
index 6c666f3422ea3..015acbbb86ca6 100644
--- a/Documentation/litmus-tests/README
+++ b/Documentation/litmus-tests/README
@@ -74,6 +74,17 @@ MP+onceassign+derefonce.litmus (under tools/memory-model/litmus-tests/)
     Demonstrates the use of rcu_assign_pointer() and rcu_dereference() to
     ensure that an RCU reader will not see pre-initialization garbage.
 
+RCU-list-add+assign+del.litmus
+RCU-rbtree-link+assign+rotate.litmus
+    An updater publishes an object with rcu_assign_pointer(), then publishes
+    it again with WRITE_ONCE() through another pointer. An RCU reader sees
+    the object initialized.
+
+RCU-list-add+release+del.litmus
+RCU-rbtree-link+release+rotate.litmus
+    As above, but with smp_store_release(). The reader can see the object
+    before its initialization.
+
 RCU+sync+read.litmus
 RCU+sync+free.litmus
     Both the above litmus tests demonstrate the RCU grace period guarantee
diff --git a/Documentation/litmus-tests/rcu/RCU-list-add+assign+del.litmus b/Documentation/litmus-tests/rcu/RCU-list-add+assign+del.litmus
new file mode 100644
index 0000000000000..45b02f2a60db0
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-list-add+assign+del.litmus
@@ -0,0 +1,38 @@
+C RCU-list-add+assign+del
+
+(*
+ * Result: Never
+ *
+ * The list is A -> B. "a" is A->next, "b" is B->next, and "n" is the content of
+ * N. An updater adds N after B, then deletes B. A reader which finds N through
+ * A sees it initialized, because of rcu_assign_pointer().
+ *)
+
+{
+a=b;
+b=head;
+}
+
+P0(int **a, int **b, int *n)
+{
+	int *r2;
+
+	WRITE_ONCE(*n, 1);
+	rcu_assign_pointer(*b, n);	// list_add_rcu(N, B)
+	r2 = READ_ONCE(*b);		// list_del_rcu(B)
+	WRITE_ONCE(*a, r2);
+}
+
+P1(int **a, int *n)
+{
+	int *r0;
+	int r1 = 1;
+
+	rcu_read_lock();
+	r0 = rcu_dereference(*a);
+	if (r0 == n)
+		r1 = READ_ONCE(*r0);
+	rcu_read_unlock();
+}
+
+exists (1:r0=n /\ 1:r1=0)
diff --git a/Documentation/litmus-tests/rcu/RCU-list-add+release+del.litmus b/Documentation/litmus-tests/rcu/RCU-list-add+release+del.litmus
new file mode 100644
index 0000000000000..9cb6caf56c616
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-list-add+release+del.litmus
@@ -0,0 +1,38 @@
+C RCU-list-add+release+del
+
+(*
+ * Result: Sometimes
+ *
+ * As RCU-list-add+assign+del, with smp_store_release() in place of
+ * rcu_assign_pointer(). The store-release does not order the initialization
+ * of N before the store of the deletion.
+ *)
+
+{
+a=b;
+b=head;
+}
+
+P0(int **a, int **b, int *n)
+{
+	int *r2;
+
+	WRITE_ONCE(*n, 1);
+	smp_store_release(b, n);	// list_add_rcu(N, B)
+	r2 = READ_ONCE(*b);		// list_del_rcu(B)
+	WRITE_ONCE(*a, r2);
+}
+
+P1(int **a, int *n)
+{
+	int *r0;
+	int r1 = 1;
+
+	rcu_read_lock();
+	r0 = rcu_dereference(*a);
+	if (r0 == n)
+		r1 = READ_ONCE(*r0);
+	rcu_read_unlock();
+}
+
+exists (1:r0=n /\ 1:r1=0)
diff --git a/Documentation/litmus-tests/rcu/RCU-rbtree-link+assign+rotate.litmus b/Documentation/litmus-tests/rcu/RCU-rbtree-link+assign+rotate.litmus
new file mode 100644
index 0000000000000..014cdbf3f1680
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-rbtree-link+assign+rotate.litmus
@@ -0,0 +1,35 @@
+C RCU-rbtree-link+assign+rotate
+
+(*
+ * Result: Never
+ *
+ * "root" points to the root G ("g") of the tree. "link" is the child pointer
+ * of a node below G. "n" is the content of N. An updater links the new node N
+ * at "link", then a rotation makes N the root. A reader which finds N at the
+ * root sees it initialized, because of rcu_assign_pointer().
+ *)
+
+{
+root=g;
+}
+
+P0(int **root, int **link, int *n)
+{
+	WRITE_ONCE(*n, 1);
+	rcu_assign_pointer(*link, n);	// rb_link_node_rcu()
+	WRITE_ONCE(*root, n);		// rb_insert_color()
+}
+
+P1(int **root, int *n)
+{
+	int *r0;
+	int r1 = 1;
+
+	rcu_read_lock();
+	r0 = rcu_dereference(*root);
+	if (r0 == n)
+		r1 = READ_ONCE(*r0);
+	rcu_read_unlock();
+}
+
+exists (1:r0=n /\ 1:r1=0)
diff --git a/Documentation/litmus-tests/rcu/RCU-rbtree-link+release+rotate.litmus b/Documentation/litmus-tests/rcu/RCU-rbtree-link+release+rotate.litmus
new file mode 100644
index 0000000000000..cd65ca004d08f
--- /dev/null
+++ b/Documentation/litmus-tests/rcu/RCU-rbtree-link+release+rotate.litmus
@@ -0,0 +1,34 @@
+C RCU-rbtree-link+release+rotate
+
+(*
+ * Result: Sometimes
+ *
+ * As RCU-rbtree-link+assign+rotate, with smp_store_release() in place of
+ * rcu_assign_pointer(). The store-release does not order the initialization
+ * of N before the store of the rotation.
+ *)
+
+{
+root=g;
+}
+
+P0(int **root, int **link, int *n)
+{
+	WRITE_ONCE(*n, 1);
+	smp_store_release(link, n);	// rb_link_node_rcu()
+	WRITE_ONCE(*root, n);		// rb_insert_color()
+}
+
+P1(int **root, int *n)
+{
+	int *r0;
+	int r1 = 1;
+
+	rcu_read_lock();
+	r0 = rcu_dereference(*root);
+	if (r0 == n)
+		r1 = READ_ONCE(*r0);
+	rcu_read_unlock();
+}
+
+exists (1:r0=n /\ 1:r1=0)
diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
index 3f74ae6d6e1f2..cf2600a180514 100644
--- a/include/linux/rcupdate.h
+++ b/include/linux/rcupdate.h
@@ -548,6 +548,12 @@ context_unsafe(								\
  * assignment.  More importantly, this call documents which pointers
  * will be dereferenced by RCU read-side code.
  *
+ * The prior initialization is also ordered before the later stores of the
+ * same CPU.  So the updater can publish the same object again through
+ * another pointer without more ordering (see case 3 of
+ * RCU_INIT_POINTER()).  For example, deleting the previous entry of an RCU
+ * list does this.  Assigning a constant NULL gives no ordering.
+ *
  * In some special cases, you may use RCU_INIT_POINTER() instead
  * of rcu_assign_pointer().  RCU_INIT_POINTER() is a bit faster due
  * to the fact that it does not constrain either the CPU or the compiler.
@@ -571,8 +577,10 @@ context_unsafe(							      \
 									      \
 	if (__builtin_constant_p(v) && (_r_a_p__v) == (uintptr_t)NULL)	      \
 		WRITE_ONCE((p), (typeof(p))(_r_a_p__v));		      \
-	else								      \
+	else {								      \
+		smp_wmb__before_release();				      \
 		smp_store_release(&p, RCU_INITIALIZER((typeof(p))_r_a_p__v)); \
+	}								      \
 )
 
 /**
diff --git a/tools/memory-model/Documentation/explanation.txt b/tools/memory-model/Documentation/explanation.txt
index df7cb113cbdb8..f8b54641f332f 100644
--- a/tools/memory-model/Documentation/explanation.txt
+++ b/tools/memory-model/Documentation/explanation.txt
@@ -2727,8 +2727,8 @@ the value of x, there is nothing for the smp_rmb() fence to act on.
 The LKMM defines a few extra synchronization operations in terms of
 things we have already covered.  In particular, rcu_dereference() is
 treated as READ_ONCE() and rcu_assign_pointer() is treated as
-smp_store_release() -- which is basically how the Linux kernel treats
-them.
+smp_wmb__before_release() followed by smp_store_release() -- which is
+basically how the Linux kernel treats them.
 
 Although we said that plain accesses are not linked by the ppo
 relation, they do contribute to it indirectly.  Firstly, when there is
diff --git a/tools/memory-model/Documentation/herd-representation.txt b/tools/memory-model/Documentation/herd-representation.txt
index 95ad4b6ea7301..87bc6bb6b394f 100644
--- a/tools/memory-model/Documentation/herd-representation.txt
+++ b/tools/memory-model/Documentation/herd-representation.txt
@@ -56,7 +56,7 @@
     |                rcu_read_unlock | F[rcu-unlock]                             |
     |                synchronize_rcu | F[sync-rcu]                               |
     |                rcu_dereference | R[ONCE]                                   |
-    |             rcu_assign_pointer | W[RELEASE]                                |
+    |             rcu_assign_pointer | F[wmb-before-release] ->po W[RELEASE]     |
     |                 srcu_read_lock | R[srcu-lock]                              |
     |                 srcu_down_read |                                           |
     |               srcu_read_unlock | W[srcu-unlock]                            |
diff --git a/tools/memory-model/Documentation/litmus-tests.txt b/tools/memory-model/Documentation/litmus-tests.txt
index acac527328a1f..cadbfa2e410dc 100644
--- a/tools/memory-model/Documentation/litmus-tests.txt
+++ b/tools/memory-model/Documentation/litmus-tests.txt
@@ -1001,9 +1001,10 @@ Limitations of the Linux-kernel memory model (LKMM) include:
 
 	Here are specific limitations:
 
-	a.	When rcu_assign_pointer() is passed NULL, the Linux
-		kernel provides no ordering, but LKMM models this
-		case as a store release.
+	a.	When rcu_assign_pointer() is passed a constant NULL, the
+		Linux kernel provides no ordering.  LKMM models this case
+		like any other value, as smp_wmb__before_release()
+		followed by a store release.
 
 	b.	The "unless" RMW operations are not currently modeled:
 		atomic_long_add_unless(), atomic_inc_unless_negative(),
diff --git a/tools/memory-model/Documentation/ordering.txt b/tools/memory-model/Documentation/ordering.txt
index 7ab3744929d87..631144c042f50 100644
--- a/tools/memory-model/Documentation/ordering.txt
+++ b/tools/memory-model/Documentation/ordering.txt
@@ -299,8 +299,9 @@ o	RCU's rcu_assign_pointer() operation.  This is the same as
 	smp_store_release() except that: (1) It takes the pointer to
 	be assigned to instead of a pointer to that pointer, (2) It
 	is intended to be used in conjunction with rcu_dereference()
-	and similar rather than smp_load_acquire(), and (3) It checks
-	for an RCU-protected pointer in "sparse" runs.
+	and similar rather than smp_load_acquire(), (3) It checks
+	for an RCU-protected pointer in "sparse" runs, and (4) It also
+	orders prior stores before the stores which follow it.
 
 o	Value-returning RMW operations whose names end in _release,
 	such as atomic_fetch_add_release() and cmpxchg_release().
diff --git a/tools/memory-model/Documentation/recipes.txt b/tools/memory-model/Documentation/recipes.txt
index 52115ee5f3939..e049db1df437e 100644
--- a/tools/memory-model/Documentation/recipes.txt
+++ b/tools/memory-model/Documentation/recipes.txt
@@ -273,9 +273,10 @@ pointers.  The general approach is shown below:
 In this example, if the final value of r0 is &x then the final value of
 r1 must be 1.
 
-The rcu_assign_pointer() macro has the same ordering properties as does
-smp_store_release(), but the rcu_dereference() macro orders the load only
-against later accesses that depend on the value loaded.  A dependency
+The rcu_assign_pointer() macro has the ordering properties of
+smp_store_release(), and also orders the earlier stores before the later
+stores.  But the rcu_dereference() macro orders the load only against
+later accesses that depend on the value loaded.  A dependency
 is present if the value loaded determines the address of a later access
 (address dependency, as shown above), the value written by a later store
 (data dependency), or whether or not a later store is executed in the
diff --git a/tools/memory-model/linux-kernel.def b/tools/memory-model/linux-kernel.def
index bf90d36e38886..d4f88687ef3f9 100644
--- a/tools/memory-model/linux-kernel.def
+++ b/tools/memory-model/linux-kernel.def
@@ -12,7 +12,7 @@ WRITE_ONCE(X,V) { __store{ONCE}(X,V); }
 // Release Acquire and friends
 smp_store_release(X,V) { __store{RELEASE}(*X,V); }
 smp_load_acquire(X) __load{ACQUIRE}(*X)
-rcu_assign_pointer(X,V) { __store{RELEASE}(X,V); }
+rcu_assign_pointer(X,V) { __fence{wmb-before-release}; __store{RELEASE}(X,V); }
 rcu_dereference(X) __load{ONCE}(X)
 smp_store_mb(X,V) { __store{ONCE}(X,V); __fence{MB}; }
 
-- 
2.47.3

