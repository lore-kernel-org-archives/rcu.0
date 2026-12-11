Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997459;
	b=5ah/Zwp/cKYAOvGvCjybAbsA7Kgpr/IIPR//yuCpyOtBOL2mGFYyMbvTJ7A51Yw7uJsd
	 N5qtLmdSH8pL/gNBbdYN/o0ii0zXpUCJSNBu2845Y7rKVIVrFSJw7uQsZ3mYYuGlvfVdW
	 f7NAxGPPNeO1ozHdijY1coRw1YsQepamUN1aAaF3u55xe1XifJngh6laRhvk384xiXBZU
	 yDkhUXqQh8vhr9R7zBK0CCeqt4LbQ1rdD9ZRtWZAdvBDO75CjK1qB6hAICt8dX8VYoOtF
	 l6dy/GBWljNkwy4YAF/9dyWusRnB0iNrYF8xemSRGowhBxRB6zGilJHrNMjktqlW5Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
	b=NeK2WfNMuHm51Xt5KS2YOpkFPqHOH/t3it3a3w24FLSCJIR2+Aga3duUMmfNzFfVXeJC
	 ZwWleTyKLQLxdxTi0//CRnnevK65J7NpBxEpFCbbrN+Lc5QslF56StvVdqJbhi3UZz5cs
	 /fwDUp4yCJetYo/Ja1A+a3rP5X2G0oyN59EDBHwU8/QdvtM40C5uAnr1Q4JlE62vNGB6n
	 3q22MuZS78nnZ6cg/m0qNjZqCI/YAcX2J5VhuXD6FETiLP8QGV8wRRCb5nd1NHdhokjjN
	 Y+EKnwAiYNGiIWmJm/PZj3qD4yE0GMTC6pP2Uk9kx+N5nXQUAKmy1PECl2xCbceVUOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dBeV7zP/";
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79AA606A32D
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79AA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBeV7zP/
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b61b418e97so717167c88.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:57:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997458; x=1797602258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=dBeV7zP/Jatov4/IUWZAmHf/emKGqZ7J6ciqrhFlam/gYNqWD1/CJ2pdIFl9eXUVIc
         9V4p5pOXgoKelhkMOkkHvaTwwmVf7Kwpergq5HOma3jxZ8zb5NBg7zs8r617YLWg33Mp
         7sxGpAseuwXz7SMRByQz7vqetdAFCjGx/5CcBwVD5jAUfxvvCF2Cl74fe3W3M6y+7NMG
         GWdnufPWUr0LoKPGGs6Aih7DiFqruXNT/7apB43L6FPNdVQs/o7M75/K/TAtpRkGqjd9
         LKHhdjtOX+uBN4Vzi/BJLCju2n7N9MWWbkz5fT1cj249WhZAJHvWsd4pmED6AhJ8FXwn
         ZR0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997458; x=1797602258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=y/ZIQBNegx/sDP8zOsaamzNaJfcJys6pPJf32nIaz/kLt1a1iAFEJXEfT8bFFReVAR
         tNl+vv2E8GrYbMp3bexY3vxNp7PtJuGnTB9pX/bjBBMWg3YopqWZUdu6YfDZWZ3Jvcs7
         5EOXOZB9M7G5dTA9ePVEWR5/RNasFTx0iDkClS5F9mLo8C0mOCSCUNcePPR0odKhp0Tq
         3LaCeJjapTzju5iNoSvCiHYPdd+/A1ES0CiyhVrKQZKRnR9I2+O/l9Cca76x3QHwNbTj
         vLAGcen6rtSsAssFIe3tLmbaFcNr+zosUob+CMLCLjRZBMhb4pokZg0QvV/WA3i5Nkyj
         Htdg==
X-Forwarded-Encrypted: i=1; AL+hErFD7B4BSYzIEPI+KGFQARxCcjbZ/YI768/AOw+wed03jcQrmml+hjP1ZT7dmR/mIdMnNB4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4MFFBYw3lmLlYtuqog/auDmRrGj9aHE6XC5JJezgr2vJVs3gn
	rtR5pu2FHyMsGP9yuxN3zxTTGwHKXgAsfe7H0IuH5SFXQZV1Q+DnCAn8
X-Gm-Gg: AZFdTZfydjNwZ1Gzr3Lqnfszm1V0p6nQkKeaxjbLWmlgX5ztOkgwaBnnCVJGm0O6f6x
	WRpOtHC7VxV9MPe0lvShG1wMhZe0BVRnLx9nQIY1hteNl121SJ1PsGd33DCPkPUYApPqIICVYi4
	n0m/JEyTd1eLRPp6hqVf9lf7B4WzVNOppmWDPqc4gOFl/HZXQB+c9o4RwXevEGVEJnYlOcBfP7Q
	fK6AeFyeOcSpPKy+d0H/ItkZJpCvYK5WqA8DdcPCT1esXSJl+FxCnTEq77lJbEUrSFOgHjQ6zPY
	kTxscZpGi5woBdFJ5mUplvLeHEepzOK794AHnAN8rUVZIsyPeAjRCkslhamPZG012rVgNYsAWKW
	qQovIpUnT4zAG7WNljGwxbJofTuE288Eg211OLCU9kXo1AjwhixEBEkRL7OYhOoDI08Ki/VkoWu
	QVg6FdzqaotLkebaQr904DPODonmRNBviiCF3mO5mXLbDVWcfYDs9++evDzHfp0FfLl8P7j/gqB
	vZ02NFwgpqRULeTIcjtHbrE/hGqQebeaW8nlNQ9rhe5FPsWJ63yu4NBh7EBFbdvDCLjQ9HsgxSr
	8srkjMztXXGlpX+biFNNJw04xshS5uvO0SCVdjZ6l4xYS4mZFGFwN5fk2J4UDbEhj852R5p6/5H
	h37IR0AEZDdZXfVkTOhtdPMWBOHmIOurcQnRKg9drvhE=
X-Received: by 2002:a05:7300:cd87:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389e35f3692mr2940892eec.19.1796997458072;
        Fri, 11 Dec 2026 05:57:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:37 -0800 (PST)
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
Subject: [PATCH v2 09/17] rcutorture: Report completed synchronous writer waits
Date: Fri, 11 Dec 2026 21:56:22 +0800
Message-ID: <20261211135630.1294602-10-kunwu.chan@gmail.com>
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

Count completed do_rtws_sync() operations and report them as wgps
alongside the version.

Read both counters after reading the current object pointer, just
before printing. Otherwise statistics can pair counters sampled
before the per-CPU scan with an object published during the scan.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 397220ed70643..8b53a68865fab 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -204,6 +204,8 @@ struct rcu_torture {
 static LIST_HEAD(rcu_torture_freelist);
 static struct rcu_torture __rcu *rcu_torture_current;
 static unsigned long rcu_torture_current_version;
+/* Completed writer wait operations. */
+static unsigned long rcu_torture_writer_gp_completed;
 static struct rcu_torture rcu_tortures[10 * RCU_TORTURE_PIPE_LEN];
 static DEFINE_SPINLOCK(rcu_torture_lock);
 static DEFINE_PER_CPU(long [RCU_TORTURE_PIPE_LEN + 1], rcu_torture_count);
@@ -1808,6 +1810,7 @@ static void do_rtws_sync(struct torture_random_state *trsp, void (*sync)(void))
 		  __func__, sync, cpumask_pr_args(cpu_online_mask));
 	if (dopoll || dopoll_full)
 		cpus_read_unlock();
+	WRITE_ONCE(rcu_torture_writer_gp_completed, rcu_torture_writer_gp_completed + 1);
 }
 
 /*
@@ -3313,6 +3316,8 @@ rcu_torture_stats_print(void)
 	unsigned long nmigrates = 0;
 	unsigned long nups = 0;
 	struct rcu_torture *rtcp;
+	unsigned long version;
+	unsigned long writer_gp;
 	static unsigned long rtcv_snap = ULONG_MAX;
 	static bool splatted;
 	struct task_struct *wtp;
@@ -3343,10 +3348,12 @@ rcu_torture_stats_print(void)
 	} // Same for "j", for the readers in NMI.
 
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+	version = READ_ONCE(rcu_torture_current_version);
+	writer_gp = READ_ONCE(rcu_torture_writer_gp_completed);
+	pr_alert("%s%s rtc: %p %s: %lu wgps: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
 		 torture_type, TORTURE_FLAG, rtcp,
 		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		 rcu_torture_current_version,
+		 version, writer_gp,
 		 list_empty(&rcu_torture_freelist),
 		 atomic_read(&n_rcu_torture_alloc),
 		 atomic_read(&n_rcu_torture_alloc_fail),
@@ -5200,6 +5207,7 @@ rcu_torture_init(void)
 
 	rcu_torture_current = NULL;
 	rcu_torture_current_version = 0;
+	rcu_torture_writer_gp_completed = 0;
 	atomic_set(&n_rcu_torture_alloc, 0);
 	atomic_set(&n_rcu_torture_alloc_fail, 0);
 	atomic_set(&n_rcu_torture_free, 0);
-- 
2.43.0

