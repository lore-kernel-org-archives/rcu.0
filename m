Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997426;
	b=Ru5LTSHZ0pTuGOhKUrqlhu5YUq2jxA9cHbvzXQGQs6hkg82PA7AghRa3UCqSQS+4cy/2
	 3h+UnL6bLOKgBqxyQHLb74Qev1Pn6UP24s/gz5cULH7SXUudXOU7W3UKIIBsqErndHJhM
	 m2ZChiyc1RMq9dxhVAtBP4chvZkKYoGIbLRj7EWf32q5O8LCKkwFzsLR8rJKD+2nroB57
	 na2FGRBdpY0x8IwdP7yc2kYS9DJZagvTEnJsNRZm/sUNLL3ci/EvUUbb+ve7Qf7/9Dg4/
	 ZrfTWqntudcmXMpanSWdnfyJcDlVC6HDz0IJEVcU/S6e9GRc634PdDvTGXKqm+OxCAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3BPObJYx0ikCeACjb1RvUJgay0AclVtYba16HS6KPIg=;
	b=cz0NXkkC52sJOxn/5uin0LDzp9Whq3zvJrTFHXKvIOMPg4QJO0IOMkn5jZOGjKN4trQW
	 7U2bGN9k+EW1QD2HyXXY4XXrVA9z1Rk4equWnzymtdhFZArNc+CoH53NE2KOZRK4pLxdc
	 T5gP+uau98LMy9tuim/kJG2/kmhyXa13rNixMLXD5cTeWkjmBvPFm0uGBRb5+NyCP2va8
	 5NMo+6GTM5C2gsdn2Ft63PyVKjacm0SpekvU0Lez7pJMwp6H/NFzysLTkMROUjbxVDGSu
	 GK2RL9ZHZ3IYyQvmq0MPzQvPVuJ0v3UqQqEneW7ASEnpjDqke4iqRpiM/FlHUGGxvxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ify7Swns;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A321E606A325
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:57:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A321E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ify7Swns
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3282db206d3so1848036eec.0
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997425; x=1797602225; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3BPObJYx0ikCeACjb1RvUJgay0AclVtYba16HS6KPIg=;
        b=Ify7Swnsyhs1n7dS5J0TxiLNQEPSiHZoOdn3ZEqqC62ZsJtWZJj+LHAqeP6WCfsnr+
         yb2IwDdkjAJ+AIelCePq6C5WjO7paqzCr6y2GF4/yWk81vIzwuyRsuj+hTkko7rM/2vg
         nlJVAmWiHoV+mJUJcjMlTEpUQpm1rxLscUZDn4XIkwnYn2OXxtaIBQwFGb0MuXDk2A9X
         hG32YIq/tKvCOpilvcTV0rBqwlXC/cUMKgriBNIe0/CQ2f9aS0AAxRZKtHqR30tv1F4D
         bgJwl7xoH47eGbRVWISq8XhQfCxZ23LScbhEtr39rnyYKEsxMnrddBfUtqyaKTkIDAbE
         P7eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997425; x=1797602225;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3BPObJYx0ikCeACjb1RvUJgay0AclVtYba16HS6KPIg=;
        b=P8iutUQdKYv+ltFKlg/XEXjTLN1Rcchdw7Y/hNblHX2T6do0p2hVHkBDEOTQIdUbTC
         Y4y7ROjXftzCnDvCAsAlrfV5zYhmk12kWRA/WUCnHTKR3DJdJ7SCwaCSH96TCvW+8Ug0
         xhC/p2AIZmA5DgxuHze4jdSvm9wA72WsIDkq/Iv+q6J0f2f5SeBG6Nbft6zQ5iKs+LCP
         9PCIQbPf5NWyQsejPpO5uwbbvPRtvgfdxZW56Rs33f1pv7mPM6AEmnuPpTpgPByYYClx
         rAHBRGqMrB7sHp16Pv7L3FgnqfubOSoLAd0aEfAYKode0nl4C9Pul2XGYsaNQJMAVQiH
         VkRw==
X-Forwarded-Encrypted: i=1; AL+hErFrbZH3/sYzNOFLNCcSu6GhrwZwhDiF8wZ03oY/E0idsxlFWeZHM70gzMcKOmZMQZNspOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8gRs6GFO1yfGHm6h5/mnKgmDzekmbjopPVrZTE38/QcKxgJdE
	aylhEOP53qA2gNB7CVkTG5hq3QP0fppHMCvOKuZzwVuqgClY5Iy8Mi8Z
X-Gm-Gg: AZFdTZfwXufBYT4br8u4Q+THTvHT/NJNY11VQvUZNjnFo/vfyjFd6HINyySl0b5PlsX
	NUQ6mrZDmgLxMPD8KwbHVVqfvovv1JBvqYqs5wBk7iL3PpPQxRChKuJ9b5XifA+wM0X629luuHQ
	Sld63tg9c+nnAchS3XtdyWAm8qR3vS/5krJJ+yGQy125Yo+16L6qiRYxmnu1BngV8LSlQZdfzDh
	ZnOKDL2uYCsyKXUbJGgXnficR2sLYoykFgDAPsJUB3K8sZDvEKPsiqlFE85i2RZ9noV0V1J+oC0
	6TUoEmXRrVmBJ59q9jCBF7TFyYIQ0kY8a3fJ1X+GCgZ9NLy7d0lJ28aER8GGJiKOM6N578SPSWF
	5czSb4+CN3yAz60TWXZdAQ4Xj9cTiI8sHDEFRRI6MAKvKPWtEmmT60G6G8xjnyy1wwZZHRgfhXY
	QUpv/SL0vX3cemqu+OPyFNT7SRZM/r/1Q3gwgI47aWXX3x4xQSLuX6zT2T6xt+NA05WZG0mvmuG
	qzqcQf3jHnKkJ0fROkZe82Qv2h8vPerI7LWXwqOIiPgSktpo2EPkrBMGfhR5Q3pCp1QLJRTy0cV
	D8eHA33UVslcJyIoYk4I/DnMOp9V4TR03brcx8kIdIX1Xd1yV33m++zvbjYuHZ3ZTjFg96RMfi3
	ZSMxPI5ARzfv0jV5LK5/xb8Lb2MfhHcH+gvksXEJzhUUK9ldV9yHWlVzkgQrrBr4R
X-Received: by 2002:a05:7300:72d1:b0:385:b8f4:756a with SMTP id 5a478bee46e88-389e35bbdaemr2690774eec.12.1796997424621;
        Fri, 11 Dec 2026 05:57:04 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:04 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: dave@stgolabs.net,
	paulmck@kernel.org,
	josh@joshtriplett.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org,
	urezki@gmail.com
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	dwmw2@infradead.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 03/17] srcu: Try idle expedited GPs in the caller
Date: Fri, 11 Dec 2026 21:56:16 +0800
Message-ID: <20261211135630.1294602-4-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211135630.1294602-1-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

Avoid the completion callback round trip for expedited GPs that can
finish in the caller. Disable preemption before trying either mutex.
If the cookie is already complete after taking the locks, return.
Otherwise start the GP, scan each retired rank once and use normal GP
completion. A cookie taken before synchronize_srcu_expedited() must
poll complete when the call returns.

If either scan misses, the caller has already started a GP. Register
the caller's completion under srcu_gp_mutex before handing that GP to
the worker. Drop the domain's raw spinlock before queueing the work,
while both mutexes still serialize the handoff. This avoids the
irq_work relay, which can wait for a tick on systems without a
self-IPI. The worker takes the completion under srcu_gp_mutex and
signals it after GP-end processing. The caller checks its original
cookie without queueing a callback that needs a later GP.

When the caller completes a SMALL GP, try to lock the boot CPU's
callback list. Skip queueing callback work only if the trylock
succeeds and the callback count is zero.

Suggested-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - On a scan miss, queue the GP worker directly and wait for the
    original GP.
  - After a caller-completed SMALL GP, skip callback work only if
    the caller gets the boot CPU's callback lock and finds the list empty

 include/linux/srcutree.h |   1 +
 kernel/rcu/srcutree.c    | 156 +++++++++++++++++++++++++++++++++++++--
 2 files changed, 151 insertions(+), 6 deletions(-)

diff --git a/include/linux/srcutree.h b/include/linux/srcutree.h
index 332d228da2700..cd2cdb79ffeee 100644
--- a/include/linux/srcutree.h
+++ b/include/linux/srcutree.h
@@ -81,6 +81,7 @@ struct srcu_usage {
 	struct mutex srcu_cb_mutex;		/* Serialize CB preparation. */
 	raw_spinlock_t __private lock;		/* Protect counters and size state. */
 	struct mutex srcu_gp_mutex;		/* Serialize GP work. */
+	struct completion *srcu_gp_waiter;	/* Handoff waiter, under GP mutex. */
 	atomic_t srcu_atomic_gp_flag;		/* Serialize atomic GP work. */
 	unsigned long srcu_gp_seq;		/* Grace-period seq #. */
 	unsigned long srcu_gp_seq_needed;	/* Latest gp_seq needed. */
diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 16b1a6b677e13..ba379545023df 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struct srcu_struct *ssp, int idx, u
 	return sum;
 }
 
+/*
+ * Check the inactive rank once under srcu_gp_mutex. Retirement limits
+ * late increments for the wrap bound in srcu_readers_active_idx_check().
+ * Reject SLOWGP even without PROVE_RCU.
+ */
+static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
+{
+	int idx = !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
+	unsigned long rdm;
+	unsigned long unlocks;
+
+	lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
+	unlocks = srcu_readers_unlock_idx(ssp, idx, &rdm);
+	if (rdm & SRCU_READ_FLAVOR_SLOWGP)
+		return false;
+	smp_mb(); /* A, pairs with the readers' B and C. */
+	return srcu_readers_lock_idx(ssp, idx, false, unlocks);
+}
+
 /*
  * Return true if the number of pre-existing readers is determined to
  * be zero.
@@ -992,6 +1011,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
+	bool caller_small = ss_state == SRCU_SIZE_SMALL;
 	bool cbs;
 	bool last_lvl;
 	int cpu;
@@ -1030,8 +1050,15 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 	if (ss_state < 0)
 		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
-		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
-					cbdelay);
+		sdp = per_cpu_ptr(ssp->sda, get_boot_cpu_id());
+		cbs = true;
+		/* Order the empty check after GP completion and against enqueue. */
+		if (caller_small && raw_spin_trylock_irqsave_rcu_node(sdp, flags)) {
+			cbs = rcu_segcblist_n_cbs(&sdp->srcu_cblist) != 0;
+			raw_spin_unlock_irqrestore_rcu_node(sdp, flags);
+		}
+		if (cbs)
+			srcu_schedule_cbs_sdp(sdp, cbdelay);
 	} else if (!is_atomic) {
 		idx = rcu_seq_ctr(gpseq) % ARRAY_SIZE(snp->srcu_have_cbs);
 		srcu_for_each_node_breadth_first(ssp, snp) {
@@ -1098,10 +1125,21 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 
 static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	struct completion *waiter = NULL;
+	struct srcu_usage *sup = ssp->srcu_sup;
+
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		/* Prevent more than one additional grace period. */
+		mutex_lock(&sup->srcu_cb_mutex);
+		/* Detach the waiter before dropping srcu_gp_mutex. */
+		waiter = sup->srcu_gp_waiter;
+		if (waiter)
+			sup->srcu_gp_waiter = NULL;
+	}
 	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
+	if (waiter)
+		complete(waiter);
 }
 
 /*
@@ -1693,8 +1731,110 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 EXPORT_SYMBOL_GPL(call_srcu);
 
 /*
- * Helper function for synchronize_srcu() and synchronize_srcu_expedited().
+ * Try to complete a reader-free GP in the caller. On a scan miss,
+ * hand the started GP to the worker and wait for its completion.
+ * Take both mutexes before GP start to exclude an older callback tail.
+ * Disable preemption across both mutexes to keep the GP moving.
  */
+static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *completion)
+{
+	unsigned long cookie, delay, flags;
+	int cpu;
+	int ss_state;
+	struct srcu_usage *sup = ssp->srcu_sup;
+
+	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
+	    (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
+		return false;
+
+	/* Pending callbacks are a hint to use the worker. */
+	for_each_possible_cpu(cpu)
+		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
+			return false;
+
+	/* Reader hint. Ordered scans follow GP start. */
+	if (srcu_readers_active(ssp))
+		return false;
+	cookie = get_state_synchronize_srcu(ssp);
+
+	preempt_disable();
+	if (!mutex_trylock(&sup->srcu_gp_mutex))
+		goto out_preempt;
+	if (!mutex_trylock(&sup->srcu_cb_mutex))
+		goto out_gp;
+	raw_spin_lock_irqsave_rcu_node(sup, flags);
+	if (poll_state_synchronize_srcu(ssp, cookie)) {
+		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+		mutex_unlock(&sup->srcu_cb_mutex);
+		mutex_unlock(&sup->srcu_gp_mutex);
+		preempt_enable();
+		return true;
+	}
+
+	ss_state = smp_load_acquire(&sup->srcu_size_state); /* See init_srcu_struct_nodes(). */
+	/* Keep per-CPU sequence maintenance in the normal driver. */
+	if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) != SRCU_STATE_IDLE ||
+	    ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
+	    !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
+	    (ss_state != SRCU_SIZE_SMALL && ss_state != SRCU_SIZE_BIG)) {
+		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+		goto out_cb;
+	}
+
+	smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_funnel_gp_start(). */
+	WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
+	srcu_gp_start(ssp);
+	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+
+	/* Match the scan and flip order in srcu_advance_state(). */
+	if (!srcu_readers_inactive_check(ssp))
+		goto out_reschedule;
+
+	srcu_flip(ssp);
+	raw_spin_lock_irqsave_rcu_node(sup, flags);
+	rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
+	sup->srcu_n_exp_nodelay = 0;
+	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+
+	if (!srcu_readers_inactive_check(ssp))
+		goto out_reschedule;
+
+	/*
+	 * Contention can set ALLOC during a SMALL GP. Both states queue
+	 * callbacks on the boot CPU. Leave allocation to the worker.
+	 */
+	__srcu_gp_end(ssp, false, ss_state);
+	preempt_enable();
+	return poll_state_synchronize_srcu(ssp, cookie);
+
+out_reschedule:
+	/* Only the caller that started this GP can register here. */
+	init_completion(completion);
+	sup->srcu_gp_waiter = completion;
+	/*
+	 * Queue the work after dropping the domain's raw spinlock. Both
+	 * mutexes still protect the handoff. This avoids the irq_work
+	 * relay, which can wait for a tick on systems without a self-IPI.
+	 */
+	raw_spin_lock_irqsave_rcu_node(sup, flags);
+	delay = srcu_get_delay(ssp);
+	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
+	queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
+	mutex_unlock(&sup->srcu_cb_mutex);
+	mutex_unlock(&sup->srcu_gp_mutex);
+	preempt_enable();
+	wait_for_completion(completion);
+	return poll_state_synchronize_srcu(ssp, cookie);
+
+out_cb:
+	mutex_unlock(&sup->srcu_cb_mutex);
+out_gp:
+	mutex_unlock(&sup->srcu_gp_mutex);
+out_preempt:
+	preempt_enable();
+	return false;
+}
+
 static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
 {
 	struct rcu_synchronize rcu;
@@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
 	}
 	might_sleep();
 	check_init_srcu_struct(ssp, false);
+
+	if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
+		return;
+
 	init_completion(&rcu.completion);
 	init_rcu_head_on_stack(&rcu.head);
 	__call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
-- 
2.43.0

