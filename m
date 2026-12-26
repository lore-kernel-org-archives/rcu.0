Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278539;
	b=H31tqPJWq7hih3lfr9vW+Gmnrw1+IyFjW6qBNXsqacR615Q+mwqsk5D3e3MbE9+Sumg7
	 O0mw5N81HucqTeN+H3Vm61cibKY/QTQknvY+BpqC1Jk1myEaOvjHD37t9Baueu6EOeYPy
	 1x3jcb6rUtlf7KXQfJCz/9cHTSPr+f0FM/3vy+C/yV0Y3I0Eq+r/2DCIeHCuFxXfybNHb
	 u4L004qfhreY2hoOxjLfZgXyQycSmgD04FqFdvAk5Gqur+Pnd7Dkl8uOd4Wtn9fA+cq6O
	 SiReRml52/gHv51J1DgabxSTytLGJEvrED6n52gQAz/YYyTJKRy0jvrFakLQ9xEq5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
	b=oBgLPf7zGAkoOr/zaeEqYlyEARbA+T0dJpAXWFTNOdNuKjQWTTuvzsv9R9LxtJx7bSDU
	 R+KHEYsUKLshOLKKN/Ayw6EOhbrFwMqavqK2WoYEzbiMAGSTh158Q+6EFl/2FZRkvmDlD
	 B2ADxeg2o+EQ/MmLjs4C8E5jkK+Y8EXOXzv0pMXbdQ5v4kxdW5ot9Oceu42qcKGsWA2EX
	 I5SgirtcOVwI3lTvH7+NPTpd1XxeEftWBHxEzQgsno7DedvSfMT5lJHuEf9/s0NAcW9vx
	 VOyO7RM+9Goe6OF6oc2W6vRvfQ9hdWvxWP798lLaNZ7YVxBS7b8bBVXbvqilzYdcqNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="O9DG/V/q";
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8F2606A323
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:48:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8F2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9DG/V/q
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f717c964faso33509935ad.2
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:48:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278538; x=1798883338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
        b=O9DG/V/qHX9m3+kWEAop4QugXOiVjOVd4zCa72DKIFERGG6OrFnGd+s187x2UU8pxg
         7//0r3LRspCoy1L7kVe8CuwycxHZ5BbASAEatpAVeCUfmupAMDx9mryDWmdwiIHlwXv/
         novkR5ASmiaHrtoFKKI/q6jPF28tixMtMl26BTrsF3N02OhGK3S9mSl1+DN68uKJNnEm
         tz1utMLuvgcVKuqMObhBLhP90LP6xWoNt8RjljdMXOxFZ5TPzGWi4wAoI8EKZhf7rsYT
         hq7ZF9DlbB6woxeTeFjRxJi/TpwiJdYzZ9pFdvyewVvKozk97zjNDGJ8ZqZj7RWpGBwA
         U12Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278538; x=1798883338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SGxHrDBaM2VQwWx5oei71HjiidHfOhV4kiMtfnCrTM=;
        b=BMNrg6Ul3yf6AC1QPreoioBMD3cXXWZ33IYa1dlIGNi4drvQmRGPEqvgZgYBXy1Pz9
         skxhBFxxiykLjJAOx7hHSBEC9scKhFbynR9JBgCAbUs1fY01mClS+bqdcP6WstofXGJW
         bRXDvcap06ua/jQ1RpXrqmqmTSzL2coRyZsqzBozwuRBiDqgaevyUi2m1lLjP2bOzpqq
         67QtVjGNZsnrvO4qPq7vBc1r8VuLGNPwSdKuhMT20fWIngL7h1lywOGHcxvH6NcNGbV2
         02HTJ0W96i3rN4okIOhdYtKLubgh5/o/ErkubvMZ2ccqDIDC4mraKfyYilZOcQSqsUA5
         cxFg==
X-Forwarded-Encrypted: i=1; AL+hErFrMoTti+qcavdzvthMGsbdjJ1ny6MbWh0NHXpSHhXp5oPBsAvWA8wRhC1tLte98eQ4SDo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxy/cKt6sLIvi2qw6U1gWFZEQQpIV6raztnesPKIJYjYbwOzsJ
	QhL6/EwH5hQ8sLtjzRw+baZ2wGjNW8snsbiQeavNKrmLD9RtYRNEGaJ4
X-Gm-Gg: AZFdTZdvRXyAKy8pPmfR14k47QYYjMldQocSEkaiekPVVz8Z/zeWb2DfzPgA+XfF2bA
	cnMb+FKhvui61QOr9nieMdDT92cJgWYS1OYycBtYClNxPFkxQjuuGOtkSc62PAyqdaiXWmZQGc0
	wMOMnRa6KLO+ZUYW57vLeRGVpsLuGkcUvE+rrQdPt+rFo7qzqIXG06248h1YzAZTlH9LMfayMSg
	38YgQChOw+ZggFwhnvgnvphLZtY0DHWeR5kHvBFyK3hBie78NO3VQhkjRinb6zXnB5DiftCbsAW
	62HNYBT0h1GM1xzKfJNOJz87dx8guZBanhTgFM5toS9Ph4sMP/yCouZH/56HWeJMxtkgEpThXcP
	FN2w2Fr2eDAnN/0UjPvSblAsTtVg9JfiTb8GPrOjIGE/gg/MVTPwgcfeFGuHM45WzNzOA72Ux5h
	3oXjR6xny/cWEvpbiYCryFM5y/VJ/jxbS5zDa2XO/cIZ/WYuPRIkFDLou/KJH96s2AyCgoCysoY
	tsPslvIj4cf08hPTcKhRlQN3dmdoEuZt9zq19tv26YUU2z/bXqM6FHb7eVbY3z3BGkpd4gZAgry
	SdvUNABqoXQypPNFx88WLLrNNvrmUlUyxIWzmDazD+9uEilBa4ojYj65OKYHM1RPIMoZ6iUBG+L
	x6uEbjrKwSfw9USy/P2ubxcFkd1TbDmFmIkSvr36wHlaXuhPCSIiUi1q0TJnQAx77
X-Received: by 2002:a17:902:cec9:b0:2f7:2bd5:6df8 with SMTP id d9443c01a7336-2f772392652mr129864105ad.59.1798278538054;
        Sat, 26 Dec 2026 01:48:58 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:57 -0800 (PST)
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
Subject: [PATCH v3 08/17] rcutorture: Emit the version with the statistics prefix
Date: Sat, 26 Dec 2026 17:47:56 +0800
Message-ID: <20261226094805.1081268-6-kunwu.chan@gmail.com>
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

The console progress parser matches the suite prefix and ver on the
same line. Emit both with one printk so that a split continuation
cannot separate them.

Fixes: eea203fea348 ("rcu: Use pr_alert/pr_cont for printing logs")
Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Add a Fixes tag for the commit that split the statistics prefix
    from the version. No code change.

 kernel/rcu/rcutorture.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 67fc770abc102..397220ed70643 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3342,16 +3342,15 @@ rcu_torture_stats_print(void)
 			break;
 	} // Same for "j", for the readers in NMI.
 
-	pr_alert("%s%s ", torture_type, TORTURE_FLAG);
 	rtcp = rcu_access_pointer(rcu_torture_current);
-	pr_cont("rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
-		rtcp,
-		rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
-		rcu_torture_current_version,
-		list_empty(&rcu_torture_freelist),
-		atomic_read(&n_rcu_torture_alloc),
-		atomic_read(&n_rcu_torture_alloc_fail),
-		atomic_read(&n_rcu_torture_free));
+	pr_alert("%s%s rtc: %p %s: %lu tfle: %d rta: %d rtaf: %d rtf: %d ",
+		 torture_type, TORTURE_FLAG, rtcp,
+		 rtcp && !rcu_stall_is_suppressed_at_boot() ? "ver" : "VER",
+		 rcu_torture_current_version,
+		 list_empty(&rcu_torture_freelist),
+		 atomic_read(&n_rcu_torture_alloc),
+		 atomic_read(&n_rcu_torture_alloc_fail),
+		 atomic_read(&n_rcu_torture_free));
 	pr_cont("rtmbe: %d rtmbkf: %d/%d rtbe: %ld rtbke: %ld ",
 		atomic_read(&n_rcu_torture_mberror),
 		atomic_read(&n_rcu_torture_mbchk_fail), atomic_read(&n_rcu_torture_mbchk_tries),
-- 
2.43.0
