Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278559;
	b=lOjhdjwSCUP8CUBRkf+87LpvJx1sqKvG08pK/Hz9AnCzMgUpPOcrPh9RYH/yfToD0xs+
	 2HmalpsihTIwAxQtqVlyS7o9IMQV3ZmAi8uLeWuOvhWVKeLd+U2l4zzHkFLupHPQ7IJKi
	 dNuAS+1YtHL1lNyivtT2gvxyCRgxPfyn4OQZuaSvRXWlD8ZxRwWJnHdHUpM95HaNVX86s
	 GX5m54O6j8zgfHPmc1U1x/cvW9Q9rw4eEZZDIZB7KgWQPRs3HNAINbJbDAoa/Nty6/6qR
	 L35hRGIct/fHk5ouJ9d3gck6mM5cBAyrIL3QP/YogXDw/oyz6R09WFBU2EpjOhzPrFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EE4goYo8WPpW4j+sBW77EjNdff1mglsTuvWO/g2HuQk=;
	b=U9zrR7QW5RDj38/6CpwVd5wVcQU4oVc9b0oRlDa+cAI52KcvaQVDiEVW1BQI8l0MRzGw
	 hMWxGrln8oZqZhUVOZcnCAwXA8yeIp3ifVoCNKT6qrEBWcfw1b1tMqDjxncdEvK/40uMR
	 //pW5bZ1SO6qpnLpQFIARsJiNoMJCyAa03ly4P9gKsnc6u4guaE4Fy1lPmLP6JUbvZcce
	 ZGkoPrMA8KT3lnDQCM2lMkT7t/ts+Y5khNynypHTz0Pit8bBesTeKfm5WFAFcvzzAsG80
	 X0nn87aS/uKZtkdoKXxDIkRKtfxC942b16sGTr/Dyp65P2sUZ2F3SZ3JA5nuftTmusw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUIvK4TK;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9C2606A321
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:49:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9C2606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUIvK4TK
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f723cd65f8so18156945ad.0
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:49:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278558; x=1798883358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EE4goYo8WPpW4j+sBW77EjNdff1mglsTuvWO/g2HuQk=;
        b=wUIvK4TKupYBZAPUbd3RvT1Q4X3D9Yr5s75idUEs2lt5zEBVntmGcxT3iukYsb/7+e
         RfBHKo0vXlVaOnmmja0UX2WQPt9BM74GyenQEaUtUWa1+d2I5roB7sVdkEFC58azmygq
         TrN0i7S5eiFxaFXLKMuU9BOoE+cTrUkBW4XOzYflHmDvWSytu687nf8C9eGOxI8Zq11U
         AdvvP/NRu2FNVahMmN5ejjtgUSFPIWHIFNtPhC9FD+RjinL36PpTLJgSfyegi1Gw1QBv
         cE6HL3oPF32+Lb+JUG7v8YC0egcpU+vQbcrSNrAj8A0lTpj9WL3+d7pNRGtW1IcR0JLi
         MGqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278558; x=1798883358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EE4goYo8WPpW4j+sBW77EjNdff1mglsTuvWO/g2HuQk=;
        b=cuxkPNLc784eZCqgNOGdyUEdlZqPn5KQ3R/DOmhBllifnwquYMqUwZgdbHlx86Ws2m
         DIfaA14jP80Zufl0dfhMolRuj8oYgzXqrTeyH7IYSTIKKoW6PVddBJr7isUepvuV/2nW
         iJxJhc3BPYUXrjqhhzmcf1HArpl4fJu115UBl6QE7puR3nPDiYMc817jLdmngzj7fiDT
         L2RTdtwOIckYxKeTb1zYFwnYkFu87Z0GqnMrXH8sDN5WRKK+i/SebNCAxILlf3uC0OkS
         mcdw9iDvkPudEjE/9IGSxUsWffOv2MSA7eylawXfasIEGsqnKt5+ssxgqZC80LioKRs7
         4RFQ==
X-Forwarded-Encrypted: i=1; AL+hErG1MpBediRU74mnKcnT5leUcUcZ6eV+NL4iyun3tWOGRFjWanzkoFwdAHU2xwKRoyclmWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbwHDc85ggjiBohAIIjSaBpEdiKSNq+lmlQbME1Pm5WYlZpuc/
	W/u3shQ0T6ALlVVu9Ragrr8ksu0v8NJL6yyrZWtngH5r6g0yKgTj4nbo
X-Gm-Gg: AZFdTZeiP9kaCcpexbAx8MxMdG7Sf0SgZeq70hubPJqFGU+ST0LoZYix7X9+QAqmRM/
	dCf7/uGD5uAx6+GdXk7fPXlOnxw06i1rZ0LDceeqcuC+HTIvvaN2MvUbCEwvn2HmmYb3lZlFEOy
	YtSWNcVPEal/EGCe0GFZyUy3oIVuke8TKQ1NRmP8D5FKiJgENg8GOmLPGuEdlk6ZahFZGYnWd/K
	qVfRFbeHIsAEBSA9Vb+Elr0c/xzUBG/GBTxQIG0vzH8EsQZVpzvUafa5c2wpazYO9JTVH7m6EIu
	pRyzVe2I+cHLQU1sJUk7W11dsnXGamA4sFfsXZ6sD4xDChVN/ifnpn+iqzCgwj9is6b6xRCQmqe
	6CEZg1+nzgOkB76C9O5OtCL6Yd1PL5Ne3d6AT5TOJBa4KH4nXupofoLxgxt7e582R8Ie57c+WGi
	Fprt5xPYhcTz8mf+X21c2xjNtUvF3udj+Ya4hyzsHaFRVkOZjWnYcBvhHD0IdDKWvWpmfAXL2zJ
	9M30LhqiPynsY9CT+C1CLqAI1mXCfrubRqbkyFIPFjXLL890gJupWUOlvNrw65qUkBSvJW1m2sO
	QOqpdpoYbWI70rHY67QlW/BLFzdGyMIhSnDEGctAcnZtJ1/xZCPYYmoKif5sVcFMkYB8Mfq6ndX
	OHsTBEpJZX84Y9rIPhWSkoDcg70e+r8VfLKqc+yL0uZy75YF05wUrW/oitlBDZTOM
X-Received: by 2002:a17:902:bf05:b0:2f7:577f:ff1f with SMTP id d9443c01a7336-2f7659eb471mr69397675ad.34.1798278558371;
        Sat, 26 Dec 2026 01:49:18 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:18 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 11/17] rcutorture: Add randomized bursts of expedited waits
Date: Sat, 26 Dec 2026 17:47:59 +0800
Message-ID: <20261226094805.1081268-9-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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

Exercise the idle SRCU expedited fast path with back-to-back waits
from the same torture writer. When an iteration selects a synchronous
expedited update, choose one to gp_exp_burst wait operations. This lets
one run exercise both single waits and longer bursts without the usual
writer delay between waits. Default to one wait.

Put the old object into the retirement pipeline after the first wait
and advance the pipeline after every extra wait. The writer replaces
one object per iteration, so the pipe check can miss a premature
return from an extra wait while a reader holds the current object.

Report a Tasks RCU quiescent state between waits because a long
burst can keep the writer away from stutter_wait(). Tiny RCU has no
GP sequence number for the forward-progress test, so also check for
completed waits when bursts are enabled.

Suggested-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Report a Tasks RCU quiescent state between expedited waits
    even when cond_resched() does not schedule.
  - On Tiny RCU with gp_exp_burst > 1, count completed writer waits
    as progress even when the version stays fixed.

Changes in v2
  - Randomize the burst length when gp_exp_burst exceeds one, using it
    as the cap on the total number of wait operations.
  - Explain what the pipe check can miss during extra waits.

 .../admin-guide/kernel-parameters.txt         |  7 +++++
 kernel/rcu/rcutorture.c                       | 26 +++++++++++++++----
 2 files changed, 28 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a49523c52c759..047185af6ad7d 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6148,6 +6148,13 @@ Kernel parameters
 	rcutorture.gp_exp= [KNL]
 			Use expedited update-side primitives, if available.
 
+	rcutorture.gp_exp_burst= [KNL]
+			Maximum number of consecutive synchronous expedited
+			update operations per writer iteration. When the writer
+			selects this operation, it randomly chooses a count
+			from one to this maximum. Defaults to one. Values below
+			one are treated as one.
+
 	rcutorture.gp_normal= [KNL]
 			Use normal (non-expedited) asynchronous
 			update-side primitives, if available.
diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 9781b7164b94d..af25b8c46369b 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -102,6 +102,8 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / HZ,
 torture_param(int, gp_cond_wi_exp, 128,
 		   "Wait interval for expedited conditional grace periods, us (default 128 us)");
 torture_param(bool, gp_exp, false, "Use expedited GP wait primitives");
+torture_param(int, gp_exp_burst, 1,
+	      "Maximum consecutive expedited wait operations per writer iteration");
 torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP wait primitives");
 torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
 torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait primitives");
@@ -1837,6 +1839,7 @@ rcu_torture_writer(void *arg)
 	unsigned long cookie;
 	struct rcu_gp_seq cookie_full;
 	int expediting = 0;
+	int extra_waits;
 	unsigned long gp_snap;
 	unsigned long gp_snap1;
 	struct rcu_gp_seq gp_snap_full;
@@ -1963,8 +1966,17 @@ rcu_torture_writer(void *arg)
 				break;
 			case RTWS_EXP_SYNC:
 				rcu_torture_writer_state = RTWS_EXP_SYNC;
+				/* Retire the old object even at shutdown. */
 				do_rtws_sync(&rand, cur_ops->exp_sync);
 				rcu_torture_pipe_update(old_rp);
+				extra_waits = 0;
+				if (gp_exp_burst > 1)
+					extra_waits = torture_random(&rand) % gp_exp_burst;
+				for (i = 0; i < extra_waits && !torture_must_stop(); i++) {
+					cond_resched_tasks_rcu_qs();
+					do_rtws_sync(&rand, cur_ops->exp_sync);
+					rcu_torture_pipe_update(NULL);
+				}
 				break;
 			case RTWS_COND_GET:
 				rcu_torture_writer_state = RTWS_COND_GET;
@@ -3534,8 +3546,7 @@ static void rcu_torture_mem_dump_obj(void)
 static void
 rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 {
-	pr_alert("%s" TORTURE_FLAG
-		 "--- %s: nreaders=%d nwriters=%d nfakewriters=%d "
+	pr_alert("%s%s--- %s: nreaders=%d nwriters=%d nfakewriters=%d gp_exp_burst=%d "
 		 "stat_interval=%d verbose=%d test_no_idle_hz=%d "
 		 "shuffle_interval=%d stutter=%d irqreader=%d "
 		 "fqs_duration=%d fqs_holdoff=%d fqs_stutter=%d "
@@ -3550,8 +3561,8 @@ rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 		 "nocbs_nthreads=%d nocbs_toggle=%d "
 		 "test_nmis=%d nmi_calls=%d "
 		 "preempt_duration=%d preempt_interval=%d n_up_down=%d\n",
-		 torture_type, tag, nrealreaders, nwriters, nrealfakewriters,
-		 stat_interval, verbose, test_no_idle_hz, shuffle_interval,
+		 torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters, nrealfakewriters,
+		 gp_exp_burst, stat_interval, verbose, test_no_idle_hz, shuffle_interval,
 		 stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutter,
 		 test_boost, cur_ops->can_boost,
 		 test_boost_interval, test_boost_duration, test_boost_holdoff, shutdown_secs,
@@ -3895,6 +3906,7 @@ static unsigned long rcu_torture_fwd_prog_cbfree(struct rcu_fwd *rfp)
 static void rcu_torture_fwd_prog_nr(struct rcu_fwd *rfp,
 				    int *tested, int *tested_tries)
 {
+	bool check_wgps = IS_ENABLED(CONFIG_TINY_RCU) && gp_exp_burst > 1;
 	unsigned long cver;
 	unsigned long dur;
 	struct fwd_cb_state fcs;
@@ -3905,6 +3917,7 @@ static void rcu_torture_fwd_prog_nr(struct rcu_fwd *rfp,
 	bool selfpropcb = false;
 	unsigned long stopat;
 	static DEFINE_TORTURE_RANDOM(trs);
+	unsigned long wgps;
 
 	pr_alert("%s: Starting forward-progress test %d\n", __func__, rfp->rcu_fwd_id);
 	if (!cur_ops->sync)
@@ -3923,6 +3936,8 @@ static void rcu_torture_fwd_prog_nr(struct rcu_fwd *rfp,
 	}
 	cver = READ_ONCE(rcu_torture_current_version);
 	gps = cur_ops->get_gp_seq();
+	/* Tiny RCU reports no GP sequence and a burst can outlast this test. */
+	wgps = check_wgps ? READ_ONCE(rcu_torture_writer_gp_completed) : 0;
 	sd = cur_ops->stall_dur() + 1;
 	sd4 = (sd + fwd_progress_div - 1) / fwd_progress_div;
 	dur = sd4 + torture_random(&trs) % (sd - sd4);
@@ -3944,7 +3959,8 @@ static void rcu_torture_fwd_prog_nr(struct rcu_fwd *rfp,
 		(*tested)++;
 		cver = READ_ONCE(rcu_torture_current_version) - cver;
 		gps = rcutorture_seq_diff(cur_ops->get_gp_seq(), gps);
-		WARN_ON(!cver && gps < 2);
+		WARN_ON(!cver && gps < 2 &&
+			(!check_wgps || wgps == READ_ONCE(rcu_torture_writer_gp_completed)));
 		pr_alert("%s: %d Duration %ld cver %ld gps %ld\n", __func__,
 			 rfp->rcu_fwd_id, dur, cver, gps);
 	}
-- 
2.43.0
