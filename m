Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997465;
	b=oIOB5FlTFIbYxUHGDE6WY4RAdSCJ3HNS7qTdSlF/OAn/dg7qokUjgCUN9On8sqxv7EIw
	 2WJt1bXxHyyEMdJhWovSEPUGf/cw74+j6zcNU3ayYPcWrN0UMO2AAjJAI+VcOQTLm9Ioi
	 x7J2EnD+HicF4Dx2Ubu4nbimijqFByWBxbu20wGccfw4aUu0+s8G//xD8jNW9oUPW8ZjN
	 jvPQqL/fsQ8hdl6HcytLcgg9+q0DiCPvtmI5DzR2lGBdNO0tQPhqzSCJInqDf5klkR2pC
	 uP7o4aBJgXsm4ZDbNMeIjqc86lf91k5Qfwof+Oy6HiDw+pkdBqV4J95aTCPctMwaHGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
	b=sbTyhEcuKXpX4GhhPPzVMlVm6irqwt6aQ2R1fveZRXGpI4eJupMien5oUU14rjbMarqw
	 86EjcOe/GislWnx/Nolhyz6EcHk58Tb7UKmMxI3Ez73T5ddNC86mQawJhQyiWm8Xo4NBM
	 m9cKUWIBvgC7qu/1JOMF9l4rYSzAG86mImj8LH8zkNyiunXxuRdcUpDWP6NIA5nxSWNzq
	 uulCRJo5XcgjQJSwd/W7ZO1rW3cUj4mOpdmnumSJcpv9pOVTn3uBod+1hfhlIdLf9kWa4
	 5HjEsYqM1hBYlXOSseHDmL76RnArhDVqbFG7e25+5hr1h4P2ITuWnpuejo3mhrJf77A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzZ6A18f;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FD9606A32D
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FD9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pzZ6A18f
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so1703172eec.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997464; x=1797602264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=pzZ6A18fLmPcfgakCFAl+AQDOIk4FHGd3gBjY5ySuDoef+Gb4cpLxkIE+izixWeW9F
         7fSoTnGDOfQfe9ck68GLJkay1af2RORF8VmRgJXAwTH0ouQkucWgRPtSi86v98KD7yh4
         HagYGZbNQNAHo7sd8qgMdpzdBT0eHWzXFvySrUBpMv729Fmv4QT4Eyql03Yk7QTmre4D
         jlAilUy4u17YYX/Bw1S0xdFdJkrAZpk7rj+VgoXwkEVm+ywTIjhfr6Muerymbsazs7o/
         61XAmBn9gBZ0QjE7+YmUBxziBRbLU2n7kMDlTdKsVwT3TSg2j0SKt0VYP+Gq26Mvl09P
         kgdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997464; x=1797602264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=KJ2wNbaR6OqAJI3cW7yLj+VerxR7c68MM07315gJwGJmkLv/3sA10DBylYsoSbSxCE
         pW94DV972RjGtUjxGl4mlH4OmIeo0B9anJbOutRH7mLYWBkrPUDm/szNEeDg1qIgueEm
         cRo/OEyOrQzgYTKO4O2pCERXlQtNPja3/xgJF3GGxiB6Q49p66Eqiq/ZxRv9ZDtNSV0Q
         Z/PoUP5hWpmMWpAoZUbpPQHgvgucSOMa05eIIRAUdtTGQ11yRSuccAICQF/gO3lVx3b7
         wuJNrZLKX5ccLvcUBT6XpoqtphY6fmsCi2cWPUPXiQ+3xlcDlbW9sjQOm204DQfXzBJ/
         7emQ==
X-Forwarded-Encrypted: i=1; AL+hErFUyEf/vTIR9nMzU2fRCZZRbWmS0pRg907H0ZDeBx2d6RRCxq104rkE7xeJmZCKeX1lD/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxGD1bFQsiOkV9Xq7czdW4urEcPcui3d7gO73c7j1eC0HFzLT8
	/hqgSu2f/gXFWqa9CYJfJeA6pl8gXqsq7QtkndMRXqBaoYrMNIGAA+mZ
X-Gm-Gg: AZFdTZfaY4xlGEwDiBh5+MERM6z1BvQuIEA5CTTy1SeTL0W/6HtwuldxsDnEtmae6nx
	3Tpkr7WjqN167XlM5pa1EGp/sWSyhwU/UrBEQpoptEkHmLVPXst9X5gr6F6n8Uq5z9+pVzq18IH
	ZhTnsRENNl3Rv8FzCkPb9BX4jGHvvKQWA4g2TojSOT3Hu9b1Ze1bBFVWMFn9Mf7h9ttxSXUBaAY
	3a7ddK3eFhpCnXqhJFZDLXI1+948jVYm+1OoGQf4JTG0CiKG16Nj6j66wYQ30dbJrxbzc6bdMZa
	fP5gjmXGrPZCYNRAHX1S/2eMBBU0uE21Rtywsc5JECuEbDWNbOrWsHHg32Qfb6KoeBICNKUjR7b
	WnbGnECdl+DV1oR39jxExsWXua9uLMQAqW0HPsaT2NiDkDfuPbAWIJXDhQyPxE2BX8pPabqPg0B
	tFCFYfqEwIpN6P8DhlbsmKvB3T7JYiNAIoXXXFestDl9YqIvkOxk7p+yV0Q9FcfhBJTUZk7tNzE
	WC0i70yaYoqUggY4eaAkV6C/o1HLsRH2DXIRObuykqJvFd5nkUBWWXFjTG42cJnF09DlGDRaf8q
	FUZ/yd9AWyYKTdTTlGSJdxn1IB+89Wreo2m4betaJ+vbUHrsm3WXrqy+n+rbu+02JFjDNVND0vs
	u0hhrqrbmuYCsZv1UiRyGgO5//ksFxn5V/gsg9NFDD7g=
X-Received: by 2002:a05:7301:6785:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389e3616deamr2890406eec.27.1796997463793;
        Fri, 11 Dec 2026 05:57:43 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:43 -0800 (PST)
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
Subject: [PATCH v2 10/17] rcutorture: Use writer wait counts in kernel stall diagnostics
Date: Fri, 11 Dec 2026 21:56:23 +0800
Message-ID: <20261211135630.1294602-11-kunwu.chan@gmail.com>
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

Use the version and completed-wait counters sampled for the console
statistics when checking for a writer stall. A burst can complete
waits between samples without advancing the version.

Require a current object in both samples. Otherwise the writer can
publish its first object during stats printing and make two idle
counter samples look like a stall. Keep the live pointer check to
suppress the diagnostic once the current object has been removed.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2:
  - Require a current object in both statistics samples before reporting
    a writer stall. This avoids a false report if the writer publishes its
    first object while statistics are being printed.
  - Drop Paul's v1 Tested-by and Reviewed-by tags because the stall
    detection condition changed.

 kernel/rcu/rcutorture.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 8b53a68865fab..9781b7164b94d 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3318,7 +3318,9 @@ rcu_torture_stats_print(void)
 	struct rcu_torture *rtcp;
 	unsigned long version;
 	unsigned long writer_gp;
-	static unsigned long rtcv_snap = ULONG_MAX;
+	static unsigned long rtcv_snap;
+	static unsigned long writer_gp_snap;
+	static bool writer_snap_valid;
 	static bool splatted;
 	struct task_struct *wtp;
 
@@ -3433,7 +3435,8 @@ rcu_torture_stats_print(void)
 
 	if (cur_ops->stats)
 		cur_ops->stats();
-	if (rtcv_snap == rcu_torture_current_version &&
+	if (writer_snap_valid && rtcp &&
+	    rtcv_snap == version && writer_gp_snap == writer_gp &&
 	    rcu_access_pointer(rcu_torture_current) &&
 	    !rcu_stall_is_suppressed() &&
 	    rcu_inkernel_boot_has_ended()) {
@@ -3456,7 +3459,9 @@ rcu_torture_stats_print(void)
 			cur_ops->gp_kthread_dbg();
 		rcu_ftrace_dump(DUMP_ALL);
 	}
-	rtcv_snap = rcu_torture_current_version;
+	rtcv_snap = version;
+	writer_gp_snap = writer_gp;
+	writer_snap_valid = rtcp != NULL;
 }
 
 /*
-- 
2.43.0

