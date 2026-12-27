Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.69.130.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403559;
	b=t1mpygCmjPwAE3x+XnKNLRE5gWmd5FSuk6jAwCK1j6707uokKVwZfnq0AFGoX9c0J9mF
	 Kj9aohzBD31s55A/uDJ876FOmQVNGFXhOMwY+ZtlbmotIBg2sS7QD9EAPA60eGwomwqjY
	 wZKyt8Qir4u8G9T6OIo2XqEJDhd93d+qJDxzt/tWwZ13ajO1shbwwvEgVkOgcgtrT5Jdj
	 wwVGGT1VWJOY4rB7z4Ko7b6NCmfBo9BMVkix3cvYtS7tL8RRGo3QXvhD7l6c3bIN/tbzP
	 auairZZMqmY/whAm1wX1ZeBM/iR6PNhvlSrMZTcyNjZwcv3b5b3BZo60DmyCgRsX5wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403559;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8WYf9yaHla8tZ+S60HU6M9f/T6jFcZioGfZCkvkatw0=;
	b=Q2y/kdjfOXYMWV8/mU3v3aCqoEbYY7U5yUhZiqscljKfPhpazXZWhRIlV1Jy+x/2mlBr
	 Y+/TyRKmbdgzlFOCas+L4GnAtTEfyHs8R9aOwsJlPXJO4t7uPq2PJ+igmP2BYGin427AU
	 L455wBwym9yR32ujZmQcc5dRDhQ31bS+6bo3JpaTnAOFXnFF9+npNrNZ1f9YwRpCFHLUt
	 oLE5WPWIb8Fe6rtycslCGfMXx/9tk0wgDVG56l4bTxNqB/+gLglaQJWjiA34qzF5xrCFD
	 8k9he8ayIh8R8ECRmWrlxRfIj/GWW9IvcEizMqrKEPlY3l0fb1lW4fXYSx8SpAtk62A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=p05yn5zP;
	arc=none smtp.remote-ip=158.69.130.18
Received: from smtpout.efficios.com (smtpout.efficios.com [158.69.130.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F5B606A31A;
	Sun, 27 Dec 2026 20:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1F5B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=smtpout1 header.b=p05yn5zP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
	s=smtpout1; t=1798403550;
	bh=8WYf9yaHla8tZ+S60HU6M9f/T6jFcZioGfZCkvkatw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=p05yn5zPLMceB0ej0Fr0+j2JfYQSdAuv5kLlOaxgXfS0cjr3YYe5nOeT3YTGrtrTf
	 Zrzzl90N0N8TTAvLOIslMPtb25R9DRkQuSZATO6NYAb+qE0GPPcF+p0LVoR3ANVyEi
	 10IV0uxnlfXAipkiRcgjvYnUXN6HJEmq7PcKNPwz56e6nxQdm6zcMmO/jDS6pblGAc
	 fA5rRUfIFblZEmGbJ79ojqGPnYfJOjmhWarxoyooZu4hNUDl075CHTtwlzIXjfhxfO
	 2FsDu3OcmaFodxt9JV8WhlqjKIuUsSC43F98h+lJFN3oqOtyVwQaEJZFLKekbfxMs7
	 hIncchbMurnyQ==
Received: from thinkos.internal.efficios.com (unknown [146.71.12.245])
	by smtpout.efficios.com (Postfix) with ESMTPSA id 4jyB3f21wvzkb1;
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
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>,
	Joel Fernandes <joelagnelf@nvidia.com>
Subject: [RFC PATCH 1/4] locking/barriers: Introduce smp_wmb__before_release()
Date: Sun, 27 Dec 2026 15:32:23 -0500
Message-ID: <09e0c91e1698a864e9bd9dea5aef5439d0677077.1798403086.git.mathieu.desnoyers@efficios.com>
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

A store-release orders the earlier accesses before itself. It does not
order them before the stores which come later. This matters when an object
is published with a store-release, and a later store of the same CPU
publishes it again through another pointer:

  obj->value = 42;
  smp_store_release(&a->next, obj);
  WRITE_ONCE(b->next, obj);

A CPU which finds the object through b->next may not see its value. The
updaters of the RCU lists and of the rbtree can do this.

An smp_wmb() before the store-release gives this order. But it would be a
second barrier on most architectures with weakly ordered stores, such as
powerpc and riscv. Their store-release already has a barrier before its
store, which also orders the later stores. x86, s390 and sparc keep stores
in order.

Only arm64 and parisc need more. Their store-release is a single store
instruction, which does not order the later stores.

Add smp_wmb__before_release() for this. It is a write barrier on arm64 and
parisc, and is empty on the other architectures.

On parisc, the store-release is an ordered store. A plain store is weakly
ordered, because the kernel does not set PSW[O]. The PA-RISC 2.0 manual
(appendix G) gives no order between an ordered store and a later weakly
ordered store.

Signed-off-by: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: stable@vger.kernel.org # v3.15+
---
 Documentation/memory-barriers.txt | 24 ++++++++++++++++++++++
 arch/arm64/include/asm/barrier.h  |  3 +++
 arch/parisc/include/asm/barrier.h |  6 ++++++
 include/asm-generic/barrier.h     | 33 +++++++++++++++++++++++++++++++
 scripts/checkpatch.pl             |  1 +
 5 files changed, 67 insertions(+)

diff --git a/Documentation/memory-barriers.txt b/Documentation/memory-barriers.txt
index 61b7317bcf2eb..b87dd7793e1d6 100644
--- a/Documentation/memory-barriers.txt
+++ b/Documentation/memory-barriers.txt
@@ -1884,6 +1884,30 @@ There are some more advanced barrier functions:
      compiler barrier in a UP compilation.
 
 
+ (*) smp_wmb__before_release();
+
+     This is for use just before a store-release, such as smp_store_release().
+     A store-release orders the earlier accesses before itself, but it does not
+     order them before the stores which come later.  With this barrier, the
+     earlier stores are also ordered before all the stores which come after the
+     store-release.
+
+     As an example, consider a piece of code that publishes an object, then
+     publishes it again through another pointer:
+
+	obj->value = 42;
+	smp_wmb__before_release();
+	smp_store_release(&a->next, obj);
+	WRITE_ONCE(b->next, obj);
+
+     A CPU which finds the object through b->next, and follows this pointer,
+     sees obj->value == 42.  Without the barrier, it may not.
+
+     This is an empty macro on the architectures whose store-release already
+     gives this order.  Always use it with a store-release: no order is
+     guaranteed without one.
+
+
  (*) smp_mb__before_atomic();
  (*) smp_mb__after_atomic();
 
diff --git a/arch/arm64/include/asm/barrier.h b/arch/arm64/include/asm/barrier.h
index 1f7a4908dca5f..ff0e5bcfec071 100644
--- a/arch/arm64/include/asm/barrier.h
+++ b/arch/arm64/include/asm/barrier.h
@@ -166,6 +166,9 @@ static __always_inline unsigned long __ternary_nospec_eq(unsigned long x,
 #define __smp_rmb()	dmb(ishld)
 #define __smp_wmb()	dmb(ishst)
 
+/* STLR does not order the stores which come after it. */
+#define __smp_wmb__before_release()	__smp_wmb()
+
 #define __smp_store_release(p, v)					\
 do {									\
 	typeof(p) __p = (p);						\
diff --git a/arch/parisc/include/asm/barrier.h b/arch/parisc/include/asm/barrier.h
index 519b1903c5ed3..6ea7c6b1382b2 100644
--- a/arch/parisc/include/asm/barrier.h
+++ b/arch/parisc/include/asm/barrier.h
@@ -30,6 +30,12 @@
 #define __smp_rmb()	mb()
 #define __smp_wmb()	mb()
 
+/*
+ * An ordered store does not order the weakly ordered stores which come after
+ * it (PA-RISC 2.0 Architecture, appendix G, "Ordering Requirements").
+ */
+#define __smp_wmb__before_release()	__smp_wmb()
+
 #define __smp_store_release(p, v)					\
 do {									\
 	typeof(p) __p = (p);						\
diff --git a/include/asm-generic/barrier.h b/include/asm-generic/barrier.h
index b99cb57dfcccc..0d6f07361e044 100644
--- a/include/asm-generic/barrier.h
+++ b/include/asm-generic/barrier.h
@@ -135,6 +135,16 @@
 #define __smp_mb__after_atomic()	__smp_mb()
 #endif
 
+/*
+ * Empty by default. The default is correct when __smp_store_release() has a
+ * barrier before its store, or when the architecture keeps stores in order.
+ * Define it as a write barrier when __smp_store_release() is a single store
+ * instruction which does not order the later stores.
+ */
+#ifndef __smp_wmb__before_release
+#define __smp_wmb__before_release()	do { } while (0)
+#endif
+
 #ifndef __smp_store_release
 #define __smp_store_release(p, v)					\
 do {									\
@@ -219,6 +229,29 @@ do {									\
 #define virt_store_release(p, v) do { kcsan_release(); __smp_store_release(p, v); } while (0)
 #define virt_load_acquire(p) __smp_load_acquire(p)
 
+/**
+ * smp_wmb__before_release() - Order later stores after earlier stores
+ *
+ * A store-release orders the earlier accesses before itself, but not before the
+ * stores which come later. Use this just before a store-release. The stores
+ * before it are then ordered before the store-release and before all the stores
+ * after the store-release.
+ *
+ * Use it to publish an object which a later store can publish again through
+ * another pointer.
+ *
+ * Always use it with a store-release: no order is guaranteed without one. A
+ * store between the two is ordered before the store-release, but not before the
+ * later stores.
+ */
+#ifndef smp_wmb__before_release
+#ifdef CONFIG_SMP
+#define smp_wmb__before_release()	do { kcsan_wmb(); __smp_wmb__before_release(); } while (0)
+#else
+#define smp_wmb__before_release()	do { } while (0)
+#endif
+#endif
+
 /**
  * smp_acquire__after_ctrl_dep() - Provide ACQUIRE ordering after a control dependency
  *
diff --git a/scripts/checkpatch.pl b/scripts/checkpatch.pl
index b8b64f7201915..c796520b9571f 100755
--- a/scripts/checkpatch.pl
+++ b/scripts/checkpatch.pl
@@ -6771,6 +6771,7 @@ sub process {
 		my $barrier_stems = qr{
 			mb__before_atomic|
 			mb__after_atomic|
+			wmb__before_release|
 			store_release|
 			load_acquire|
 			store_mb|
-- 
2.47.3

