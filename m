Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869542;
	b=XbPmICetVYwaWmAE8gx1kD+nEmJbEdVxvRVxzloBhKFFsNlUPsjD3GCn/qNT2AEW9Obu
	 KQoAzwW9HMY71Izt8U1q184e4g+ceE7AfUn2F4c5UgWJgeVCMbsBI4CbOVioNKG2moP3Z
	 GuoK5Nx5eDWNMYbsUEVQFPJnHLrMXph6h+1asAczUS6b27atT4cWXVDujRGwEfWJb/aUZ
	 o9dvXPT6IrdM2V1TlCiji+2DPvcawlmeoGeNPFy8Hx2DpzcLqvHu88gEVSGapRJNsJVJ/
	 xtSrdlp9y1L2cPgVo30kudUh3VoHG25mTCI5w/nahA7sANg6cELSkdDMP7j8sopg1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R/4mYU5EUdptqg3NCHMGeIEZEG10r/j5wVYB482sWIA=;
	b=O4EG4FLSV6CTi4kApjp18P10Dr48gzqi5USevg7NqLwLAD3qiPhpcMY0B/x6AkJHXL6b
	 TQ88pLJ1FbGti9e+6wWb85tkk9OBxKEvNLH+XtrjdzSmWLmCPUZhlHh7w6UuKEaNkopLx
	 iHsKgUueHvuCOxZtwnZSmaXEt58ZHYUEyX7InYtkLBCVqDbbt+7lv5qq3qJNDGpncPO3c
	 P0HmdzifYCkgIYx+Jjnk4GIyBGN1VwM6ODmmfiGvRBLhVgCqiAm0caTeAsFLwPPxO9Z9W
	 NzPKs4ni2CL/JiuMgvDY8sVbqfZGOh5S/oCveDhykaFEazFL0qK/6shveI1GUIDkgkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSpcHUKp;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B26B3606A338
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 16:12:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B26B3606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSpcHUKp
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso2397301a12.0
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 08:12:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869541; x=1798474341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/4mYU5EUdptqg3NCHMGeIEZEG10r/j5wVYB482sWIA=;
        b=iSpcHUKpNXkk4whTGCbb3fo1U9HYvRJdCAFClHwWLI5ztOp9nVCIdp0d41AJyKOo2i
         CyQlA+sXJIi6bQmW7gNTN8docWXAxQchI2jz0bANekaPAnVJF8AM07MxHWqAQazaYuQv
         2Jvyuy3V2HLQly5Nx6uRkq6TANDHfUoEFMwnT+lLs9wZqW3Rf1RqZ2YQ7YhWwhserRvA
         Ko/092DVIZpeRWxcvCHx3Wxnt+urUQJ/qtOI+sNw7Y8v0cVkLy7cuLJPRLwKS55TCXD7
         RgFz5Ir6lH7IZ34k++koXFFwNvRhE2a3qpJJnTt/Y2+3rA2Wk7jeKO0FMUqIbiddWTJL
         6Exg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869541; x=1798474341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R/4mYU5EUdptqg3NCHMGeIEZEG10r/j5wVYB482sWIA=;
        b=pQTD/Tp8rgJBLYZRdWnIobH5k8mdYAQrRXwY+9Nus/dc+rHuwivswc682RZHX46DeW
         vV4uv1AShk5VKav35PFqh89RU4jPUkbLmmQA52nLyPDOfwnE+NJriuq9Kzpuos0zYuB0
         80mk5td1HN+5pU2u8/OEinZ2B/ow/DYTTe01jBgQTePQgtUu30iugZtrAm1gwk4ok17O
         Q5YKW2Q9hvEaxdfP36XBRM+kFtsFX/FgfQrYycmxSDqn96S3h8PDA2CE6lLIGkRC9LM9
         BAsmKRGmpRKAnQm3GGsh4WXrFkONFc9zLNW99n328Fz21P5/d4l77PiHZ0XhATzfeoKG
         TU2Q==
X-Forwarded-Encrypted: i=1; AL+hErHDB6KC7tV2XQ2Ib2FWcQI1pRB8LbgDyUwEcct6mGR88qhHy86Mqf3U/zyMCddZc42HLcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4Hu5Z2f9mZaumgo5S3MDkgVHihdrKbGEa1HbWgo6VuiwXrrvA
	9CqjWDJCT2R/iU32efxPBvJbfT5CeY2eA3l0xc46NouSv/sJ+413AqBy
X-Gm-Gg: AZFdTZfav/ntenaWAzf0qSSg4ISWL4W4HdcAQ3pU6zq9wi6g1jxExru3MGLQY4DsAa6
	MdhQ9cr5hhzzW8OovlCaTyPGqOk1kefoIuK+p8y/ifubag23/43iDeTQCVUfs0P8m9RgZ3zoF4D
	5e6UtkMtykRanabmD/N5XuRXoG2vDgy/6cECv2ot8PhRkQQCYAFSUtBTgIZTckLUiqihduWHrNO
	43qTCIwcSVQCmbfT/yZOLVa/zYYK57v/Ji1mrq8IYEkD/FkNMd7PZuywLTb5TSXCbgKACqiesr/
	F23VDXeHsNjtl/6Q0BVKACeDiHPtAERn8xOZz4MFNiHN88K6Mopnl09b6+LyXIOLxtu5epkcwLq
	FXAw1uQgz85ZZhQxUMqhmTTVydkhwF9eEXE45SjPzGUF7lymhlp2te8+w7cV9E3akJWVw0auado
	TuzC2Y+WFrk5IBv7iynB1Cksa64WYndFvlg9XlqNhVkHMwajUVIQZSbq/WtYsVzNv6F9GaBwSFL
	5fxOmvJMGpocJiM7PWkqcil0eyKANQS3V5FjBUsBY7McTIOBAwxx9CljBbS8h0a9AkYoW9MF29j
	5DAnnXEXBfy3Srq4lW6lh/GixwbwRuMp16euo4I3pCz1Xu96js69pZMPbAvXtyDl1tu58b4RXTO
	/nVTn4RL11uEcY3nKa6K3VtACpXs5OWhdDNNdMMhQ4xuSzFZbf56BfBQOl7PNgndyYT3OfeZDxn
	vreOmuA2vM/IbdaU6cZv8I4wQ6bA5otqoRAxl9xdlp
X-Received: by 2002:a17:90b:4425:b0:3bb:b2d9:47d with SMTP id 98e67ed59e1d1-3bbb2d905d0mr28585a91.66.1797869540941;
        Mon, 21 Dec 2026 08:12:20 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:20 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 7/9] hazptr: Add a debug option to force overflow-slot acquisition
Date: Tue, 22 Dec 2026 00:11:21 +0800
Message-ID: <20261221161123.1111643-8-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

Sending hazptr_acquire() down the slow path does not guarantee
that it uses the overflow list.  Even if the inline attempt fails,
__hazptr_acquire() can still claim a free per-CPU slot.

Add CONFIG_HAZPTR_ACQUIRE_FORCE_SLOWPATH to make both attempts
fail in __hazptr_try_acquire().  This exercises overflow locking
and wildcard publication.  The option defaults to off and affects
all hazard-pointer users when enabled.

In two five-second runs with four readers, I counted 52 backup-slot
insertions with the option off and 19,954,763 with it on.  With the
option on, neither per-CPU slot attempt succeeded.

Suggested-by: Boqun Feng <boqun@kernel.org>
Link: https://lore.kernel.org/r/20261104165504.2430480-5-kunwu.chan@gmail.com
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 include/linux/hazptr.h   |  2 +-
 kernel/rcu/Kconfig.debug | 10 ++++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/include/linux/hazptr.h b/include/linux/hazptr.h
index d37792af3493..0fb086bf5548 100644
--- a/include/linux/hazptr.h
+++ b/include/linux/hazptr.h
@@ -197,7 +197,7 @@ void *__hazptr_try_acquire(struct hazptr_ctx *ctx, void * const *addr_p, struct
 {
 	void *early_addr, *addr;
 
-	if (unlikely(slot->addr))
+	if (IS_ENABLED(CONFIG_HAZPTR_ACQUIRE_FORCE_SLOWPATH) || unlikely(slot->addr))
 		return NULL;
 	early_addr = READ_ONCE(*addr_p);	/* Early load. */
 	WRITE_ONCE(slot->addr, early_addr);	/* Store B */
diff --git a/kernel/rcu/Kconfig.debug b/kernel/rcu/Kconfig.debug
index 7c3c6017b266..75335cd8d773 100644
--- a/kernel/rcu/Kconfig.debug
+++ b/kernel/rcu/Kconfig.debug
@@ -265,4 +265,14 @@ config HAZPTR_DEBUG
 
 	  Say Y here if you want to enable those assert, N otherwise.
 
+config HAZPTR_ACQUIRE_FORCE_SLOWPATH
+	bool "Force hazard-pointer acquire into the slow path"
+	depends on DEBUG_KERNEL
+	help
+	  Force hazptr_acquire() to use a backup slot in the overflow list
+	  even when a per-CPU slot is available. This exercises overflow
+	  locking and wildcard publication during directed tests.
+
+	  Say N unless testing the hazard-pointer slow path.
+
 endmenu # "RCU Debugging"
-- 
2.43.0

