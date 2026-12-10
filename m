Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878299;
	b=w7i+4kPMj7aP9s3q1BCsngVrErsL6p84d33UekFMh2h4ugXYBQ6tyVk5rXfex1IXoN4k
	 Oap/IpXaw6oCIgju+48HfW/TdxWIorzVqWJPeq58oghnNoUF/UtZJjPjRjmMJ8Kmg9na3
	 dt3AHoyIlIRh+awWvaeUJFmZ8iiTPAJiuIzd90BO2/+EURfEu+Kn2l4AcHPSjGnqVvVBm
	 j4+idF336q/KT8JeL1ruVAvWQaXcdl0+6oKE8Z2bpSVWf7TUcEJwluckWoza0TfqL39P4
	 zFoVAfOGcFFePNWBnLw9Qn7QUG8QAd/5sJd9NinAFEs2883KE+mF6yJPwWRY4UNP+GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878299;
	h=DMARC-Filter:DKIM-Signature:Date:Mime-Version:X-Lms-Return-Path:To:
	 Subject:Content-Type:From:X-Mailer:X-Original-From:
	 Content-Transfer-Encoding:Cc:Message-Id;
	bh=6gK8NWNKV688RaKklDtvrvqo1roDuUQXZXM6o377hiY=;
	b=0uDfmHLUmmLn25gvU19fEFZ+IkjHNyNs3nu4bM9kbOBbFgxhOJUEzjMbWtRhUh44XTyc
	 JvmgBY4Si0/YUtlrdKHSujbqEee1vi63RtVXHYQGQSooVte87LPab42FcZYxWifcGIPTm
	 tSWH0Nd9tK0WsLZhUMAsnyBDfyD944ndcRmluwjGJBiC52Nm7IWHfhKV3LezVSb/6kDDi
	 D+dJOd3DttTRNBNd+/WkZivcarGuRYHDPpmTCF6meSAe05AAQXLTkRMzkULgOR8bJS/v6
	 eB4Xlcu262K8oWLv8QtHiu49ZXus5lh/xCmmWaQR54zxvJ+9ISMkr04EZiXxNQQcGKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TLG+M7Q6;
	arc=none smtp.remote-ip=209.127.231.113
Received: from va-2-113.ptr.blmpb.com (va-2-113.ptr.blmpb.com [209.127.231.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 453FA606A31D
	for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 04:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 453FA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=TLG+M7Q6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796878292; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=6gK8NWNKV688RaKklDtvrvqo1roDuUQXZXM6o377hiY=;
 b=TLG+M7Q6McAqjmuftOr++CJJoswiNU/iekhbyOLVm1dn7iJ34JGDDmnE86gNA/lu+0B2yg
 kGvLICgqzmsQpAlWCeTz58NvB89JRUeUtqzBG8hSr0UWRnU5kXfK8gORr8uLvboW+C2m4t
 VQJMsDJidVg4HIlqBVyiTecFhX+5FAEf9Pgty8rKA0lVw+n4pdIGGfIFokLMEzcpMH1DqQ
 220GO7qIGr15DC/pPyDswgs8j3rlPWCkWnq+5w6qrNZcna5cUEbmHyqkbowfBzEUFAnOiA
 elZGw99S+9QiCKG+5+tRX3a46bhn6DkuSLzFesBmvPrwEZ3JriySQhWV2ebvNw==
Date: Thu, 10 Dec 2026 12:51:03 +0800
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1a2fd2+9127a9+vger.kernel.org+zhaogongyi@bytedance.com>
To: "Josh Poimboeuf" <jpoimboe@kernel.org>, 
	"Peter Zijlstra" <peterz@infradead.org>
Subject: [PATCH v2] x86/unwind/orc: Avoid tracing the per-frame RCU read lock
Content-Type: text/plain; charset=UTF-8
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
Cc: "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, 
	"Borislav Petkov" <bp@alien8.de>, 
	"Dave Hansen" <dave.hansen@linux.intel.com>, <x86@kernel.org>, 
	"H. Peter Anvin" <hpa@zytor.com>, 
	"Paul E. McKenney" <paulmck@kernel.org>, 
	"Frederic Weisbecker" <frederic@kernel.org>, 
	"Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>, 
	"Joel Fernandes" <joelagnelf@nvidia.com>, 
	"Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>, 
	"Uladzislau Rezki" <urezki@gmail.com>, 
	"Steven Rostedt" <rostedt@goodmis.org>, 
	"Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, 
	"Lai Jiangshan" <jiangshanlai@gmail.com>, 
	"Zqiang" <qiang.zhang@linux.dev>, 
	"Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, 
	"Petr Pavlu" <petr.pavlu@suse.com>, <linux-kernel@vger.kernel.org>, 
	<rcu@vger.kernel.org>
Message-Id: <20261210045103.26247-1-zhaogongyi@bytedance.com>

ORC holds an RCU read lock while looking up and using a frame's unwind
data. With lockdep enabled, perf callchain sampling on the
lock:lock_acquire event can re-enter ORC in the same context. Perf's
recursion guard limits further sampling, but the first callchain can
already re-enter ORC.

In a lockdep-enabled QEMU run on 7.4-rc5, a backtrace taken by NMI during
an RCU stall showed two ORC walks on the stalled CPU's IRQ stack:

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

Use an rcu_notrace guard for the per-frame read-side section. It retains
RCU read-side protection, static lock annotations and rcu_is_watching()
checks while omitting rcu_lock_map bookkeeping and the associated lock
tracepoints. The module latch tree uses rcu_dereference_raw() and the BPF
fallback has its own lockdep-tracked RCU reader.

Fixes: 14daa3bca217 ("x86: Use RCU in all users of __module_address().")
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
Changes in v2
- Add an rcu_notrace guard in rcuupdate.h and use it from ORC, as Peter
  suggested. Retain the rcu_is_watching() checks and static annotations.

v1: https://lore.kernel.org/all/20261209145603.61178-1-zhaogongyi@bytedance.com/

Lockdep-enabled QEMU on the base below:
- Target RCU stalls: 11/50 baseline runs, 0/50 patched runs.
- For preemptirq:irq_disable samples attributed to irqentry_enter by
  caller_offs, short callchains (at most 5 entries) were 0/600, 0/620
  and 0/580 on the baseline, and 0/579, 0/603 and 0/627 with the patch.

 arch/x86/kernel/unwind_orc.c |  9 +++++++--
 include/linux/rcupdate.h     | 30 ++++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kernel/unwind_orc.c b/arch/x86/kernel/unwind_orc.c
index 6407bc9256bfb78448e1cfa3e9a1755168670e7c..641dc6e7b26ec6bccf6e1502afaf56b2b262e717 100644
--- a/arch/x86/kernel/unwind_orc.c
+++ b/arch/x86/kernel/unwind_orc.c
@@ -491,8 +491,13 @@ bool unwind_next_frame(struct unwind_state *state)
 	if (unwind_done(state))
 		return false;
 
-	/* Don't let modules unload while we're reading their ORC data. */
-	guard(rcu)();
+	/*
+	 * Don't let modules unload while we're reading their ORC data.
+	 * Skip this guard's lock:lock_acquire and lock:lock_release events.
+	 * Perf can re-enter the unwinder in the same context while collecting
+	 * a callchain for either event.
+	 */
+	guard(rcu_notrace)();
 
 	/* End-of-stack check for user tasks: */
 	if (state->regs && user_mode(state->regs))
diff --git a/include/linux/rcupdate.h b/include/linux/rcupdate.h
index 44c07a66edfff2817980f10a0f3864b57750ab7a..6dd1ebe0f30e832e1666ac83350dc5429bde264b 100644
--- a/include/linux/rcupdate.h
+++ b/include/linux/rcupdate.h
@@ -882,6 +882,34 @@ static inline void rcu_read_unlock(void)
 	__rcu_read_unlock();
 }
 
+/*
+ * These helpers provide the usual RCU read-side protection and retain
+ * the rcu_is_watching() diagnostics. They skip recording this read-side
+ * section in rcu_lock_map and omit the associated lock:lock_acquire
+ * and lock:lock_release events.
+ *
+ * Use only when neither the caller nor its callees need to observe
+ * this section via rcu_read_lock_held() or another check that relies
+ * on rcu_lock_map.
+ */
+static __always_inline void rcu_read_lock_notrace(void)
+	__acquires_shared(RCU)
+{
+	__rcu_read_lock();
+	__acquire_shared(RCU);
+	RCU_LOCKDEP_WARN(!rcu_is_watching(),
+			 "rcu_read_lock() used illegally while idle");
+}
+
+static inline void rcu_read_unlock_notrace(void)
+	__releases_shared(RCU)
+{
+	RCU_LOCKDEP_WARN(!rcu_is_watching(),
+			 "rcu_read_unlock() used illegally while idle");
+	__release_shared(RCU);
+	__rcu_read_unlock();
+}
+
 /**
  * rcu_read_lock_bh() - mark the beginning of an RCU-bh critical section
  *
@@ -1215,5 +1243,7 @@ extern int rcu_normal;
 
 DEFINE_LOCK_GUARD_0(rcu, rcu_read_lock(), rcu_read_unlock())
 DECLARE_LOCK_GUARD_0_ATTRS(rcu, __acquires_shared(RCU), __releases_shared(RCU))
+DEFINE_LOCK_GUARD_0(rcu_notrace, rcu_read_lock_notrace(), rcu_read_unlock_notrace())
+DECLARE_LOCK_GUARD_0_ATTRS(rcu_notrace, __acquires_shared(RCU), __releases_shared(RCU))
 
 #endif /* __LINUX_RCUPDATE_H */

base-commit: 41d1119e2f8577b4bd01d31321c6761af9140ce7
-- 
2.39.5 (Apple Git-154)
