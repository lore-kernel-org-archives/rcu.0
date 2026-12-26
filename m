Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278553;
	b=UtUgtjYnTVhqhmMsy/ay9C+VIftFx4JyepI5L9Ky1tQJcHNASX1ZzGFqpND0++3q5rA+
	 HMG0F84U09Nc+2At8KTe4IYfuOaA3c8ryNmpYHqi7BgV/6cs0uL4fVdWQNBtQa+WmNzTA
	 Ag8Qm7UDktY4WpKYmb08f+kRC37cjLfALO6QiRRe+T9JUZ2mH3KItTTzyFVHbGYhhvfK+
	 bRkgPKN6lJWgLs+2d+J8iIeHS3twmcnOGD4zLTQfWDcqYnXHU39++HfTQtviMjtnWGPEt
	 Qz8NZrl63sUojLFBMyH5NfeOeaLd6bQYXMekAFZLrX+DNewaTVP0cioI2yCwLIc3f/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
	b=TnxQ8vbpkS5P7GHZKz7u9gB+/rYvDfzykSRaipeMeiBCoWtxAx2Og0bP59MMfa0gqT37
	 3j9RjkY9ifQ7HY1zVDJwYLxfY6IN5W+0h6chf4FfXQHVtCl30DOiMAByE/BYzAcuYmJdq
	 jxp6t/xr6BNLhh8WeICTnexIAXudrWKRtiQzji1LDusPkEh1yp+ytiYl+WnhkuR/AcnLO
	 5NPHL3AXYt3Y3qPSLiQOx7EKn9TR4ULmp3bFagZveUL77Kf2mVykmEDG410iZdXU655jI
	 ch01l1SIJRe+aYcQgDq0W9RuI1BCOLicYlQ3gIlZu86chUXlb+icAD2nfYRR83cwIFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5R5XtiR;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC64606A321
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC64606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5R5XtiR
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f1d18fbb98so27021025ad.3
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:49:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278552; x=1798883352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=i5R5XtiRrcBAoIYAtJ6DAL6Bq6QtL4Yl6zlZqNIO66yVYeyVEssdNtG4LBBuRUN4iF
         PcPNzckHzbf8anQMSIDkO7ScxPqLukbltkNHYfAlfshuv5i5lyB4uH9S7mXmep6cO2Es
         TkUw4Jgxd0CB3qeeMsuXDj4d6aDThic8OCUgWFAT7R+SUdD88lUQk6baItJWrG5Toe0L
         K0P11dpoHtkn7SzDqDbfOmD3PomdRstYJI/wCfhLMWwOO22oR9qrj53g7w3s2rojwRZo
         sS7DSzyz9I5pFCn0QLigBCQ0DZdwMxBIxj0EcQgeTKPE47izi+qqHJzICwY/nnoMpgER
         JqMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278552; x=1798883352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BJzs4ITi7A4WxYLt58tHt+kuBb26zhVzQYxn4w38pOw=;
        b=Xy37UXY+3WkSRedzAPbVr2qfJl4ODxJGVSpewEt+in65zBQhwJIdRdAfb8i2rQdhRs
         AyJIhi4+vaoQbdI6GSkDoZSlj2nODnfF7RbeU3qy8v6TqHxk2tgtQs7pxL/gk1bpy23p
         oO8H7CPN9rOlItJFq55D4wWhTdR0d6LNN1612Z/jwYR88NNkl0cWARCOBZqGWC29O5ug
         8ZPh1J0DioV7FX9tyhBCKNxbZDboWT6+8qxi7ZzeqEdg4LZfWCJgVfbvnqxZPKl8mAlN
         w1+TkmoABEDsQ9R6uLPCJffKTTNLDWLbaOylpINf+Modnpt6kmNWkIvL7UJ8+JKaP+GB
         MmJQ==
X-Forwarded-Encrypted: i=1; AL+hErHk1SNozPPHildtWfD2Ji2yr0fIR7IlTurwJhISspbp0OlNM6DFp6qbUW7Uw949ksAF2NM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMchl+bDlJ3Av74BG4LSuqR3trySz5RTuJrGmLPp0RnB5lXKFP
	bnYjwb7dPEczhp7cdrRcUgo87Rt0ObY6ou8uBzCwH9nFtapYt5PKf3y+
X-Gm-Gg: AZFdTZdL9QRI7aJ2opmZZlmugiIzTCvF5ZA/wgq84O7dQ9CHWffeMc4PnmNro7fA/Fz
	UqeSrZ+BImTYZD0HiOcb/ZZc9KWCKuCenLmURKnvkxiCPPMgpkqEWFsgKTUW/qm9xeH0gJiGKXJ
	FZPk5OYVrt6WK75M2rUk9jAOx0S1mkcGprozfkyUhPNxX28GMv7sEk5jnLCQrJxBBkfzSOQf8y1
	G0wE8xxLfNAQXtKqutsk+OykwXnV8yB4oCVr8n2K+0Vfm3/0UXvDczMpehWTyWeAJSi8cd+Znbp
	um/L5XYDFD0cAH8sViQh0qeseclq+NGgsFCnid4lUJRKBB7aVGse3up8Q0WqIoTFtgdcMQMJVIV
	SLYJgJiSD9zYZFr26CHHVlxWu6FbgDFpVxxgh+RrCPccEA5PubVdPTwC3Sp90R0vo9sYtoBsAEG
	vqJX2Kugstf48+MQ3NxkGy1H8qnQA2o/N52iUjNkVbavinkt0wi1rLGu+2qKcliGfAa+6dkLyji
	mBVG5YSV7rp3jR3rpmFOtvrj5R5BUuH7A/dHu1JpzRadGqAxGWaaUkqfYp6CJeKlmQXPYvQ5i3R
	3S2G/Jtea55V5yo2iX3c1tY9E94RQuV1a7peOUJb3+4kCYCoskslqfKMfuGkq+8/P0FVdz05eM7
	TBWLvKOLFLFtvfuIx4ve142E7MQ406E6p0lfydBw5gV+8+bapq1awDx32+r9dcnHr
X-Received: by 2002:a17:903:2a85:b0:2f7:130b:3e2f with SMTP id d9443c01a7336-2f77210e1afmr120630365ad.20.1798278552241;
        Sat, 26 Dec 2026 01:49:12 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:11 -0800 (PST)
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
Subject: [PATCH v3 10/17] rcutorture: Use writer wait counts in kernel stall diagnostics
Date: Sat, 26 Dec 2026 17:47:58 +0800
Message-ID: <20261226094805.1081268-8-kunwu.chan@gmail.com>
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
