Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869535;
	b=MGrlvuBNA2MS66QF0VtDd0XpPRFoYH5iOI+Ped7i9hG3RlmHjXzq+EYwt7zPAA5Xuzmr
	 tACSz4FkqjOFE3yfPtu36fRU/Z2XSBIObtTUTqeeyC9AyJTqh9DKxlmjdxCf5/890Is51
	 PBg/4qwZ3MyksEUfnAq42IDr4ICy7B0nWrrmK7eRBC/OzuSfffMUq32qPQE/SS0EbP+FZ
	 uwur1bsBSFFWLYxWO1SXCD1guI/cVDsIM/LH9Isso7i4xOAmQeOVBhCifucQ00pbbkBEi
	 4pPVhbAGKlPDqI7rTjwRcz76a4GA7WpHnlXUSXWHQfCHzkSfqonEkperDMsJWLgJAbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=egT3oxUfDOvzJyz6XrtqRuHRuwf+INpXKhND/d8JWio=;
	b=SFQOw6y/96mN00m/kf0zHigPXvjV5QND3g2YQz2dBaU3/z0ZL8KhjVI2IZ8c/VJQCVzc
	 wD+tMjTFlZKmbOUHU8bciRh0BuutnD9sR0d82Eu9+HDBWed09daMoo4wkerT8zG+mv5Lb
	 YklCNbkF9WYJ0S82fFhM3N++WZdPEbYMxGEkpqncZs8qGPVY10XbzW5iYVhYhRtFSBvDz
	 Ygpxlfdu0o9kwkmfRDhFB+LWcT9ByYaXorr9o2dzhk5T4t8QTGxEHyksjSmp6Q8y1hMuS
	 CM5Kk6RMZJ1Zrpplm5uiySocPLwVgDrh3SwTC9Xm2pu0jU46YVL97+/i3MSHOPjkocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFO07QVJ;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D72606A333
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 16:12:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D72606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFO07QVJ
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1997043b3a.0
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 08:12:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869534; x=1798474334; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=egT3oxUfDOvzJyz6XrtqRuHRuwf+INpXKhND/d8JWio=;
        b=aFO07QVJdwrSO4O4PGgEa6IxsxgJS5liKMkn0FZp707zf4IP8bpPAenBYTL5mZMslu
         hYmYk5muj3w9F9+cEVAMiAIT6v2fNVghqnHM34D43NHOQUDi4VMenbL0Hu3b0f+Q86pG
         shDpsaIcprLIm7fKUM4np2VZ3OsiBOGbruBBuIxu/+AtnhaBs1pSO5G+cOyxAizhfvzv
         7DWNW2dr3H+76C5WKgxXj7IH9ZOxqwvQBwDpfK7vgHJFAIfWx2XSONIDX3eEblhoZXYB
         jE8P7H9yTgZNCvqhT0KenE/0BYXMVwM+iuq8gk3Terw+mP7CJ4ktW/0WO/kO3Nbp+116
         7TcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869534; x=1798474334;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=egT3oxUfDOvzJyz6XrtqRuHRuwf+INpXKhND/d8JWio=;
        b=Q5fekDF+VE4JoGUIp7uNI84pW43HTl4efJlC01OfDOVEgjrQN6bW3ok7MnvG2q8Qqs
         MMQCj3cIMCe38y6iBRcRKO8x+qp3rmCD+fgV0xkq92MxH2Gkp3HIa30UJ4wbxmZ7FEcx
         pOp/32pCojsraKn/XR7DYmUwgwcpfN1QSVYuzaJBxemzeOUuvzGpnsJ8tTpE24Mu0QmJ
         a7cZQNTi18psemHHVKKHMA5CkQvVgmf/08G9DpDCMo6z845exLhTv9gxiOTbU41AO5qm
         Qo4U8R++/OQD3Hax3l6AsAA2oTVKXK/ixvaK85uUDOO/lhyF0X9uE51Kbnm8LTrJNU9x
         T2gg==
X-Forwarded-Encrypted: i=1; AL+hErHR+j8Uyii0dRb9c9iZoP6XBgs/vka8lBI7nCvf6yMfhfaRAHg72reHs9Hpu/sG7ldEBI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uErX9z9CZZpPJgW74xlyXCK3432eEvdh0UedWuiV1WBclJ+YwZ4
	G4i6g0bU7tAwaC1v7rYVWRuO7I2ObWXftQJ3A/7ZZr0A34calilhsjRi
X-Gm-Gg: AZFdTZeDyXgsc4ntVmaMSKieHsBC3OkM8US7nZOV20wVEtelYlsUpnnYZD4LU/N7AHq
	jj4LFOcierzy6Kt70Zne+iQUBqF6U/OqptNziiB9AegrxX73/2Miy03NLuHscu2P8NNKzxH7+S4
	pvZSgiPbHO1Av3ERv7UOM0ITABiTFbWT2jqqVo8ndXvWR3MB17K9DWVEp99EqTbU2HKjP2rtmoQ
	G8gp88Hj4vZWuG+K74SYXueC4QO7cc1xTkAqVt8V7V6vOrl8lRCKtdxiXy91gJUcWCtqjklU6hd
	556dtBDfgVpqA683g4ikxEAUi9HYahWsijDEkHvm4xlQvb30cfKgUR0TUlLQKx2I640MK6IPe54
	mbCYdSAolTr+JTtuRRLBeFNHVm8Yny69I4Vj7pHdzXkO0bOe5tFLMMVnRgpFCg7rycXK1msjtff
	KkBoKu80ogmk/ymQgOecA7Wdw2jFX4VpB+jaPkpe2QUULK1uM0+Ph2Utx9JUuqSPWlowywhZSp2
	EUZXhUH03pMxuLw4BhjtrCphhb0xzeuKoct+JyNjvFQT6L/i0H7f9gf1rDigQ9V8COLmYtzt2vx
	ktxrVsyrb3TxNHlu8jiSSCIVGH1UI5B5goDCH3GLojgteU280Z9lLsOqgy/dCCdNfklgMl3KgCN
	96gpNuG0SII35o70up2x3ysfyNSIrzM/cyV65MsS8a5hje+ZFJSSKVvfqoDNGZs8MLrAWt0C52P
	tVhJEXu/zTeLCCnhwCH4GyeEOo/xJcxYdZGTEJI2z5
X-Received: by 2002:a05:6a00:348b:b0:8f2:2d0a:c739 with SMTP id d2e1a72fcca58-8f246d27349mr5400013b3a.13.1797869533943;
        Mon, 21 Dec 2026 08:12:13 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:13 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 6/9] hazptrtorture: Require a reader to sample a published object
Date: Tue, 22 Dec 2026 00:11:20 +0800
Message-ID: <20261221161123.1111643-7-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

The writer can complete a wait before any reader sees a published
object.  The acq and acqirq counters include calls to
hazptr_acquire() that returned NULL.

When both a writer and readers are enabled, require at least one
sample across all readers.  Use the final Reader Pipe histogram
so that samples from deferred releases count too.  A sample in
bucket zero counts.

With readers but no writer, say why the check is skipped.

In a test kernel, I disabled the Reader Pipe counter increment.
The writer made progress and the readers ran, but the empty
histogram caused the test to report FAILURE.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../admin-guide/kernel-parameters.txt         |  3 ++-
 kernel/rcu/hazptrtorture.c                    | 24 ++++++++++++-------
 2 files changed, 18 insertions(+), 9 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index 9dd6d91d1fd9..f01be1394eef 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -1999,7 +1999,8 @@ Kernel parameters
 	hazptrtorture.nwriters= [KNL]
 			Controls whether or not there is a writer.
 			There is at most one writer, so this value must
-			be zero or one.
+			be zero or one.  Setting this to zero disables
+			object publication and the reader sample check.
 
 	hazptrtorture.onoff_holdoff= [KNL]
 			Set time (s) after boot for CPU-hotplug testing.
diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index 1c145257b477..1845c4d1d918 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -637,9 +637,9 @@ static int hazptr_torture_do_pending_init(void)
  * by relying on the module system to only have one copy of the module
  * loaded, and then by giving the hazptr_torture_stats kthread full control
  * (or the init/cleanup functions when hazptr_torture_stats thread is
- * not running).
+ * not running). Returns true if any reader sampled an object.
  */
-static void
+static bool
 hazptr_torture_stats_print(void)
 {
 	const char *cp = hazptr_torture_writer_state_getname();
@@ -648,6 +648,7 @@ hazptr_torture_stats_print(void)
 	long pipesummary[HAZPTR_TORTURE_PIPE_LEN + 1] = { 0 };
 	long batchsummary[HAZPTR_TORTURE_PIPE_LEN + 1] = { 0 };
 	struct hazptr_torture *rtcp;
+	int last_pipe;
 	static unsigned long rtcv_snap = ULONG_MAX;
 	static bool splatted;
 	struct task_struct *wtp;
@@ -655,10 +656,9 @@ hazptr_torture_stats_print(void)
 	for_each_possible_cpu(cpu)
 		for (i = 0; i < HAZPTR_TORTURE_PIPE_LEN + 1; i++)
 			pipesummary[i] += READ_ONCE(per_cpu(hazptr_torture_count, cpu)[i]);
-	for (i = HAZPTR_TORTURE_PIPE_LEN; i >= 0; i--) {
-		if (pipesummary[i] != 0)
+	for (last_pipe = HAZPTR_TORTURE_PIPE_LEN; last_pipe >= 0; last_pipe--)
+		if (pipesummary[last_pipe])
 			break;
-	} // The value of variable "i" is used later, so don't clobber it!
 
 	pr_alert("%s%s ", torture_type, TORTURE_FLAG);
 	rtcp = READ_ONCE(hazptr_torture_current);
@@ -681,10 +681,10 @@ hazptr_torture_stats_print(void)
 		torture_sum_pcpu_atomic_long(&hazptr_torture_releases_undefer));
 
 	pr_alert("%s%s ", torture_type, TORTURE_FLAG);
-	if (i > 1) {
+	if (last_pipe > 1) {
 		pr_cont("%s", "!!! ");
 		atomic_inc(&n_hazptr_torture_error);
-		WARN_ON_ONCE(i > 1); // Too-short grace period
+		WARN_ON_ONCE(last_pipe > 1); // Too-short grace period
 	}
 	pr_cont("Reader Pipe: ");
 	for (i = 0; i < HAZPTR_TORTURE_PIPE_LEN + 1; i++)
@@ -722,6 +722,7 @@ hazptr_torture_stats_print(void)
 		rcu_ftrace_dump(DUMP_ALL);
 	}
 	rtcv_snap = hazptr_torture_current_version;
+	return last_pipe >= 0;
 }
 
 /*
@@ -798,6 +799,7 @@ static int hazptr_torture_preempt(void *unused)
 static void
 hazptr_torture_cleanup(void)
 {
+	bool reader_sampled;
 	int i;
 
 	if (torture_cleanup_begin())
@@ -825,11 +827,15 @@ hazptr_torture_cleanup(void)
 	if (cur_ops->cleanup != NULL)
 		cur_ops->cleanup();
 
-	hazptr_torture_stats_print();  /* -After- the stats thread is stopped! */
+	/* Include samples from deferred releases drained at reader exit. */
+	reader_sampled = hazptr_torture_stats_print();
 	if (nwriters && !atomic_read(&n_hazptr_torture_error)) {
 		if (!writer_did_sync) {
 			TOROUT_STRING("writer completed no synchronization");
 			atomic_inc(&n_hazptr_torture_error);
+		} else if (nrealreaders && !reader_sampled) {
+			TOROUT_STRING("no reader object samples");
+			atomic_inc(&n_hazptr_torture_error);
 		}
 	}
 	if (atomic_read(&n_hazptr_torture_error))
@@ -879,6 +885,8 @@ static int __init hazptr_torture_init(void)
 			nrealreaders = 1;
 	}
 	hazptr_torture_print_module_parms(cur_ops, "Start of test");
+	if (!nwriters && nrealreaders)
+		TOROUT_STRING("reader object coverage skipped with no writer");
 
 	/* Set up the freelist. */
 	INIT_LIST_HEAD(&hazptr_torture_freelist);
-- 
2.43.0

