Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278513;
	b=X2eNnvahdQZonfij1RoazGyQK+T90vjAIFgjs+Lf1DZflGVTQ261NYJbNO9yqsflwqT4
	 u4uoMcE0leNvgypetgrFcYJrZmaLE7sXu6H7OiPGpmOLGFS3l9KVkAyMcs80JDSEruh3c
	 DSBXLA/lx6r9mi1cAjBYwP1NjZTZs8/+5M/2pxLgrSV/CDELtxNPZZtpGCRDQl1CDfIH2
	 YUnUCkV+yBg0+oYdw7c0/AReGY09841P8YJ3JYI/Wbp5zZr31Dtesfok9J6LnNlUKB32Q
	 RbS6thkETn7ky6sGigVuHLtmsq4DoE+s4YQlwW8plfxppg9f5fQr7xa6YBjzt0bGJzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
	b=nI6zeOjsQJ4LUxrbYd0al/BPX5dxCNpzMbyUWCIE4cOVjl+NzHzTazP8yIjIDgCE3ZDm
	 2vgsDqmDhQ+zR2WWW1KB8FMBi3FY0d7NUcOHfYi1wvhyKVXHoeOUDGVsSfgLOyEk79Fsi
	 aWTf6QR+Scnm7ltyJMhipKQjECixqX8+NKwReAx4dIE4/HGxNd0qQ4iK+1Qo/2BO3Hjwx
	 7EiPAB2DgbOuH6B2+KjbqJmHzr977dY41Z2pZgpnmoMmIF/BnTYA9xCNsdNMbdQy7EOcM
	 PSqq0szg40EdKJETf4sJscml8sZfFiDtcl5pn8MLkUohXkhcGZuZ9Pc4DnHKrKlysLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIC01O7L;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0BD5606A31A
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0BD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nIC01O7L
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f72cbf9d45so28067565ad.0
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:48:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278512; x=1798883312; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
        b=nIC01O7LhRfReEEADM8EMgO+U/CQlmIRZWD3XuaXw0qB64SFXaP4qIkxfSEuY6WerP
         S6JZxG2vaxCB9rwc2O5Pjegua0mrs+1H4E0xV+oJ+cfKI2/rKyrYr9MwXK7ugaDx1L3F
         5U9UJeravU0alHKnloLLv1BDFQBeUb1M7Am7HXZCiUnC6QTn3YVEtG52xPlHkbNS9ZOT
         UGX+4F/HQPZGyM9l0vEUATIpzi9CcjWobk1yes/j+O+g0FZGjiXT1ETysWglhLe0StZb
         zXquBO7TTfn60kxBAlF6LN3UVwj1efwXhcskNdQfCYWIGY05T7zlUOugQ8msO/Oxtx0D
         aspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278512; x=1798883312;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3g+zx5GXIUdu0qBto848jvC60gVVbPqvDXjJl8rl7YE=;
        b=KzH9DgrB7SBlhXMFYM7/MHMRFcNzZfztzVtEr+Xx3BC3hgNg1zIhJmgoepA+eN4inv
         5TlSGTYsRIRy6rtRrMDoZnx5+CXkRNtWK8XeFl65fhH+2lztpd0h9cnrtSWP3TJgtH0r
         fzscI4fKl2CrgR3miD6bnTweLpOgnQs5l4Nla91ByuRkx+zlX9kVCL5F/4P5pj/588nV
         +EmoOt9Y3Eyg9mhXj1YcmFO4IhcecW0l0UQSPEQ+DQKwGrCw0fVL4IvwtpzfBaaha88p
         /zDXIkN31mPo925McfoJ9EIxw5ztzaL9Czu0OUMn95klmboAiU73S8W7B+mbvOLCEK0c
         PfVg==
X-Forwarded-Encrypted: i=1; AL+hErFVVySyuUbzg1IPW9og6KdC4h3sdSkN3SLdiyybcPGw/z383I4VUE3QY0cQ4HUG2BKhH58=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2xUGMGg2MMsiWlIbzQNJxtstwUxNdIUI0i9u6GbQ2ORhp9QjH
	GmOETqTklV2Ea5kBIQ95s6nGhY+0l5XVDUszSfhXQE4dQ15jkDEyUa/u
X-Gm-Gg: AZFdTZdNwk72AtHxE40GGcQ9E2npHBZBws5mbRvHScS7Q9tnwmmQzFN+yoE/e00aoGb
	RxK6864cp8yfnsDual3yEktAQr5fOynvrOselbFMRSuYaKtrIFCSFV3l1X5VrGXw+sX8qyHk1c2
	8BxoUtquRWYjLzUzRdjeazbxESloLYM8Bqz70mv/Kfv5Io+xMotu4wimJ3GKMpFlOS/J2P2pE/o
	tO6BzHUR5cD5ORvXfSopNwYLkbM+t+VSLrecxrOaCee4+Rj6Ry1nFkRoAERrYs/wxyi4TLhWv0f
	PsNRRWpsq2kZRMfpZmJkNnRvXTCeTXe0Qstzt4X3DwO5+8V3HkD6gmQTuML1c+ggMqHWvv5C4v6
	1ss0yMZFW2KvQgvhKSTid78yvcPdjLmx2Pl+vvWeOx66AxM3JxDLlsM290pyxozJwl+/N8XNiqH
	Wtorrdz3dTN+4w9m7kQrYbp2l0eIiWTRlEHC5e6bOEWXEH4HzUxqqIO5YiLnoP9ud4NSfSKEhfF
	1VleS1oouF1UORbMa2tRliAhz8qJeZNIPpPFTg58ACab2tXBegIxKxIUes2B0P4jqAShvvOHoPU
	UDAbfbq4cak8dh0+htSKe128TXiR0Egd0hg2Nc+i9kjHcsZHpx8KR0wDJmEEaBWC9VGsBC0rl6O
	KwTNSSbckYhmvtP6QFimrRV8jkBNXFs5P21HvKsl3Bwwyecs976TJo9E6MGd2f0Tk
X-Received: by 2002:a17:903:46c3:b0:2f7:2cf5:b83 with SMTP id d9443c01a7336-2f77210e247mr102918395ad.17.1798278512275;
        Sat, 26 Dec 2026 01:48:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:31 -0800 (PST)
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
Subject: [PATCH v3 04/17] srcu: Check only the boot CPU callback queue in SMALL domains
Date: Sat, 26 Dec 2026 17:47:52 +0800
Message-ID: <20261226094805.1081268-2-kunwu.chan@gmail.com>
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

SMALL domains route callbacks through the boot CPU. Check only that
queue before attempting a caller-driven expedited GP.

In three earlier paired idle SMALL runs on 192-vCPU arm64 KVM, p50
fell from 15.25-15.26 to 14.26-14.30 us versus the all-CPU check.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index b3e479fd511b6..7421ec22cdf87 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -1741,6 +1741,7 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *
 	unsigned long cookie, delay, flags;
 	int cpu;
 	int ss_state;
+	struct srcu_data *sdp;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
@@ -1748,9 +1749,18 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct completion *
 		return false;
 
 	/* Pending callbacks are a hint to use the worker. */
-	for_each_possible_cpu(cpu)
-		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
+	if (READ_ONCE(sup->srcu_size_state) == SRCU_SIZE_SMALL) {
+		/* SMALL uses the boot CPU in srcu_gp_start_if_needed(). */
+		sdp = per_cpu_ptr(ssp->sda, get_boot_cpu_id());
+		if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
 			return false;
+	} else {
+		for_each_possible_cpu(cpu) {
+			sdp = per_cpu_ptr(ssp->sda, cpu);
+			if (rcu_segcblist_n_cbs(&sdp->srcu_cblist))
+				return false;
+		}
+	}
 
 	/* Reader hint. Ordered scans follow GP start. */
 	if (srcu_readers_active(ssp))
-- 
2.43.0
