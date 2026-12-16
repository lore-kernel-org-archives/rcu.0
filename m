Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413977;
	b=4JMncRAX0SrKfZEPSlUTx1sBTHH4YBlsuihG8cA7qflyoFaoY2pxCMdhl4uU8enNJ3Lj
	 Dk1lph5HjzjfRqG1srL4MyzaDQLKajlOe9F5SvDBpMiEHxjXph22YSgwb7JVRq2Aq1x/t
	 fzL+FgMW9VGMOsKyTf+GpN+ZF9OWiLi7uG3CrQg8BcRFwn1O3M7PvazFgossRu0sPyiSV
	 tc6l9KaOgUB76vNIPG0BAIZ6j/K2YXveQ1IuZrVIO12cvQaTrT8iTrQUt8jGiW3H9dCZ4
	 VOlZ9p9XJLLrpQbvQDNUTMjh1W4KqF9auZvn8E9vKOto1NUPH3FmOVCr50MWP0FAIjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413977;
	h=DMARC-Filter:DKIM-Signature:Message-Id:From:X-Mailer:Cc:Subject:
	 X-Original-From:X-Lms-Return-Path:To:Date:Mime-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=kz2Li+na+zLoXRw8mo5jKO8WkY7jH8C6aqRHgbQJUQ8=;
	b=v1/LZA/YVf4xBndltdvfvY2sRGz5i5Pnsh1PI71Gva4xu/xaql9ZXdNArf9dSM95BIXf
	 7AhUykYUoW/bgtcTb9Ki7PuKIS5C7K2HBtxK/hmOR9uuvzvTaGjOxK6y3WU2DjOxjdLTD
	 citvbWW9/oYf3NEkGYXrZuKxm/xZrzARFTKX+uwR44nveNAOvHzkDY7rcq3mt+mZ+1ua5
	 T8++qTfZ2vfUPUFGhSUop/p8cgj3MnaKv5mhWM4XOJQJlj/kbhVC3hANjlvixQA36gb+3
	 akR3OaQhJQFJGXpq1QDQNU0LNjXVWHU3LmkfEiaEY1IdmjmHHHoCntK2X6SbnFgxUZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=k6IY1dQz;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A33606A321
	for <rcu@vger.kernel.org>; Wed, 16 Dec 2026 09:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A33606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=k6IY1dQz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797413972; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=kz2Li+na+zLoXRw8mo5jKO8WkY7jH8C6aqRHgbQJUQ8=;
 b=k6IY1dQzlQpEd+IkuoaMapvVnRpNpu/KCr/uwnhqsXqWHFt0yism33xvngMdBJgbxoXPdk
 GmgtLdgngp7vDWH7jIFAOJUgD5cq8WgNyv8O+ucI6hP2oghcgo8NRBiAqIy1QepLii+2q+
 7TWAhNPsM3Z7ayOGuBy+wTKziJNe/RmzMR3UhtkgrAal+sy9gA9MUmMZrDnk/iVFy0vTyA
 u52WJk8uG2/Q8syKhCJ3qsCuNrtcaoEDdGOCLzf9F4CB4JbnVNsWKhk3xIgM86+V4kbSs3
 ureIVRi5tFdX4V+RIyDV/tBxKYjBaETGD9dMAVjJniXQ8Z1djeTR+nI/IApUjA==
Message-Id: <20261216093859.32581-1-zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Cc: "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	"H. Peter Anvin" <hpa@zytor.com>, 
	"Frederic Weisbecker" <frederic@kernel.org>, 
	"Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>, 
	"Joel Fernandes" <joelagnelf@nvidia.com>, 
	"Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>, 
	"Uladzislau Rezki" <urezki@gmail.com>, 
	"Steven Rostedt" <rostedt@goodmis.org>, 
	"Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, 
	"Lai Jiangshan" <jiangshanlai@gmail.com>, 
	"Zqiang" <qiang.zhang@linux.dev>, "Petr Pavlu" <petr.pavlu@suse.com>, 
	"Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, 
	<linux-kernel@vger.kernel.org>, <rcu@vger.kernel.org>
Subject: [PATCH v4] x86/unwind/orc: Avoid tracing the per-frame RCU read lock
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b225c52+778a1f+vger.kernel.org+zhaogongyi@bytedance.com>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, 
	"Peter Zijlstra" <peterz@infradead.org>, 
	"Paul E . McKenney" <paulmck@kernel.org>
Date: Wed, 16 Dec 2026 17:38:59 +0800
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8

ORC holds an RCU read lock while looking up and using a frame's unwind
data. With lockdep enabled, taking this lock emits a lock:lock_acquire
event for each frame of an ORC walk.

When perf collects callchains for that event, it re-enters the unwinder.
Perf's recursion guard limits the nesting depth, but once the inner walk
completes, the next frame of the outer walk can trigger another walk.
The repeated stack walks can delay RCU progress and cause RCU stalls.

In a lockdep-enabled QEMU run, an NMI backtrace taken during an RCU
stall showed perf re-entering ORC while KASAN was saving a stack trace.
Both walks were on the stalled CPU's IRQ stack:

  <IRQ>
  perf_trace_lock_acquire
  lock_acquire
  unwind_next_frame
  perf_callchain_kernel
  ...
  perf_trace_lock_acquire
  lock_acquire
  unwind_next_frame
  arch_stack_walk
  stack_trace_save
  kasan_save_stack

With the same workload in lockdep-enabled QEMU, RCU stalls were observed
in 22 of 50 baseline runs and none of 50 runs with the notrace guard.

Use an rcu_notrace guard for the per-frame read-side section to avoid
triggering these callchain walks while retaining RCU protection and
static lock annotations. Check rcu_is_watching() at the ORC call site.
The module latch tree uses rcu_dereference_raw() and the BPF fallback
has its own lockdep-tracked RCU reader.

Fixes: 14daa3bca217 ("x86: Use RCU in all users of __module_address().")
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
---
Changes in v4
- Explain how repeated perf callchain walks can delay RCU progress and
  include the observed stall results in the commit message.
- Restore the original module-unload comment in unwind_next_frame().
- Describe the notrace helpers' usage constraints without referring to
  RCU internals or specific tracepoints, as Steven suggested.
- Carry Paul's Reviewed-by from v3. No executable code changes from v3.

Changes in v3
- Move the rcu_is_watching() diagnostic to unwind_next_frame() and keep
  only the entry check, as Paul suggested.
- Use inline notrace for both RCU helpers, following the sched-notrace
  helpers.

v3: https://lore.kernel.org/all/20261211061622.4912-1-zhaogongyi@bytedance.com/
v2: https://lore.kernel.org/all/20261210045103.26247-1-zhaogongyi@bytedance.com/
v1: https://lore.kernel.org/all/20261209145603.61178-1-zhaogongyi@bytedance.com/
Review: https://lore.kernel.org/all/20261214094345.3cbc2a52@gandalf.local.home/

The following results are from the v3 QEMU tests on this base; v4 changes
only comments and the commit message. No new runtime tests were run.
- Target RCU stalls: 22/50 baseline runs, 0/50 patched runs.
- IRQ entry callchains of at most five entries: 0/1800 baseline samples
  from earlier runs, 0/1802 patched samples across three runs.

 arch/x86/kernel/unwind_orc.c |  4 +++-
 include/linux/rcupdate.h     | 22 ++++++++++++++++++++++
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kernel/unwind_orc.c b/arch/x86/kernel/unwind_orc.c
index 6407bc9256bfb78448e1cfa3e9a1755168670e7c..dfe729e52874ac1f8f5880e460e69238e1be1eaa 100644
--- a/arch/x86/kernel/unwind_orc.c
+++ b/arch/x86/kernel/unwind_orc.c
@@ -492,7 +492,9 @@ bool unwind_next_frame(struct unwind_state *state)
 		return false;
 
 	/* Don't let modules unload while we're reading their ORC data. */
-	guard(rcu)();
+	guard(rcu_notrace)();
+	RCU_LOCKDEP_WARN(!rcu_is_watching(),
+			 "rcu_read_lock() used illegally while idle");
 
 	/* End-of-stack check for user tasks: */
 	if (state->regs && user_mode(state->regs))
diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
index 44c07a66edfff2817980f10a0f3864b57750ab7a..57c582c07037c23b76994c61b09e71e95f107992 100644
--- a/include/linux/rcupdate.h
+++ b/include/linux/rcupdate.h
@@ -882,6 +882,26 @@ static inline void rcu_read_unlock(void)
 	__rcu_read_unlock();
 }
 
+/*
+ * These helpers provide RCU read-side protection without lockdep tracking.
+ * Callers must ensure that RCU is watching. Neither callers nor their callees
+ * may rely on lockdep recognizing this critical section, for example through
+ * rcu_read_lock_held() or rcu_dereference().
+ */
+static inline notrace void rcu_read_lock_notrace(void)
+	__acquires_shared(RCU)
+{
+	__rcu_read_lock();
+	__acquire_shared(RCU);
+}
+
+static inline notrace void rcu_read_unlock_notrace(void)
+	__releases_shared(RCU)
+{
+	__release_shared(RCU);
+	__rcu_read_unlock();
+}
+
 /**
  * rcu_read_lock_bh() - mark the beginning of an RCU-bh critical section
  *
@@ -1215,5 +1235,7 @@ extern int rcu_normal;
 
 DEFINE_LOCK_GUARD_0(rcu, rcu_read_lock(), rcu_read_unlock())
 DECLARE_LOCK_GUARD_0_ATTRS(rcu, __acquires_shared(RCU), __releases_shared(RCU))
+DEFINE_LOCK_GUARD_0(rcu_notrace, rcu_read_lock_notrace(), rcu_read_unlock_notrace())
+DECLARE_LOCK_GUARD_0_ATTRS(rcu_notrace, __acquires_shared(RCU), __releases_shared(RCU))
 
 #endif /* __LINUX_RCUPDATE_H */

base-commit: 41d1119e2f8577b4bd01d31321c6761af9140ce7
