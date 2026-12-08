Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764863;
	b=ApK3Gh5r9AiEKOQyNmoeRxHZYRsHMwi6BF05Fmw5/fvGv8WAZ5a/QqEDLf/EG/o2/Jd1
	 ndwHq/T2ZetjrvznBJlxTu5lKQPgqb8pdn1E5vIK5OK8OANRMs9VvX3sydLurBJK9c/8Q
	 Z9ikWq34u7fYBNftHmHLAXLGv96WUc6ALXLGEq70IFdTmuKMI2iLVFBZzPh75XTO4gNAG
	 3ArNX/JIDVxLPWOOM2O8uB/j9R/LYPAGeVdmCJeEPcsrCxYkccyCOeXBhS4nAR6454Y60
	 31xvO8uRik+R/ttLyPxcW+sphptVY2oo6wDQDiDQ7Se5QUv1yVfwOcylYShPjauLumA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4ubw6fG5dZSP3M+JCwg3W4Nezs/0nF8HgXidcHhrmNA=;
	b=ojP1as0GPDBVh3sawMkNeeUBmXPcHfxSQvsyF65b5ccdS2eGfFYtajWUXZ036Yz8NMmk
	 tLforCI0J8CnNb8oBoVnKtjoF1XhrsaD3jRTW00r1t1Kv+Gr44y/zeGGCzjF9Wxt1fAQM
	 fNCPC/FXoEwlL7gwk01jH50jyXvu2h+71ArI90q4YYfL3m7zvpdKCmlvceYqQJB1evMXv
	 EuOn9ac6o4TKvz/E/tqEHI+VjZN7wCtOp0PMMUKS4bW4FD9Wuy1f16KKtlfWb4O68T7LM
	 o+OMV6k+mZsB8E/zBtpRjeh4+HYrqaJQMxJuzP8VjpQD2w2Ng/p2QykCG3w83fKhgUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+CZVT8r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AD13606A33A;
	Tue,  8 Dec 2026 21:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+CZVT8r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EA2F1F0092B;
	Tue,  8 Dec 2026 21:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764862;
	bh=4ubw6fG5dZSP3M+JCwg3W4Nezs/0nF8HgXidcHhrmNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R+CZVT8rau2aGCl0i6KLGnoZ8ILX2fLbOA1sBsHXkAaNBfINm+6uYz38zxykTwBBk
	 QZ3JF1e1NfJLqAq9c0ESgS1ZTr3WkqrMvi76fIUcQUYjlSUQzMTnQya+mHHy6eogZC
	 nrbp2Yjy1tnrI748y4Xcv+cxkFUVMOkvxsQ0/p2nqsGZctDUK9GhYeSnkBMUPADzIy
	 fQhcfZytSB0iPH9SFA8U32+U0rzSrd0SG/Pzkh2JqoGTLWdiJhAqSjUHgpV1NC4MnM
	 JE/t8wiTlojZb8XH7tfgEe5WNkgwsNLhvSQg+ANep6dZyXoCuqE0udXUwHsV5DIHJQ
	 BZSp/645ZDkQw==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	rcu@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Dennis Zhou <dennis@kernel.org>
Subject: [PATCH v4 04/31] bpf: Make the BPF trampoline helpers __always_inline
Date: Tue,  8 Dec 2026 13:19:56 -0800
Message-ID: <20261208212023.2149318-5-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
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

The BPF trampoline calls __bpf_prog_enter*() before each program and
__bpf_prog_exit*() after it, and calls __bpf_tramp_enter() and
__bpf_tramp_exit() around the traced function. These functions are
notrace: if anything they call could run a BPF program, attaching a
program there would recurse without bound. The recursion check in
__bpf_prog_enter_recur() does not prevent this, because the trampoline
calls the enter and exit functions even for a program it then skips.
For the same reason, btf_id_deny already rejects attaching to the
out-of-line migrate_disable() and migrate_enable(), and, with
CONFIG_PREEMPT_RCU, to __rcu_read_lock() and __rcu_read_unlock().

Many of the helpers they call are plain inline functions:

 - bpf_set_run_ctx(), bpf_reset_run_ctx(),
   bpf_prog_get_recursion_context() and
   bpf_prog_put_recursion_context();
 - __migrate_disable() and __migrate_enable();
 - the !CONFIG_PREEMPT_RCU __rcu_read_lock() and __rcu_read_unlock(),
   rcu_read_unlock() and rcu_read_unlock_migrate(), and the lockdep
   annotations rcu_lock_acquire(), rcu_try_lock_acquire() and
   rcu_lock_release();
 - rcu_read_lock_trace(), rcu_read_unlock_trace() and
   srcu_lock_release();
 - percpu_ref_get(), percpu_ref_put(), percpu_ref_get_many(),
   percpu_ref_put_many() and __ref_is_percpu();
 - local_inc() and local_add() on x86, called through u64_stats_inc()
   and u64_stats_add() from bpf_prog_inc_misses_counter() and
   __update_prog_stats().

An out-of-line copy of any of them is untraced only because inline
implies notrace. Make them __always_inline, which implies notrace. No
functional change.

Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: "H. Peter Anvin" <hpa@zytor.com>
Cc: x86@kernel.org
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Frederic Weisbecker <frederic@kernel.org>
Cc: rcu@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>
Cc: Dennis Zhou <dennis@kernel.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/x86/include/asm/local.h    |  4 ++--
 include/linux/bpf.h             |  8 ++++----
 include/linux/percpu-refcount.h | 12 ++++++------
 include/linux/rcupdate.h        | 14 +++++++-------
 include/linux/rcupdate_trace.h  |  4 ++--
 include/linux/sched.h           |  8 ++++----
 include/linux/srcu.h            |  2 +-
 7 files changed, 26 insertions(+), 26 deletions(-)

diff --git a/arch/x86/include/asm/local.h b/arch/x86/include/asm/local.h
index 68af7b74450a..9aa06aa2644d 100644
--- a/arch/x86/include/asm/local.h
+++ b/arch/x86/include/asm/local.h
@@ -16,7 +16,7 @@ typedef struct {
 #define local_read(l)	atomic_long_read(&(l)->a)
 #define local_set(l, i)	atomic_long_set(&(l)->a, (i))
 
-static inline void local_inc(local_t *l)
+static __always_inline void local_inc(local_t *l)
 {
 	asm volatile(_ASM_INC "%0"
 		     : "+m" (l->a.counter));
@@ -28,7 +28,7 @@ static inline void local_dec(local_t *l)
 		     : "+m" (l->a.counter));
 }
 
-static inline void local_add(long i, local_t *l)
+static __always_inline void local_add(long i, local_t *l)
 {
 	asm volatile(_ASM_ADD "%1,%0"
 		     : "+m" (l->a.counter)
diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index a6976776e90b..801a8102ab73 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -2330,7 +2330,7 @@ struct bpf_struct_ops_common_value {
 	enum bpf_struct_ops_state state;
 };
 
-static inline bool bpf_prog_get_recursion_context(struct bpf_prog *prog)
+static __always_inline bool bpf_prog_get_recursion_context(struct bpf_prog *prog)
 {
 #ifdef CONFIG_ARM64
 	u8 rctx = interrupt_context_level();
@@ -2350,7 +2350,7 @@ static inline bool bpf_prog_get_recursion_context(struct bpf_prog *prog)
 #endif
 }
 
-static inline void bpf_prog_put_recursion_context(struct bpf_prog *prog)
+static __always_inline void bpf_prog_put_recursion_context(struct bpf_prog *prog)
 {
 #ifdef CONFIG_ARM64
 	u8 rctx = interrupt_context_level();
@@ -2769,7 +2769,7 @@ struct bpf_tramp_run_ctx {
 	struct bpf_run_ctx *saved_run_ctx;
 };
 
-static inline struct bpf_run_ctx *bpf_set_run_ctx(struct bpf_run_ctx *new_ctx)
+static __always_inline struct bpf_run_ctx *bpf_set_run_ctx(struct bpf_run_ctx *new_ctx)
 {
 	struct bpf_run_ctx *old_ctx = NULL;
 
@@ -2780,7 +2780,7 @@ static inline struct bpf_run_ctx *bpf_set_run_ctx(struct bpf_run_ctx *new_ctx)
 	return old_ctx;
 }
 
-static inline void bpf_reset_run_ctx(struct bpf_run_ctx *old_ctx)
+static __always_inline void bpf_reset_run_ctx(struct bpf_run_ctx *old_ctx)
 {
 #ifdef CONFIG_BPF_SYSCALL
 	current->bpf_ctx = old_ctx;
diff --git a/include/linux/percpu-refcount.h b/include/linux/percpu-refcount.h
index 1e3212e2c827..4e981986e4a2 100644
--- a/include/linux/percpu-refcount.h
+++ b/include/linux/percpu-refcount.h
@@ -155,8 +155,8 @@ static inline void percpu_ref_kill(struct percpu_ref *ref)
  * because doing so forces the compiler to generate two conditional
  * branches as it can't assume that @ref->percpu_count is not NULL.
  */
-static inline bool __ref_is_percpu(struct percpu_ref *ref,
-					  unsigned long __percpu **percpu_countp)
+static __always_inline bool __ref_is_percpu(struct percpu_ref *ref,
+					    unsigned long __percpu **percpu_countp)
 {
 	unsigned long percpu_ptr;
 
@@ -195,7 +195,7 @@ static inline bool __ref_is_percpu(struct percpu_ref *ref,
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
-static inline void percpu_ref_get_many(struct percpu_ref *ref, unsigned long nr)
+static __always_inline void percpu_ref_get_many(struct percpu_ref *ref, unsigned long nr)
 {
 	unsigned long __percpu *percpu_count;
 
@@ -217,7 +217,7 @@ static inline void percpu_ref_get_many(struct percpu_ref *ref, unsigned long nr)
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
-static inline void percpu_ref_get(struct percpu_ref *ref)
+static __always_inline void percpu_ref_get(struct percpu_ref *ref)
 {
 	percpu_ref_get_many(ref, 1);
 }
@@ -324,7 +324,7 @@ static inline bool percpu_ref_tryget_live(struct percpu_ref *ref)
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
-static inline void percpu_ref_put_many(struct percpu_ref *ref, unsigned long nr)
+static __always_inline void percpu_ref_put_many(struct percpu_ref *ref, unsigned long nr)
 {
 	unsigned long __percpu *percpu_count;
 
@@ -347,7 +347,7 @@ static inline void percpu_ref_put_many(struct percpu_ref *ref, unsigned long nr)
  *
  * This function is safe to call as long as @ref is between init and exit.
  */
-static inline void percpu_ref_put(struct percpu_ref *ref)
+static __always_inline void percpu_ref_put(struct percpu_ref *ref)
 {
 	percpu_ref_put_many(ref, 1);
 }
diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
index 3f74ae6d6e1f..4174159b93cd 100644
--- a/include/linux/rcupdate.h
+++ b/include/linux/rcupdate.h
@@ -107,12 +107,12 @@ void __rcu_read_unlock(void);
 void rcu_read_unlock_strict(void);
 #endif
 
-static inline void __rcu_read_lock(void)
+static __always_inline void __rcu_read_lock(void)
 {
 	preempt_disable();
 }
 
-static inline void __rcu_read_unlock(void)
+static __always_inline void __rcu_read_unlock(void)
 {
 	if (IS_ENABLED(CONFIG_RCU_STRICT_GRACE_PERIOD))
 		rcu_read_unlock_strict();
@@ -304,17 +304,17 @@ extern struct lockdep_map rcu_callback_map;
 
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 
-static inline void rcu_lock_acquire(struct lockdep_map *map)
+static __always_inline void rcu_lock_acquire(struct lockdep_map *map)
 {
 	lock_acquire(map, 0, 0, 2, 0, NULL, _THIS_IP_);
 }
 
-static inline void rcu_try_lock_acquire(struct lockdep_map *map)
+static __always_inline void rcu_try_lock_acquire(struct lockdep_map *map)
 {
 	lock_acquire(map, 0, 1, 2, 0, NULL, _THIS_IP_);
 }
 
-static inline void rcu_lock_release(struct lockdep_map *map)
+static __always_inline void rcu_lock_release(struct lockdep_map *map)
 {
 	lock_release(map, _THIS_IP_);
 }
@@ -872,7 +872,7 @@ static __always_inline void rcu_read_lock(void)
  *
  * See rcu_read_lock() for more information.
  */
-static inline void rcu_read_unlock(void)
+static __always_inline void rcu_read_unlock(void)
 	__releases_shared(RCU)
 {
 	RCU_LOCKDEP_WARN(!rcu_is_watching(),
@@ -991,7 +991,7 @@ static __always_inline void rcu_read_lock_dont_migrate(void)
 	rcu_read_lock();
 }
 
-static inline void rcu_read_unlock_migrate(void)
+static __always_inline void rcu_read_unlock_migrate(void)
 	__releases_shared(RCU)
 {
 	rcu_read_unlock();
diff --git a/include/linux/rcupdate_trace.h b/include/linux/rcupdate_trace.h
index 273c59a03251..8b5d3713804e 100644
--- a/include/linux/rcupdate_trace.h
+++ b/include/linux/rcupdate_trace.h
@@ -93,7 +93,7 @@ static inline void rcu_read_unlock_tasks_trace(struct srcu_ctr __percpu *scp)
  *
  * For more details, please see the documentation for rcu_read_lock().
  */
-static inline void rcu_read_lock_trace(void)
+static __always_inline void rcu_read_lock_trace(void)
 {
 	int n;
 	struct task_struct *t = current;
@@ -120,7 +120,7 @@ static inline void rcu_read_lock_trace(void)
  *
  * For more details, please see the documentation for rcu_read_unlock().
  */
-static inline void rcu_read_unlock_trace(void)
+static __always_inline void rcu_read_unlock_trace(void)
 {
 	int n;
 	struct srcu_ctr __percpu *scp;
diff --git a/include/linux/sched.h b/include/linux/sched.h
index adde12445b41..9cadf58259cf 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2442,7 +2442,7 @@ DECLARE_PER_CPU_SHARED_ALIGNED(struct rq, runqueues);
 #endif
 #define this_rq_pinned() (*(unsigned int *)((void *)this_rq_raw() + RQ_nr_pinned))
 
-static inline void __migrate_enable(void)
+static __always_inline void __migrate_enable(void)
 {
 	struct task_struct *p = current;
 
@@ -2477,7 +2477,7 @@ static inline void __migrate_enable(void)
 	this_rq_pinned()--;
 }
 
-static inline void __migrate_disable(void)
+static __always_inline void __migrate_disable(void)
 {
 	struct task_struct *p = current;
 
@@ -2497,8 +2497,8 @@ static inline void __migrate_disable(void)
 	p->migration_disabled = 1;
 }
 #else /* !COMPILE_OFFSETS */
-static inline void __migrate_disable(void) { }
-static inline void __migrate_enable(void) { }
+static __always_inline void __migrate_disable(void) { }
+static __always_inline void __migrate_enable(void) { }
 #endif /* !COMPILE_OFFSETS */
 
 /*
diff --git a/include/linux/srcu.h b/include/linux/srcu.h
index 380b5964fcb4..a56fbe7bbcaf 100644
--- a/include/linux/srcu.h
+++ b/include/linux/srcu.h
@@ -250,7 +250,7 @@ static inline void srcu_lock_acquire(struct lockdep_map *map)
 }
 
 /* Annotates a srcu_read_lock() */
-static inline void srcu_lock_release(struct lockdep_map *map)
+static __always_inline void srcu_lock_release(struct lockdep_map *map)
 {
 	lock_map_release(map);
 }
-- 
2.53.1-Meta

