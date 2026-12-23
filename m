Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994811;
	b=QOLlrdZ7JEruhfiQXCWTdGe12tQ8YYKI1dIaDbOeq4xAtMzhfLQUOMrX+2JNlbU8yMPy
	 XD54TZmV9RQzvfthFu2Msl1ZgG9sE8486JNWLUTCN7KP3/OxQUmUN/PaP2ncjs7O9Ywvb
	 ajHVhXQQISzeXJeMfUN6sCTGgxpKdC5qo65SGrUm2S9+vBBEpTRiw43HRBz/TPbtmu8Mz
	 EmGj2Wgf6m4k5I6LI2PLEyMB+/mC0dZTD4qW2me+dB5I+hoxKc1APj9vBYk+JS+rDdHXF
	 iwOqfK/+W6jpb8PaAdaGSr1dDaBBtLcYukWT0W62UNJeiE1PVYFhmUWv5pymdvKws2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HyQz1VEpTgSa361+PkGvxFc6RDQXo7UsnUiqurcr5Wk=;
	b=fi+YxSfvnvS7vwR9dxyYU66IWoT3wr0FrcXGNt7xwRwrYAALXmPCYffUbWpqk2lHFFA7
	 fmFHmtYEG6IXQMRMpIs4E03r1oZtZsAGDtcJVkVXqulQXs71tsIyFj5+XnOkLPMA8bekb
	 1kaGC4VnSXq5c/2JtPgIGwhSH67tUqmASjpsSHKd5VBCxA3OPIwPKWaK9Yh5lCCHyuFo5
	 U483ZqxZk8I8bylDRV69gkqo86QFsTZqwU6eZ/+4T0KclGgs+vSsHMLE1XeXAVTfXHBui
	 xS6a+GexkV+ZyBvZCqCDzF54QwXHAxp5MpNMFDineqECmor+sW0W92Ew0rbgEyClpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZZDzqli;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E6B606A333
	for <rcu@vger.kernel.org>; Wed, 23 Dec 2026 03:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E6B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZZDzqli
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8f242854902so992949b3a.1
        for <rcu@vger.kernel.org>; Tue, 22 Dec 2026 19:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994810; x=1798599610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HyQz1VEpTgSa361+PkGvxFc6RDQXo7UsnUiqurcr5Wk=;
        b=cZZDzqliuIATACAWfm7hokxNZ0HhsPAZPa4seZaxHtzjlGsSBVMvNB/xrynfCU/TB8
         ruRPsQCs+H0ijABrqFHeFko+mIiUomzVPo8ao+ANsx3LGKUvSM9uvUgQ2qpTYyLodOiB
         RRATAqHUcoNFhh4XeIXD5x68kit/RRpg4hpR3jgwFmJjKQgSQ41qhdH4IKoxDUQpMN3L
         IjYh7DQIBKMB4WqxcJHjLddKZ7DesW5cUpxTwUEc5gCJlzrVfeyP+hg3+w15hfzKBNkX
         VzU31mQjCA/OfWfwheIrqn4OJfzm9WRLDDKp/vAN3bmKuUvNCwQ2wgxQmKNaj3WjGW33
         kBEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994810; x=1798599610;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyQz1VEpTgSa361+PkGvxFc6RDQXo7UsnUiqurcr5Wk=;
        b=DdMlmaXagnhAwSN0oV2YSBAvJAEzpSElcjxp9SEFCvJCKomCXsIfWhwj8vhrrwEtDz
         QflhOaUsYvTWhx3cdKg0T5ch1nomedpypFznu7DDTCY24h6+J3KvCsD7fyPNJjJa3Fjr
         /bTPhkpyQK/6mHu6aiHQ/UjuLHSeQXfEdm8Z38FxHXbNjNtInlIGBkECVitzI0OR2wzl
         I3GkJwbk6GupNVe1iLk1ArMQTmisbMwna342/MxbgBHQtxVlgtm6C3O0DF+ZDLBTFPnc
         73KAyyNZkc0oZ5d7T/bcCwn+tQmEdcoft2tyUC01Kh48saP9G/8xm3JwgN9f3ZMQXRUm
         seRg==
X-Gm-Message-State: AB4q+uE/Xasn9CN8ZVb5HJu98fUElA+n9CqWWBuzuOl1q01axBjBlRCM
	G4IKXGxJljo/bbgDEtiQkaPPjzF7lRqu3G7DPJyNwazjbEHF05D5GcMHeOdf7g==
X-Gm-Gg: AZFdTZfTXm03kL+0KdmVL6rI9qQkMwtq7QGNHBIFqmp49UrEUNxRv/FP0ZbjX0HOfqZ
	j7QSfrbm8Ats3l7r3SdozH8iER7z1ZQvN6Y91Kx7EX7s6i0bqhAFNRt/TzlDyqJXUhjkop+ep7n
	gTgCMNihYml2NaofBVd3/KQYKvffU5gGKx6h2jR/nI9OxRYbkdOP+vuei4jrFsph4oAKIAIjs97
	yl8Mh8BSUabQ8W0Ce4aiMRM9pUko7o2PFOAjwnoG9aF9ESbcNalk8XeQtj1vQHK8XfcPfuELoOR
	OQ2PNGQQZMeReEshycRm5DUl3JeIExp2+fCjFYIypAV8GHziBSH1+/kH61RHXxSSxuljpoj4MLM
	DwRMLU1ICIj+nIOs+qOCqELpt2QW35+RznOFD4mmM6FZxx24qTwQAMqmWnxO9iNLz2y2DgYIrS6
	eh+VKa75HB1k8HSdoLrA4AJwOp0BsNIV4m/TiAe1Tl5vzjcvt7ikofjHrViikom84DMPERxF3zl
	RUhLGlTdhN60J0qzg3PsdalbmdlI4HqMx0MU/piYAsxOO9KBu4N8TS5cL3NuQ0FqG67vrfGonap
	dUE+rmkz0axYCY1douWMAPGM/ZxwjIJ47Uy8FC6Te6VGFP6e34CPtRhzuEBVnZS6sM11sbYYHV+
	oR5hZ11plhc4VgpmUMZUHToFu7GZXsmSGWvDu+9ZAorb1JGL0nPCmF+k4vC5d9aWiIoz4vaiXj+
	1RONAoqtf4RjXWOZ+GaYekQrAMFIg0ldfkAWMyN2iX
X-Received: by 2002:a05:6a00:1414:b0:8e2:b392:2e30 with SMTP id d2e1a72fcca58-8f274c6b27amr3419346b3a.16.1797994809713;
        Tue, 22 Dec 2026 19:00:09 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.251])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098690sm9589419b3a.2.2026.12.22.19.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:09 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: rcu@vger.kernel.org,
	paulmck@kernel.org,
	jfern@kernel.org
Cc: bpf@vger.kernel.org,
	puranjay@kernel.org
Subject: [PATCH rcu] srcu: Don't take debugobjects locks before call_srcu() defers
Date: Wed, 23 Dec 2026 03:00:07 +0000
Message-ID: <20261223030007.4162006-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.1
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

From: Alexei Starovoitov <ast@kernel.org>

call_srcu() can be called from any context. BPF relies on that when it
calls call_rcu_tasks_trace() from NMI and from tracing progs. When irqs
are disabled call_srcu() adds the callback to an llist and leaves all
locking to irq_work.

The check for a duplicate callback runs before that deferral. With
CONFIG_DEBUG_OBJECTS_RCU_HEAD=y it takes the debugobjects bucket lock and
deadlocks when the interrupted code holds the same lock:

  inconsistent {INITIAL USE} -> {IN-NMI} usage.
  (&obj_hash[i].lock){-.-.}-{2:2}, at: debug_object_activate+0xd1/0x210
   <NMI>
   _raw_spin_lock_irqsave
   debug_object_activate
   __call_srcu
   bpf_call_rcu_tasks_trace

Move the check to srcu_do_enqueue() in Tree and Tiny SRCU, the way
call_rcu() does it. Checking in_nmi() is not enough, since a prog attached
to _raw_spin_unlock_irqrestore() also runs with the bucket lock held.

When neither call is deferred a duplicate is still rejected right away,
with the stack of the caller. Otherwise it may be reported only from
irq_work, after ->next was overwritten, so it can corrupt the callback
list. Freeing an rcu_head that still waits for irq_work is no longer
reported. call_rcu() has the same limitations.

Fixes: 7f7a6706353d ("srcu: Detect duplicate callback enqueue at registration")
Fixes: ea59d1c82228 ("srcutiny: Detect duplicate callback enqueue")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 kernel/rcu/srcutiny.c | 31 +++++++++++++++----------------
 kernel/rcu/srcutree.c | 32 ++++++++++++++++----------------
 2 files changed, 31 insertions(+), 32 deletions(-)

diff --git a/kernel/rcu/srcutiny.c b/kernel/rcu/srcutiny.c
index 4c1e8d8595b3..3ae2b6b51620 100644
--- a/kernel/rcu/srcutiny.c
+++ b/kernel/rcu/srcutiny.c
@@ -243,8 +243,23 @@ static void srcu_leak_callback(struct rcu_head *rhp) { }
 static void srcu_do_enqueue(struct srcu_struct *ssp, struct rcu_head *rhp,
 			    rcu_callback_t func)
 {
+	static DEFINE_RATELIMIT_STATE(rcu_srcutiny_dup_rs,
+				      DEFAULT_RATELIMIT_INTERVAL,
+				      DEFAULT_RATELIMIT_BURST);
 	unsigned long flags;
 
+	/* Takes debugobjects locks, so must come after the deferral. */
+	if (debug_rcu_head_queue(rhp)) {
+		if (__ratelimit(&rcu_srcutiny_dup_rs)) {
+			pr_err("%s(): Duplicate call_srcu() CB %p->%pS()\n",
+			       __func__, rhp, rhp->func);
+			mem_dump_obj(rhp);
+			dump_stack();
+		}
+		WRITE_ONCE(rhp->func, srcu_leak_callback);
+		return;
+	}
+
 	rhp->func = func;
 	rhp->next = NULL;
 	preempt_disable();  // Needed for PREEMPT_LAZY
@@ -295,10 +310,6 @@ void srcu_defer_drain(struct irq_work *iw)
 }
 EXPORT_SYMBOL_GPL(srcu_defer_drain);
 
-static DEFINE_RATELIMIT_STATE(rcu_srcutiny_dup_rs,
-			      DEFAULT_RATELIMIT_INTERVAL,
-			      DEFAULT_RATELIMIT_BURST);
-
 void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 	       rcu_callback_t func)
 {
@@ -309,17 +320,6 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 	if (WARN_ON_ONCE(!func))
 		return;
 
-	if (debug_rcu_head_queue(rhp)) {
-		if (__ratelimit(&rcu_srcutiny_dup_rs)) {
-			pr_err("%s(): Duplicate call_srcu() CB %p->%pS()\n",
-			       __func__, rhp, rhp->func);
-			mem_dump_obj(rhp);
-			dump_stack();
-		}
-		WRITE_ONCE(rhp->func, srcu_leak_callback);
-		return;
-	}
-
 	/* Record the caller: the irq_work's stack says nothing about it. */
 	kasan_record_aux_stack(rhp);
 
@@ -328,7 +328,6 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 		if (READ_ONCE(srcu_defer_draining) && !in_nmi()) {
 			WARN_ONCE(IS_ENABLED(CONFIG_PROVE_RCU),
 				  "call_srcu() re-entered during callback drain; leaking callback\n");
-			debug_rcu_head_unqueue(rhp);
 			return;
 		}
 		rhp->func = func;
diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 778d8507dc80..9b5fe5d34409 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -1513,6 +1513,22 @@ static unsigned long srcu_gp_start_if_needed(struct srcu_struct *ssp,
 static void srcu_do_enqueue(struct srcu_struct *ssp, struct rcu_head *rhp,
 			    rcu_callback_t func, bool do_norm)
 {
+	static DEFINE_RATELIMIT_STATE(rcu_srcu_dup_rs,
+				      DEFAULT_RATELIMIT_INTERVAL,
+				      DEFAULT_RATELIMIT_BURST);
+
+	/* Takes debugobjects locks, so must come after the deferral. */
+	if (debug_rcu_head_queue(rhp)) {
+		if (__ratelimit(&rcu_srcu_dup_rs)) {
+			pr_err("%s(): Duplicate call_srcu() CB %p->%pS()\n",
+			       __func__, rhp, rhp->func);
+			mem_dump_obj(rhp);
+			dump_stack();
+		}
+		WRITE_ONCE(rhp->func, srcu_leak_callback);
+		return;
+	}
+
 	rhp->func = func;
 	(void)srcu_gp_start_if_needed(ssp, rhp, do_norm);
 }
@@ -1522,10 +1538,6 @@ static void srcu_do_enqueue(struct srcu_struct *ssp, struct rcu_head *rhp,
  * disabled, so defer when interrupts are already off rather than enqueue into
  * an operation that may be in flight on this CPU.
  */
-static DEFINE_RATELIMIT_STATE(rcu_srcu_dup_rs,
-			      DEFAULT_RATELIMIT_INTERVAL,
-			      DEFAULT_RATELIMIT_BURST);
-
 static void __call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 			rcu_callback_t func, bool do_norm)
 {
@@ -1539,17 +1551,6 @@ static void __call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 	if (WARN_ON_ONCE(!func))
 		return;
 
-	if (debug_rcu_head_queue(rhp)) {
-		if (__ratelimit(&rcu_srcu_dup_rs)) {
-			pr_err("%s(): Duplicate call_srcu() CB %p->%pS()\n",
-			       __func__, rhp, rhp->func);
-			mem_dump_obj(rhp);
-			dump_stack();
-		}
-		WRITE_ONCE(rhp->func, srcu_leak_callback);
-		return;
-	}
-
 	/* Record the caller: the irq_work's stack says nothing about it. */
 	kasan_record_aux_stack(rhp);
 
@@ -1565,7 +1566,6 @@ static void __call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 		if (READ_ONCE(sndp->draining) && !in_nmi()) {
 			WARN_ONCE(IS_ENABLED(CONFIG_PROVE_RCU),
 				  "call_srcu() re-entered during callback drain; leaking callback\n");
-			debug_rcu_head_unqueue(rhp);
 			return;
 		}
 		sdp = this_cpu_ptr(ssp->sda);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
