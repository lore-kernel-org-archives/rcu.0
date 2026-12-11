Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997453;
	b=qCArluFmNbkoWgJSeeqVqFS6sSs0myWUuABGrMJVIMxQXcmMNHu7GNBLCldVMo4XO9y6
	 vcs2i5DYy/bMZvKCP1syKjPlXLHcyo4QR2a/uE4ubOgEARDij/Zrt+ANf62T6kHfI5qA4
	 aRYerjsAt1kDYTtjn+6FGN7AZvzIixvBkIDAunhBB1ibaXwBwJQPCYMKafJPRGf1Yjc7S
	 kPMSeQxSMcr0/CTbVoK0s53XMyIKTmOsR2ASJK/HlZh6m+VHfxTgzRrYAp8G6Fr6kgIna
	 TYlgT1MSAgI3SmLNhmK0Ni5roYlDBHmlN9tgVDUAKzbbHwKNNsuBM9knsrPv6QvwIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=orBkuf8hFfmPlAV1o7wR9kHQvWHRxbeZJLAG+g71DQY=;
	b=itW5ztj0jjZeqdWY2Q2R/x1m0ywtM+IgcfPzbEUm65qTf3HT9HL9XXPGcujfozA40NMZ
	 YhsBIU/6p9yQGS0k0fg/cB/g/X6DTDsveelkg/Vh0yGn8+rRce+mgnuIKdwBwdgvYPKiU
	 VXvIGyjkCvEgBzpYYr8jW6FjENS1/FqQ6URIfyBpimeeZLFQ3rYhBEErBBr/ZmqYgvfDm
	 y/K3h0GOxQ1Z4AAtjvQt3ySWWAEFkVE2rd3hoLv2cKI8XU88bQJy7G8qGiwLv5Qo9v+0J
	 x/3wKBH2C7cccjYaDje8EaqjFphQN+ZBRsIRDuvthAO5awJTzRKI3rwucZ84cxatuDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXdmYIno;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68452606A329
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:57:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68452606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXdmYIno
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so842485eec.0
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:57:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997452; x=1797602252; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=orBkuf8hFfmPlAV1o7wR9kHQvWHRxbeZJLAG+g71DQY=;
        b=FXdmYInoQNDqxn+JXy26ClNbLd5Rx5MCk48gXq5eRKsbKaC176dg1J1bn7xz5V76Q5
         s63e8hsC03Y8WELQK8ugE1ytI+A0o7rIAvBArf7Y8nnuinvvUKRIFNXKUS9xQFgbjvKT
         J4Z8xd2gaJ0OdgpiiqPHjXEPgPKquV5Foibi0fSBwVnDwuK/guOF3VMdoKy3g/yJ7ofb
         ETHQTuF6Oc883byFxqILz05rGXiTpVmnUdFxWOkaaiDaiNGHs7rCrlXA+cQhiRQdWJi/
         fe5e9jVAeRD7jB7P5c1wQaJb/6wz3y1BKUQeLMJDzfVizWnwT2NSfwhNq+ZmE6dHSLkl
         rJHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997452; x=1797602252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=orBkuf8hFfmPlAV1o7wR9kHQvWHRxbeZJLAG+g71DQY=;
        b=cgX+z9tW6bzLQpB7WAjXoZOafR3P9J5J47Zr0tEs78ozIUg3UoiN/eRwfaEDOJSLoT
         EBWwLNlR3VQ/8JY2KmJj4AEh3Yp6iBZHg1NHglmZqO7TnlvEZtdTkqVVwwKiB8tn5MVF
         E4Dvc5lh1fdJ/cCuFhxrtVZk9jDbuJ54EPYhXAwj6yFeUbpCjEUT+zMHqX1kgmzrapcE
         Xog2ow7LsinjQh3k8gNQHjwjOFRaqmujBy2So0bQkJ69OFBsMtYyZn63qMarwNwDjxwS
         MJJQNb38w/QVxHSz430UVO4BlIPkuSHj2xmf7benLYUwP4avu9h2oesCBQKt1Q45zTmZ
         1adg==
X-Forwarded-Encrypted: i=1; AL+hErEv78icGTEfqMoe4SHurUytKyRiZcQubq5jr4C/EJoWAX/cEOxkcrhtZOIi2c8OxDCj9OY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Eb21l5Ht7pbf/Xnd0Id+PJRvMSGYC/1lsTsIZ9A3CGPfPh1b
	sq457wr8Jv3KLYG0Ge2YCbtlx6yIxeBWTNsxVTUfzDjA7i63WvtTyipgKr1lNVYm
X-Gm-Gg: AZFdTZcas0OOHlfKd+Sfn1i4QQM9vfpQ8CEsJg5e+F/YYjN8Yek3fv7oulEFnD7QB9a
	RGETf8PYdJ45TkJbqdBrUvJPpOWJLzjTUso4CJaX+Xu1jcBJCaozLaSYM/UdIP3a246/T0qPCH2
	xqFctXLCnBnzjBZVEcj7uhNa6PJ7BHeNnRBnAlfe7B0Zm+l3c/2dWpXUBHpSmm41NByD8B2ZND1
	Tm6bhdCEphSe4XR7MH+efQDjjVD0DvrRGADr7AhRe/huU5QRsrFkDk/6N9SvIgHfMe3Of5QwAph
	7wtIHQD38GX31MYfd7z1DS7ZZOjoQS9OwjujH/HOZ/UIC9yoa+x/xVfBjlF2GppyTij/U4fBHwF
	zrWyXOspffFhtxB1XtWe9hecjUS5dOQiiKiaFdXr4OSnyQlG/YNQU77ciTQWRLmpo+yjoT8+Ejc
	iUhyo6AoejMtKkEiqXDVuiHyd/5eBuD0ov4rikDKnuDMtGB36cupStPa6u2mxm/a1nwAagtxGVn
	pn0I9NgYWwgHcEvPnbjheKdDHSXN6pohF+hq8n3lf6DaLQniqMX2U7Xv1PQSI07wtXV0fC57vo0
	o9TJh4p/T5U/84WzMZamLEE1dVPq370FHuB/JaSFXKRpIE5X0dxDuLoCuiZXQeF1Q76C9APivw2
	8Nbk1vOFOsoE/nrJoWU/pcN8n17haxrjaMOaY0ej/JcBA
X-Received: by 2002:a05:7300:a283:b0:386:9f4c:e07f with SMTP id 5a478bee46e88-389e361c2bfmr3432057eec.14.1796997452458;
        Fri, 11 Dec 2026 05:57:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:32 -0800 (PST)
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
Subject: [PATCH v2 08/17] rcutorture: Emit the version with the statistics prefix
Date: Fri, 11 Dec 2026 21:56:21 +0800
Message-ID: <20261211135630.1294602-9-kunwu.chan@gmail.com>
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

The console progress parser matches the suite prefix and ver on the
same line. Emit both with one printk so that a split continuation
cannot separate them.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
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

