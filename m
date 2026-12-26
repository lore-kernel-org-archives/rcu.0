Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278546;
	b=u/vT7PctwexdYIcR+TJND+uZ+05fVi8VsGX8siT+h60VH6SLWE5lDHL6BhWW/UKbPVgt
	 zUNFnXpfcK70ASm9DgIH7c/l5i20l/QgBwgjkG1Gsnm48AH3erY2f/c05u7e//bPjS20B
	 HQbxNMu4WhJnYYDx8uyx2PWc6SLQ3XdRrrA4cxjKKN4EkN28tF3reufdf38FL4JgoHHyg
	 3mTH++uYzNFlUHeQcgUs00tT7EU/2jD5zJoL149HlYRhiinwftV6yNoX+PCV2Zpb6ZJ3m
	 +RnYxAnvNnEO8i2h2V3EuLRYmqOUGEXTltcENgQjXRaCGJcFd54xvdyDlSQYkBH1gGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
	b=FqF64j/ovmy2InYVrsXiF0QscGMGvgvY4sll596DHb5fpeGq06HYSFPUeVUptxdZ9P1G
	 cBXh4J12/N7Sv7DEUnLl8iLAfXgkF/m/bnGc97wmfqgmmAx/NlM4YgMDxFQeVIY+5iM0d
	 sLbqfqvDfixfhs2cr8BhC43DAKfJ6nKxeVz+2Ae0irC5d76uroJRG30MBU58BZPwz/NTD
	 JAvnHELaYyAjuYrw5JVgK7Oki1dkFvJ0/6YUolectAe5l1vqb0WKQ7OkU24o+ywq89vX5
	 RCRl7M0HYOKwkjbgyARSpkcI2Gyt6NdAaplHItC4ZG0EEEouQiR4crk6o3geWgi8kQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYwb6zC4;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C8B606A31A
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FYwb6zC4
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f71d900664so35324385ad.0
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278545; x=1798883345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=FYwb6zC4WiWeRSJVDG9GeEPxLKuDe4JHf6rP4PwwDMGSt5TIiaGAUxaIj5VGD6XEeA
         xiyVEBUjDF7hdbh0oqlhSLwrXthSG3TZvXRbEAr1+rI63Yc9nRMwk/m13tQG5VeU+sNX
         SCFr8ZGcoHLLnjNX0CkIEu/Tme5HM5z7jb6PRQMbX1NvIVP9UlHPqMwN1VrAJ3DeMGim
         xhrDSVzpYWwScveRt0gu09+GE+tav0NEYXM0OQCbGxn5CpqHcuJoj1g3W/hJJY0pZcI2
         smmp4Y9veHfV+dtoGM9EvxTtCuikeylfNK3MAwnRT/NtEY1oVKxGbXZCZCGDAleJ2pOJ
         vFBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278545; x=1798883345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CIjIALO75bd//xXiSYG4Ybg+wTz05Dfq9o8OGGucLyo=;
        b=xMxhS8k1YaopPzVRrFFLy9OkZyyf1wij0r7csNSFeYGW6z2k2Rgjtnht+v0Oajk57u
         uoVd2JqlDl+s/y8nvFGhCduqLLNWEKPott2f8yDyI04kssa64DPUscskVKR0+YELp7kc
         VjqJ6oXdZSIq6OaR7bwo517MzuugT5yHDUdhTbaxCwtZUxIWLJdjnBtRvSYPxQMFXGb1
         MZG5AkUn37FpzIsv+cxbBstJHANoEllRul1ftlxt2sGlDH5IlLHRYZm/GsDEFBbO5iuF
         TsDhGqIVyewc2hlwoLxGfpz9ENDj/INHhPdBUwObRa+ofSiSgBL+C8jBVGt1LqtnONgE
         Sd+g==
X-Forwarded-Encrypted: i=1; AL+hErGXqZ8sVRQLdmeVgWXyDbJLs//qs1jzfNMXgivzaScnebh6/BNeIsCFnHltpBdx6eghIbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS1JrCkBgOFQO39wabuZBhPJbs9C/5Ep+PicVX1kOq1/KRdPL6
	VKF6zN4f3SJYLKtkji47RXt5u+CNrznpCAeQR5G+u+a7yq5gedRFnLD/
X-Gm-Gg: AZFdTZfV9m0MRuFLm/BjqhZlSJQgudumhJZiRVBAPTBpZccak1EJUd9HxCO+Fhq5X9w
	Nw479BmU+T4MVoRFI7hI3h+g4+IIlvfkW9NyEk+ueRtIy8Tl79lu/z3CFcRJpYuYDvdMvKpu11h
	Rmu5/OqkeFzbSkjpw4ukz1wbhcvGFmZu1gOZCBRBZIS3CYbyTIEe+Rv7eQBKEW/YBy2pPNA2Kfh
	j3N9YMC76IKLRiabHXbnl1vAca6VJLHvsJnGzq5SpL6iiBUYB6UriSHKCNYafYxw6dPlk4Sxu+w
	A/gMOPieD9MTnk9AQFJS4bQUWMb6/Mz/EGOdVoVa+GjP0dQPT0bV91OwDfRgmEQN82H2gXjn18g
	dfuaraYfwMn2LWq1Hc5DAmApFdPKz4YkK78ezQth6tlzD7KYTAsBKXhGiK8HOnLq9lEzu2Z/Ztv
	cNbSuCkG4QKt21wcI9oZhqSjVOYoEalv2yhqP3fSKb29IGSdyeyGSpwoGFcBOVRLate8F3WsJet
	b8OqJ607f4Kl727lFKvoOhpa2HTZuB40qyTGCnSqLi6LUDsjHpDVgEkQaEr0VZzonkz9v2y6Byu
	YmYc59TGjbHAWe069kmo8k1qDpJgPB3PjiLygZnd7AWIFn8er+XzBkO0KO0VPjGvpGgG4fH11tI
	Wq2FvBoVbFRINvTvOsptRnXTgMcQtEndEC2sg7bTH7BIwZdhCkgvCRj78RTW+w5Si
X-Received: by 2002:a17:902:f78b:b0:2f1:950d:f7df with SMTP id d9443c01a7336-2f77210dc6bmr116779345ad.1.1798278545141;
        Sat, 26 Dec 2026 01:49:05 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:04 -0800 (PST)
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
Subject: [PATCH v3 09/17] rcutorture: Report completed synchronous writer waits
Date: Sat, 26 Dec 2026 17:47:57 +0800
Message-ID: <20261226094805.1081268-7-kunwu.chan@gmail.com>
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
