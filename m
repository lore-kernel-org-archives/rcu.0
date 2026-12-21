Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869516;
	b=p+8EjyMR4w7FsvUPtqtxOhY5/9hq+8D7/DSY3AkBhKktWxlAHxcD6NZN3IqwnfhpSRzK
	 3WxOBFdGVqsAi7nrClR4sAyGQ01w9ffifsesMqY0gEEC8rWVVX5eyqaCi6s0l/LugA2D3
	 e7/63QQRfTxjCTtUNjE75uY47/BcQx2rFnbBuiMZD+/UYiAvGtMzUr13qBnfehgRstfJJ
	 vVMzhf+IYR2XQjbvnO5ZU4+l2QHMUaDmjHVb1ifHCcpInrK8X3TOK1ULiAgHTSCI6s3Bb
	 pRRQXBj9emdnvqlTKqJvVX+VLc17WPV3br8bySoSAttYddHb5U2uGvt6jxcoOJyde2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NYjRc311tc6z+MMB1kdxIRlcJRGREq2n2+BR0fQyYxg=;
	b=oC+1qRzU1fnhTNXcuWtu0rG4MzoCj6G9yuYTe9osTvutSyJvse2RGEevmJiAi45MXCOh
	 1KalYDHvQytIGzhp0Z3cJ0yafQBa42xtJJ2wwv+c4Ow/TGl1lfViQgJOBaYvJaodoviaQ
	 F0aFc39zRfQ7qti9VyuDKPcYUD52y68177JKo8E4tzTRerxKw7xmuXeSaCfu8jQHWmL3P
	 qbEFQXw3Nds7r4GThdNJURHwDbAzyMB2wYE2ZZKzhDzgt/Yhdd1KtaHuq2caHg9Hp/C6p
	 5vQTuw1WLD85a9xDVoR8gLwtK9QaLlx6kSFEsx23Z9tulmREjwpwyWwTmlu6mF3kk3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulGE8qdf;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6083606A333
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 16:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6083606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulGE8qdf
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bb73499772so825576a91.0
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 08:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869515; x=1798474315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYjRc311tc6z+MMB1kdxIRlcJRGREq2n2+BR0fQyYxg=;
        b=ulGE8qdfpqshfyQt8VPJWdYMWVbR6KZncpABlkiQTMNymjbzLgcFXGfv6PY1qMCA9w
         hCwWPqv6vmQnbWiEytE+OPtFtwDZd+92p6snd336zDHqGpc7av/uSvyzme8KBMxF57Gy
         NBrPpWa3yjPh5vGHafMmc1rw6ZeUguNwOAOgpBS+FyNO1PIrcJVx+nfsWKr8l32xUIsP
         DT5u9SdUWF2/RDsgZVUhkA8ki+uMoCNyoct/xHaDRJxcizosd8zyVs8yiSPqjxjDnW+Y
         hHlHzjP0BpwKgJAFAp9w+wpkQepHaUAnPeE1Wvr712tL9fCxfZjbwlZl7kZGO2C5VCcV
         hdMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869515; x=1798474315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NYjRc311tc6z+MMB1kdxIRlcJRGREq2n2+BR0fQyYxg=;
        b=UNs7svTEaoZeIXdbMvCoiA3lOFkUn1XmyQpQLBUcWPuWFAud2q2FVOkm+e9xNaAYJr
         UOMB3yXYSt2NUqVb4T5a9W5tnu/XIngqjmqHQgiPOu6r6/MLkzagC9HuygkE8PuK/jzQ
         /N7lWOAGpAnhdm76RF1j1gGP2V/Vxx6RHjKvmndzFB3feOFU36BzjgWi20xYoXh7wYfm
         KIcFsl8P3DHmuboIi9RsywOAYDGcWdJfSmOtHKSlNzer+deBxzKtL3wRdbSejpod1KuZ
         Ryr17v81EBXhX/ZAWeH0WCkLkY6ErV69An9UcFLUnVpsMaHiFg6EcQel/DfjrvRPbVdG
         8JZQ==
X-Forwarded-Encrypted: i=1; AL+hErFYRq8winwFFBVjCDZSEi1ovAU4U8Clq2rMscE19/GhpHKR+843+kpL0+k4tkc1tLcDK6Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0WPKiWTiKWA3UAVLwjTaGTkjZRTFNCI7fg6ksPl3ewVZyxvlB
	fNng7xnhlb1htLFLNxT9MSOsEDi/6NPNic+h0I7GLoPMAQoPVWuc/R3n
X-Gm-Gg: AZFdTZcCMyben1U5G7UnnMk6WupScnnsj0P04S5aWkeWADNXVt2US9QQxTU47dI1vLG
	cHlPr4O7QlkWJvqpVzA19H5B7wh2FsFvl2hNQEtey/puKI9MbD4UCbqylUfsgMTBrUqafW1Ey17
	MNL6qnPxwbw/KcN+c+OwPLWyHPjJOBISTkCAlx9tXYHHLvYYPyDcKv90z8kxPQCVUwvXVCLvTSv
	66pD/xDv7W4uAUJ2WDdrL116PvgfnKYJj+MTOn29voMkOt6tMJnmcXKi9VCd3zZzkw51h7rZk0m
	12Lrud/rtWMKcyQ48LxvtIDZmP/zIrkqLS9F4d0G1B5QP2z4hBhxnE5/3qaRIn2TWMLhxdQJGem
	CLETDmZVYL55ZT3Ph8ceXFvRl3EZpTmhaY3Qou4Uw4LZ1pbJbaAPTu6LKdLgscVGHqj2r8EQw3D
	67z1FMBynWv6BdsqfYONY4tPZLphG6e1dviets/NJ2cmfefVREssRuwvsK4KFbVG9Ren6zFREta
	rvgYngXfyUJ/f3rU3hyiESJcHUXFlassVwj9+Cxh2dGP0htiQbqF8dL/3f9q+6TGblsJsAy+UlY
	71wtRE6krLVwbjDnEJUvBYAKy0cLSiaaYQDnPyZJP6ntbuktQF4FvBoL6zhiC6O1JSmVNVH7gmy
	bdYhWjHIhgDiv5X+uiMWzLRg8tIVxSqP4JCne2grANZ93gGV+5o45VrCg5oa3DBbto1DbdBrT/Q
	C7Gpm2E3S1A2YFW9gso7WGpBZJu3Y3Tx4MXgPkrR/U+A==
X-Received: by 2002:a17:90b:2d84:b0:3b9:5a39:fd2b with SMTP id 98e67ed59e1d1-3b9b34b854amr5590229a91.9.1797869514854;
        Mon, 21 Dec 2026 08:11:54 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:11:54 -0800 (PST)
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
Subject: [PATCH v2 3/9] hazptrtorture: Free the reader's private context on exit
Date: Tue, 22 Dec 2026 00:11:17 +0800
Message-ID: <20261221161123.1111643-4-kunwu.chan@gmail.com>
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

In heap mode a reader reuses its context until it defers a
release.  At that point it puts the context on the pending list
and clears hppp.  Draining the list frees those contexts, but
misses the one the reader may still hold when it exits.

Free that last context on exit.  Skip the on-stack case.

With four readers and defer_modulus=0, I counted four allocations
and no frees before this change.  All four were freed afterwards.

Fixes: 8e1c104e58cc ("hazptrtorture: Defer release of hazard pointers")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index 46cf74c891d0..0e24a6dd2d51 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -558,6 +558,8 @@ static int hazptr_torture_reader(void *arg)
 	// readers exit their for_each_possible_cpu() loops.
 	for_each_possible_cpu(cpu)
 		hazptr_torture_do_one_pending(cpu, &rand);
+	if (!cur_ops->onstack_ctx)
+		kfree(hppp);
 	torture_kthread_stopping("hazptr_torture_reader");
 	return 0;
 }
-- 
2.43.0

