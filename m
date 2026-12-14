Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252069;
	b=i/Xyg4fYQTiw2630gM4lo+pflsBuPX3LjJuquqrUStJe9GjbVsWAWiFZByiXrxs/mW5o
	 6tXANXEcxNEmLDNn2ztWzqI6ynVE7K/7njjNjntKNbDmatnm4BZNRwE7bYN0i04+qXQOX
	 SWyYN9ypq23vLXI+asXbGDMyUYTtf4KjDEnn4c8WVFMiRLt0PVRsrVSDKDBB7yLZVDjyQ
	 Io9jR3fpOSNurVOklREoRcA0WJPSWHrcoMkFb5nFUPGvdB2njMLqpZvErAXYg99autj5/
	 pOBdq3YYSF15L/Dg5MQDJa3/CCAeHM2qNzWnZUQjz5TmTj6+pH7fs/6OpSVKsxh00/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252069;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=hTm8eLP2hZygeID2ux//VR62gKvg+Ir4FB4Q+ISIgEo=;
	b=vc7X0NS34Wmn7rdE2N1UBpPWT8vgkdR4xMH7VZn7n+YV7Fb0A3YWSRgYJP/Zor1i8sL/
	 jWLccaLCQ7iXz38s8BZaLnMG2EwPQNTK3pmpJD3aqUSa+5mySxQDz/Ca9stKpbJQOkyNm
	 a2e5Nm5icPQqpHe6TzantgY1j8neCw5uZJMk8dyy7tUUhqwk0nq+mMEvIuQxBSVIcZ14a
	 yyZXDswUTR4+g/HjqY/N0Le3myIm/nH+jty0jg0DAAj4HUso34RsnSmg+PMEU7kabCmCQ
	 NeDtIi7/xWNao9TpC0QIvmGbclK+Fj7BHWkBnzq+czaSErHUIVAxVfhWm6LI8UkzpXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oeAJdhI0;
	arc=none smtp.remote-ip=95.215.58.40
Received: from mta1.migadu.com (out-40.mta1.migadu.com [95.215.58.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163A5606A31D
	for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 12:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oeAJdhI0
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=EbHgEp5zhARlhMehECtCpnDLcxBBS+5qPhsudePE+HE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797252067; v=1; x=1797856867;
 b=oeAJdhI01xikwrJz1Gh54OfQQDadEpsnHsinjTBdWAhuHN1rCa5YZh24YcY6RgE2el/1rkem
 Lv3XCozh5AOV3H95lG1PXITQsMBgszq//DPuTP/RidFZDK99YGXNf32zc7XoZF8MRgwQIZhXuTV
 WeYTAemYyVZxJwaqv0aWBwyg=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 132a9f0f2133074b;
	Mon, 14 Dec 2026 12:41:03 +0000
X-Mizu-Trace-ID: 132a9f0f2133074b
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Date: Mon, 14 Dec 2026 07:40:43 -0500
Subject: [PATCH 1/2] rcu/sync: Add rcu_sync_enter_nowait()
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-feat-freeze-gp-v1-1-8d918c36ad7f@linux.dev>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
In-Reply-To: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
To: "Paul E. McKenney" <paulmck@kernel.org>, 
 Frederic Weisbecker <frederic@kernel.org>, 
 Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
 Joel Fernandes <joelagnelf@nvidia.com>, 
 Josh Triplett <josh@joshtriplett.org>, Boqun Feng <boqun@kernel.org>, 
 Uladzislau Rezki <urezki@gmail.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
 Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: rcu@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Qiliang Yuan <qiliang.yuan@linux.dev>
X-Mailer: b4 0.13.0

rcu_sync_enter() forces readers onto their slow path and waits for a
grace period with synchronize_rcu(), so that every reader has observed
the change by the time it returns. freeze_super() enters the rcu_sync of
each of the three sb_writers levels this way, one after another.

These grace periods are independent, but there is no way to start one
without waiting for it, so a caller that needs several rcu_sync
structures entered waits for their grace periods back to back.

Add rcu_sync_enter_nowait(), which makes the same state transition as
rcu_sync_enter() but queues the grace period with call_rcu_hurry() and
returns. A later rcu_sync_enter() on the same structure waits for that
grace period, or returns at once if it has already elapsed. The caller
drops the extra reference with rcu_sync_exit().

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
 include/linux/rcu_sync.h |  1 +
 kernel/rcu/sync.c        | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)

diff --git a/include/linux/rcu_sync.h b/include/linux/rcu_sync.h
index 3860dbb9107a2..110442a03b561 100644
--- a/include/linux/rcu_sync.h
+++ b/include/linux/rcu_sync.h
@@ -38,6 +38,7 @@ static inline bool rcu_sync_is_idle(struct rcu_sync *rsp)
 
 extern void rcu_sync_init(struct rcu_sync *);
 extern void rcu_sync_enter(struct rcu_sync *);
+void rcu_sync_enter_nowait(struct rcu_sync *rsp);
 extern void rcu_sync_exit(struct rcu_sync *);
 extern void rcu_sync_dtor(struct rcu_sync *);
 
diff --git a/kernel/rcu/sync.c b/kernel/rcu/sync.c
index da60a9947c005..7bae8e40af3cf 100644
--- a/kernel/rcu/sync.c
+++ b/kernel/rcu/sync.c
@@ -87,6 +87,26 @@ static void rcu_sync_func(struct rcu_head *rhp)
 	spin_unlock_irqrestore(&rsp->rss_lock, flags);
 }
 
+/**
+ * rcu_sync_enter_nowait() - Start forcing readers onto slowpath
+ * @rsp: Pointer to rcu_sync structure to use for synchronization
+ *
+ * Like rcu_sync_enter(), but start the grace period in the background
+ * instead of waiting for it, so that a later rcu_sync_enter() finds it
+ * already elapsed or in flight. Pair with rcu_sync_exit().
+ */
+void rcu_sync_enter_nowait(struct rcu_sync *rsp)
+{
+	spin_lock_irq(&rsp->rss_lock);
+	if (rsp->gp_state == GP_IDLE) {
+		WRITE_ONCE(rsp->gp_state, GP_ENTER);
+		WARN_ON_ONCE(rsp->gp_count);
+		rcu_sync_call(rsp);
+	}
+	rsp->gp_count++;
+	spin_unlock_irq(&rsp->rss_lock);
+}
+
 /**
  * rcu_sync_enter() - Force readers onto slowpath
  * @rsp: Pointer to rcu_sync structure to use for synchronization

-- 
2.43.0

