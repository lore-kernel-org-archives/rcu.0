Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141940;
	b=bWs5fSFd9PMnYh1Eb5rxi08mRwUZE7zBIm7ocNghjEEzy36bRkPk4f2Cj87Wru7M24RU
	 82EFb/13TDTrCXinfTd2NQOQsBbtLpUaFVGjidsBW2WOLijLps39oSiagcHWaq1uR+HF/
	 TR+UUkl2ymPvMOf058YQCC0qK/JUczvVS7aUX6vfm9KzHDYnalMazestS3avamRreMLKc
	 SYDI7/E6+aMhkERAG/CU28VORo+ugfwCCEDHitqRCe2UW+p1pHXYBkhOeeKoZBHtnE29p
	 lwSVtqsCYRabSRYuLAwICJTMmviYNznXcmGK4aLli6CGsJZIrXImD+wyk3RnVxMx/Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xs8Odd2GWQhG+/05n4YETK3tNWFA1frootXN97emIbE=;
	b=faizTHIPdTq1RqyRYM6BDu2RIi5U+zacnETiYOhlP9ZfE/eo3MGlAximzsXvNQuEsa71
	 mLc5dgw5Oma31UX6gVJDaWxXsgHv19KQ1hK5nr8cK5NYfGU/N3dsSWEPtMwWl0wKbiqyc
	 4bzb7xuLX6s16n6xMO2o/BzihD0SCVfIB0FPqo3Q50j8tdyEV+1SDxkUZ/gVRZvJ3YZHi
	 DGZgadt6ye72ZuNc64vctsM3LsVyUtqfYafWdBcd8aNmsk42roJM/UcDToRPlL69Mevq7
	 KjxbiUdWhAl+zoXgjzcvz2gwAszKIGBSb2iQwfj/mLSj1kc344JA+1dZVPQT40B7mjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0A26Rs;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEA6606A322
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FEA6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI0A26Rs
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38692f62b22so780961eec.0
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141939; x=1796746739; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xs8Odd2GWQhG+/05n4YETK3tNWFA1frootXN97emIbE=;
        b=vI0A26RsYiiC2W/OajrnXTA9WJZJzzjBGiiooVpahPe94ahOe15y2MM7vLXnx5BwwV
         pxFQMFCdJTj23tGXqbm6njWqT+zqsuEvntEfPIk+b+yick5a/J7tgi29RmdRP5qaVIGE
         TihUi+wYe0fojUx99eOsrUku65E7w95A7MBn82ppipAmHWf+F7H2oUjE5zw1/1ucTKk+
         LksSNq8YufPfOeMLk04hui3mphilBcSRC+KCsdelK0jKPBEmzSpZmHhhxxKltxpWoj0N
         su4UYBM4F5QU5e/l2XGKFicsPRCCOqOk93GHbTPw+9J2DL70Rnma8o1vP6Y84Nby6sjv
         QXgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141939; x=1796746739;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xs8Odd2GWQhG+/05n4YETK3tNWFA1frootXN97emIbE=;
        b=fy8PSyjrFot72btZg25M591MuVN9T7mnQqMXiemC2XsGkaD0BOFUa0iCMZpDkYzS6V
         xZvJ/5ZJVQ6nB509M1OZ1PdMo2R39qiU/UGUMqAHFumOJLlWaChs/gkQtDcoC+rRg544
         F2BFwgLl8+HBsweEP2ZcoBCKPP6WEh9Sd4aN2qOeyv8qzP+ck8DBYz2j5GWL7J+wsNiZ
         +3tzcEXwPHIfczFw8DKo5k+Z6vhq0+zMy69kiIO3XBhPXUAH5HReCSrgozZ0b8wF4tpl
         Ug9B+Z//KY2X6Hnj3M6o2DQBlVX8F2wHbs+j/tEdjZjEDi41y9zViYdr+VzZ1Gsuxhcc
         p0kA==
X-Forwarded-Encrypted: i=1; AL+hErHmzJEKi5U/B1UwTh722ZQgUdp7+a+UqvK0jjKIm7HWbowlo6cWSjaXSrb0VHqdJmHDMeg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+fPNVRpPvmJ0ZMBDU5xDmAIcpCt7bwQzBL7+10SunMFfYbRpB
	MUeViw2vMVFME/vEMfehJzPnV1mMxM/vWgxYQaiPSUrkw3XOs4ryX1cW
X-Gm-Gg: AZFdTZeb+mF+bQBPwnpyhVEi2UVePuAFJ/xXfVTW4+73hOAcfVUqlC+h2G/MO2sbNNX
	LOm7Ziq8MP55BkSlG/9gTFsKwzKpMYwNwHmcYdlnQthbgdAZACH2ZD0CUDfh3KjCV9kMGBRlnP1
	r1tY7eddLrsOR8gUp/6yQHvweEqY9tsSNm7pQwhxo4Lm9poN0fd3+91NHXLpWZCHBiAe4x3qbDv
	AvGKylqHlEUMI5Qne2iIi/Wi/eBVAw2Z8NGElpstiyugnznIQ/+SZpQBD+FBvCeXg6/4k6TXvPH
	FycRwvVRiLossk5aNdnswqXe4q1+q0orZ2TEtk7gdBK9RtmKrdrMOH51bo9pkbb7fbgAcsBXPXS
	DyvINwVMpMr0zQruvBH4MDITRHHXCv4N+Ipw0tFUVqbziNG7rRWJ+tl/C6CidGfgpmVpSMI9DUI
	zSpSNxlcPwdK5pz5/EKVx68yyxSpzFgIMzpZJmLaDTdjFuYgDtaQu53l5MJm669hMZcJV0ahJX8
	KmVWqBJMZynEM4BjaqTc6gCQM25ZiACsP0C6ZsbxVLre2tL0ku7mtyWcLwUPm0JCMZabJsrKFye
	b0rcTVpOBQWcaNDa1eRwLiAxJ4IfMRjL99Cuvzb6q1R6fhprB8z43ZQN9nX5EQ+9cUct7s93nnr
	91QP3GWo=
X-Received: by 2002:a05:693c:805a:b0:376:a6d7:8f51 with SMTP id 5a478bee46e88-3856e63bbe9mr40641166eec.12.1796141938745;
        Tue, 01 Dec 2026 08:18:58 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:18:57 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
Date: Wed,  2 Dec 2026 00:18:01 +0800
Message-ID: <20261201161815.1637481-4-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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
finish in the caller. If the cookie is already complete after taking
the locks, return. When starting a GP, scan each retired rank once
and use normal GP completion. The fastpath preserves the guarantee
that a cookie obtained before synchronize_srcu_expedited() polls
complete after it returns.

Disable preemption before taking either mutex. On a scan miss, queue
irq_work before unlocking because the fallback callback may need a
later GP.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 113 +++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 112 insertions(+), 1 deletion(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 16b1a6b677e1..d7773825e814 100644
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
@@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
 EXPORT_SYMBOL_GPL(call_srcu);
 
 /*
- * Helper function for synchronize_srcu() and synchronize_srcu_expedited().
+ * Try one reader-free GP without waiting for mutexes or readers.
+ * Take both mutexes before GP start to exclude an older callback tail.
+ * Disable preemption across both mutexes to keep the GP moving.
  */
+static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
+{
+	unsigned long cookie, flags;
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
+	/*
+	 * Hand off this GP before unlocking. The caller's callback
+	 * may need another GP.
+	 */
+	irq_work_queue(&sup->irq_work);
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
@@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
 	}
 	might_sleep();
 	check_init_srcu_struct(ssp, false);
+
+	if (!do_norm && srcu_expedited_fastpath(ssp))
+		return;
+
 	init_completion(&rcu.completion);
 	init_rcu_head_on_stack(&rcu.head);
 	__call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
-- 
2.43.0

