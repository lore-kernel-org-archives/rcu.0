Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141996;
	b=OfI+PnPeLw1iO64TDFjz9rrnkYc99LW3Eo8Nk2s/W7t20n8kXVR1xD41Q55Z8Y0t29ia
	 Mw9Pyz8XvfxUmF12uND6e+S1hKgFWXgQ3ugI9e3aScAPRToeC/Bg1rdm5nmrsT4P3fp1i
	 aHs9iPHLcyZw8VAU4hBoB595UFt2/FwYpQZjK16idFrvgEVgSb5UrrzKExy1Vddu3gLmC
	 kfAHCHV/ghxKzf+xIlrcZ/8Njx1AxtalPHEfLhnhj2b14gelnsXZjAx6xktI+lWZIxiXi
	 jg0pIgClQU39093Xt4HYBDd3UA0ubJbeLaX1K5if0yv+yJY7Sah4GzwjaZPYjf8U46w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/oTzkDdKjk86EZs6B0Sd0wYpg/YDEHfPPwe42pLuDjQ=;
	b=vdteMw25NQE6/TfugPiuIUSqBA1Yojd9xV8iPThp2mQuzESLnIZCWC9qiGE8E9BIYoi1
	 dbK3QDg6QnIRLofBkkfvegCSyH8xIa9R3kAPF4OTq0EyLe2J2Funpre4K/NRhm7YtUm7/
	 H5zA2YS3ntVkQlsr7yPGuN0blQs1MibKlrN7FCCcj6VvT9AKJWwJ+BNFOb8QS/pwTYWAJ
	 YsYgzcFgtG6I3w98u9QdYxv6awdnJ5iRcTpxB19i0WABJ5uKyUZaHobOkZQksRbQha8ce
	 U60ZZWDOrn/x/NAhJnt3EmVSAa1lBlMPVOu8+lPYnEzhcraeUWnd+0D43luYsdX0QfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vs9THy4C;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B83CE606A6B6
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B83CE606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vs9THy4C
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so1024787eec.1
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141995; x=1796746795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/oTzkDdKjk86EZs6B0Sd0wYpg/YDEHfPPwe42pLuDjQ=;
        b=Vs9THy4CV0bag9OYNjIVaG3f0r3KM7J8zR8DNZ6Iz4N0UsaI1aOgs0Jqmr6BEcsvRC
         Frk/iGM8m7oHCVpE1mopnzXoWvdUFNkq4pDvwLsgHIjtV/FsH75FW7JovNPPnsMN/Uhi
         ZxxS/73XT2nPJYS1nti5uernfAMHrs09ghGOYIg3UsXswkWYgYPpxAwjQLZTdd70zhVc
         pWMxOZ/6eyZ0kQj9egwowSdAVRrm6K1m76UU+4jq2/5GZNC/mgZ/Bl51qC03dWo57vZx
         LosoGEpMhylhn6c8MyZXn8ujtVA+bl5iARfP9mPK4NhaY7L1i8/QZ4PyI6skN8zAzF41
         K+ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141995; x=1796746795;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/oTzkDdKjk86EZs6B0Sd0wYpg/YDEHfPPwe42pLuDjQ=;
        b=2iYkREOfj9Af1gKO/IkosQmPcDYcZIV8oR8D7EPU9VVXdgknFxoCMkIsLojYzTN9Xn
         euTHzZnmwIHkIqwW8WnAPjEeepYlNPkc3CcbprZI27TIxovhodwje/ZshFp72ypsSGJb
         cWkrlUlVerzRfD+PNxP8j1oi34E9DTyJOmfpJCBD8xmikCh0Nx/Vz8Ztfpx4mfLle6A3
         /M1R03JiyhycuEQl1vJp9hIaOIctxGmnCCmBTYyYQc79Rpnk7GBdaLBmxax6MpnYOgLt
         95feFxl7q0E1rdEjHbhz4TgvkxDVZrbBXfT3ZzVFYgZcLXWTesbRf+vNYTlzCuhGUYL9
         DgJg==
X-Forwarded-Encrypted: i=1; AL+hErEpcP7tkhyLrriJ+lH+FslM9MJHZeT4xxQQDM93Uz9EMJjDlHj40IYGzXGmq1h1VHL6KeU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bIxkd1YtGpXgjv62B6HmUV7F+K7kXzNZoa58GyC9Gm9xtUoHe
	9Dr2dBJc4G9jWYL2kXF26FPNi46a5pZ+tFsSGL1/SJr7dLohpq3MBds9
X-Gm-Gg: AZFdTZebd+C2NW8MoqnWDNI7kb+48TiKjPQeWYHZ8N7LR7JMGHl1mSQ1/eEej1fPmrK
	VGJx7ZA/i69r+vDBa38/douxDxD1AJDAevOSWKenNMKTTX3C2/tBmRuifgyaczF0i6fn09ux9Qz
	dVsHVT+k39AP0njGN8XFZJOtrFZD+nNTRpP0m4l8FzvLMGTuUHY+MTQRF04Pe9LNDkd/LUys26T
	6QrfYZ+eJ4qH3r8kz1YXc3K6l4Bxw5HPdlOfa2FCwtOzZG1DcaU4FmK85by+yibKh4Xf8HZ7DCF
	ha6M5mcBbUxf3dmbQBymAhm3CCcrbEH0UiDo7nXb/MnowS/s605ikUJ53FY2JS43gwbnDGjWqdq
	MriloG3ODeImrbIDkMWUz9A5w+uV1Vv0p9zydEpP76Rz85L5+S2k/BbDfiM4MBFkvv5LRBddzuC
	fXr9k5exFRLEd+q+bRK+HnXAMz05OC5PqpFV3NTi5nZOtU82hSeXLqONyZHbEGDbfco8lf5VK6I
	OhqfY7xiNMKopCummXZ8bi1RxAwxFy2E58xoidtTcWg4HajWcSom9bf8D6AkBQC2dh2MLNiYhPf
	Y2oksLNzFUl2Z3xbiiS2AxHZZFf+32LjGcYS+fKcQP71IAEzKqL5J7Eq2778S+RqmYG8UEnZl8t
	FsjwSHhw=
X-Received: by 2002:a05:7301:460f:b0:386:c850:1f25 with SMTP id 5a478bee46e88-386c8502211mr25178231eec.21.1796141994293;
        Tue, 01 Dec 2026 08:19:54 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:53 -0800 (PST)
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
Subject: [PATCH 11/17] rcutorture: Add consecutive expedited waits per writer iteration
Date: Wed,  2 Dec 2026 00:18:09 +0800
Message-ID: <20261201161815.1637481-12-kunwu.chan@gmail.com>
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

The writer normally delays and publishes a new object between
expedited waits. Allow multiple waits per iteration, defaulting to
one. Advance the retired-object pipeline after every wait.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 Documentation/admin-guide/kernel-parameters.txt |  5 +++++
 kernel/rcu/rcutorture.c                         | 14 ++++++++++----
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
index a49523c52c75..b30a473a35a6 100644
--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -6148,6 +6148,11 @@ Kernel parameters
 	rcutorture.gp_exp= [KNL]
 			Use expedited update-side primitives, if available.
 
+	rcutorture.gp_exp_burst= [KNL]
+			Number of consecutive synchronous expedited waits
+			per writer iteration.  Defaults to one; values below
+			one also perform one update.
+
 	rcutorture.gp_normal= [KNL]
 			Use normal (non-expedited) asynchronous
 			update-side primitives, if available.
diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 3b01c2e5bb5a..8905abe8725e 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / HZ,
 torture_param(int, gp_cond_wi_exp, 128,
 		   "Wait interval for expedited conditional grace periods, us (default 128 us)");
 torture_param(bool, gp_exp, false, "Use expedited GP wait primitives");
+torture_param(int, gp_exp_burst, 1, "Number of consecutive expedited waits (minimum 1)");
 torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP wait primitives");
 torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
 torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait primitives");
@@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
 				break;
 			case RTWS_EXP_SYNC:
 				rcu_torture_writer_state = RTWS_EXP_SYNC;
+				/* Retire the old object even at shutdown. */
 				do_rtws_sync(&rand, cur_ops->exp_sync);
 				rcu_torture_pipe_update(old_rp);
+				for (i = 1; i < gp_exp_burst && !torture_must_stop(); i++) {
+					cond_resched();
+					do_rtws_sync(&rand, cur_ops->exp_sync);
+					rcu_torture_pipe_update(NULL);
+				}
 				break;
 			case RTWS_COND_GET:
 				rcu_torture_writer_state = RTWS_COND_GET;
@@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
 static void
 rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
 {
-	pr_alert("%s" TORTURE_FLAG
-		 "--- %s: nreaders=%d nwriters=%d nfakewriters=%d "
+	pr_alert("%s%s--- %s: nreaders=%d nwriters=%d nfakewriters=%d gp_exp_burst=%d "
 		 "stat_interval=%d verbose=%d test_no_idle_hz=%d "
 		 "shuffle_interval=%d stutter=%d irqreader=%d "
 		 "fqs_duration=%d fqs_holdoff=%d fqs_stutter=%d "
@@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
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
-- 
2.43.0

