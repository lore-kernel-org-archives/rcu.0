Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141981;
	b=3OXuYMxoeEIlD/AadByKpuxMA9dPwokKS81usBIW5vxiVyC7inB4RpxDKsun19gTKSgz
	 XSU4IfzSepioo97Z7LqDjzVG5G1m43kmY8C0JRLKltomOyu56MsUAK7TANkBt3NjcDp53
	 c3Eh7Z34fwiPsQiWn7zjQwPn/ZtNSenOIfkATs56BjRjcxQ63utygoBRQGyb7MTX7TPIM
	 iS2a1xnAlpXMdw/IFeDBJIDAJE7O/ziGat1imptn7+OkFYmkdJSNcd9m5UWChRPAmYree
	 vSN1/x+8UmWKlnjFCNcrLEEcqfWqg8j2TN/nAK4JI/S5rCjTAdkM8sTnxEXs5ALXVIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tV1oFUjeFr79rEkKKTA4NtSOv/5kT6c4m6yO32EfXkc=;
	b=dRwLEAZVHEqBd6Sbq4FZDXv0cLHsgpmjcY3sXPeR+YH1qjfI/PwtiZAwrkw8cbLB1tl9
	 6aCc7APlreELlG0rYal0UtDagKKvXTuMP7J/mcfWaN5jYdUNFSuFI6/gRmted8k9HG4f+
	 2HyCf3I3fSiuL85Ndcunu2uc9kCMKbbxUHyAQjULwptZpBB04njSaps05KrhyVnCYsx6y
	 KKw4ws8J5u20gcHPPAJSlSTHzX0m2wZmIAtZAvdlVCmRGeHfO0eNaQ37Yv/VBoN1EOoox
	 orWv+xYwooaZ4+PfWfNXNAX6byzzOlrY27pTPpznOxMEyRpnsXF3zCq+8aU+y/UGO3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXvd6jIn;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9385C60A2624
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9385C60A2624
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WXvd6jIn
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so5891134c88.1
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:19:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141981; x=1796746781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tV1oFUjeFr79rEkKKTA4NtSOv/5kT6c4m6yO32EfXkc=;
        b=WXvd6jInspXrzi88New5qvVX2yAwiIt5OCj4icsTune7kp1NwFyib96kl2G1Z35dww
         2Dj42WYZnkDinSHTm4QxFo4AsQXX8+ePC7yNnUuxPanXX2rz33a+yCjMWKEEgLGqwEOc
         /L/vJKF68gHdiJttXCbj103pUFwSkGnv9W+xoEPW/0DM+KrcCFTDPrQRPpBP4ijSGr1A
         BgcAaAHPSv2BFR0UY89wioMybupu/SARRcnghIz13MtcO3asUbFWo0YDCZXZpfdPsdsL
         yJKR79MW8QgGDdb5T1AYmuX0CSdBxXYBrmCqlGAyfaNK0kz4akdAKGwFHdSCdddnkir5
         4eTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141981; x=1796746781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tV1oFUjeFr79rEkKKTA4NtSOv/5kT6c4m6yO32EfXkc=;
        b=jd1yRNaLFJVljXvANRKNPZCq2opVgB/qGBOKHdy5KeLAca3XX3JhpB/kBlyuwnUMyY
         AjTLoqBMsP9hFliYL8/07HEbsTmVdZbfl2IzcsLQfjdYl7Zx/bYiQr3iM1ra8ywmNRf/
         dOofF85SU8xQah44MCinSFGQCdOZjrARZ8j9Xqdhc23vtKFCSVpOLS7EwBPFqecqf0v8
         RlnpCu4uwFndpwKBaOWHkb+tONKmZNmt7C6fcrNQoJa+MzMfo8sKKUFftYrj+hxdUUgD
         EFmoH0ktkQxXIWfcccL9L4bWu27jnxyPCqoJvmBl+lVa7/0MBH/wXvumHg0kYiraqNlU
         eb6Q==
X-Forwarded-Encrypted: i=1; AL+hErExwYEw5JumpAs8gFzmMCNSoHJd/zOcsh0WHlZD79DhjSLAXbqXLBo0Q3r8JLpwk8wU4yM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vPw08//J9Qo0IJY8gvLh0BBM8wpBdw8KDlrPLfeh+mVAukGVA
	vdnF1M82Y6zvmpOC7Ty+TyBDpDR7xZEMHyCd3/BCAj71F+Vr+QhO0D+p
X-Gm-Gg: AZFdTZfucd/m0FqCSSoOZlCl4tEWKBX3PEx75K8zYKFmfPQ2R9md7S1STRbgnLJx/90
	Z6JUVHRkeSVAPn5KghgZHuFygkC32+yhHydl2eEbSAIJktNWZG8aT2CLmNSqivOpAXXgcbC5hUi
	0Vzx408rBAIRqTNNusrl0vBS7mpRkH0Q93eqd1nRK/UXamOrDz/xYVZ9BMmKHZtTqgJMe5t1nKD
	6PuIfFkNNjO53uebR4EnGqM74VngouVd9hMzooOjBgjXIurStPw0n5X60R5Oxzwd3KLAEit1pNJ
	Fjzjt4uEKHXfAOiQKYYDtGxpdCHz1TS6hJ9NoYssNKmob1wvkCz8+JpsqDqrAcP2p/4ln9Q3SQJ
	IxGlpR/L0yT2WqlZ7grahQqjK3Vxoad9t33spks6pktUtKT4FgK1fYl5tNbJYc5xc/TUasSx673
	UdEkn17ohiAwNH2B4v9P5uc9fob2OiJVCe3uI4fRkd2qE25wStjNKXgfTYvV0UgeQYMtHqN3MyV
	pP2PJRDeiOHWD2cPMNh1IziyVTYh4WvxhdWIScZN8E0GNwYE2qnxW3OacVUbB2qQA9BMeiDfrMP
	Fyl6zXBM8IgmtZc3jFX+WKUiyv40PT+hbsHBU3YuAdfAakvuNj2NH0oxmywdlJLnROg7WRSSSLI
	ZoPmQB00=
X-Received: by 2002:a05:7301:10c4:b0:386:d310:4c1c with SMTP id 5a478bee46e88-386d3104c52mr25852926eec.21.1796141980243;
        Tue, 01 Dec 2026 08:19:40 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:39 -0800 (PST)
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
Subject: [PATCH 09/17] rcutorture: Report completed synchronous writer waits
Date: Wed,  2 Dec 2026 00:18:07 +0800
Message-ID: <20261201161815.1637481-10-kunwu.chan@gmail.com>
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

Count completed do_rtws_sync() operations and report them as wgps
alongside the version.

Read both counters after reading the current object pointer, just
before printing. Otherwise statistics can pair counters sampled
before the per-CPU scan with an object published during the scan.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 397220ed7064..8b53a68865fa 100644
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

