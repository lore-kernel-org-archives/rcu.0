Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141975;
	b=TjpsSVzM4ZIgPFqd+sQ7BntcmJD+ybNs+FKDyojdltvu8bEN2/Y2v+3zIMmW/iPZz9L2
	 1Szd79Chq08oGFaqnqcsLuLXd00KQY5n0OuQEWt5TcVkZGcPQroi8V9FI3OmjLyK3FKd/
	 wLhlqC+Es8mc6D9QwcT7vvfnyoeEHR3cySSqT8yVIPn4QPVK98ZfZeH8bcTcgXpW4BHo6
	 Fn7VYRu3cwqPajGmfKnfU7Haxe+mGdUNAqh3fGcCcphDI8BqaqkJY6a+Hk9jJAAnwgIwf
	 Z0GzGBNrKwodfxD/71T9R068M5JcOd2j53xmZIOuRL9qgvPbfonZF1WXZdLTgznSaNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141975;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zfbF8XOHVEEmNbEx+zQxz2+snpXlu+NP67M3R/C4gDU=;
	b=EtJYEfvySp3o5D76MPytzZ/S1+7CXJawbrlRc/CXw1Wjo+ROzBjw9ASZx1/VqN+lRn8n
	 fOCwveVkd8IU94lFhiwYDKc33sFJYbOcXb9lS87q22uo2fZx2yH46m+abSdpByiWyX38t
	 ac0bWg02y31hDjzYvfTS5iC1q/YuaPsgtaO9KjnhUAxklsBDkASHYqG3oWWouwlG0/yLi
	 LniHfWE+nDakz3yuVOCwnr6ItsoiJgQ1mMiVRHTt8HzkoqwpLiaQ86aEsnCPz4oDG51W9
	 b64tmkgqNyuCQFoXw93Aw12Ny3Uy2f3sFgcORLDrIxg1ZsdMICcuJPApDQLMRO7YDPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mB3be0lM;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B285060A2618
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B285060A2618
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mB3be0lM
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so17973677eec.1
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141974; x=1796746774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zfbF8XOHVEEmNbEx+zQxz2+snpXlu+NP67M3R/C4gDU=;
        b=mB3be0lMU0XMDcHjpLSiwSU82+uqesHfxkwDZfqQ7/vDD4XRwOtqhDYBxdAxnJ1qoN
         aGxqwG7VYSpPxCndyxVqOjxlqQaC5CckZQ0Ln3pgm6IRjEtpMJXjJ8Pzn4i8ZcXMx+DH
         HKlp7uPqqDr30TWukh/lm0z4jFb44ejqw5uD8s6QQ/0LAU29CuR+pC6zF2+unZWfdCPh
         UKVzjjbkoZd+TmZ1zfendvngQYV9bn/vDKxmvmmXYhmJJ6hErQKUsd7ZknDyNMHwDKNN
         iH1rUQYIJAo9bZ5TWz7hiFyhuakoWrlk8F9F6qEX3zhdx5aIm6tbzGBFYFpBYQtP8ugK
         UTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141974; x=1796746774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zfbF8XOHVEEmNbEx+zQxz2+snpXlu+NP67M3R/C4gDU=;
        b=pMBNbn2vKLw/hiCafHbGoZ4OFLJAtmMjKQlD9aUPzjlC0J3XxR+MOX0+f7vkYAcJeA
         6KV8OAutyji/UjZ47Hu2N99pEqysEwnBWk1h/hgMJLtO/7tlhJTzNph5WFk3MLjcloJ6
         hJgkV7FpzU7cbNtXUqP1PDNfXCa8+JygVXj/pKhwV1JliNUn1Kqos1fz3wqg5zw2pxI5
         L3c+aF/t8m9zT42RwaOOLlFCq2xBzfjJatewMDxHqDvA8m3MJJl/XsAj5oRVQd6y3hvx
         lb76QdMdlxaSEaXYgWOmXLInqF1YzSJSS9D9fFQ3czeb7fDXuamHQAisLUnbCfJ2Plvg
         VSTw==
X-Forwarded-Encrypted: i=1; AL+hErGDH42B9viW97DloyQ74Rqpg6bkrUT15dQSrHqtJMV8WRWw7LOTC8ne0JbKk3i5oLQ8I0o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5BdA9/OUxbly6uQBEDy8Ez2utSRmkW9ZaAU8thb3GeUtyeUro
	RWjsza5pK2uZEZU/1pnd148CQBcvh+ISolEIpSUu08OEIDMm4tVI1c8r
X-Gm-Gg: AZFdTZf5VsJ3Aptf4FWJ6fEt0h2W0gyUPQUTipcIvOAKEfQ68VmudQeaM0OyiZAiw4a
	l1BCbdkBJiF+10lZJ+XooaEu9M/A52ltvFrx6r8NjNBzNnXty7Taj6pMMQESQ7PC/FSSPRCfT9j
	d4nTnzUWWi8FHufIVeRZmJDhym+siW1OgnfiEzpgzqwRX8Hf/pWvTkaQBcDfFO73XqAeo6kDQ1k
	kvfVxrSDvoxMCQJD9rbBcVr8w3EbZTi0SLKGBV5MwTL+hwbzNKajme2X0wVYAPmpQZa8V7kbQNl
	Lj8jQ+pJW2yE+2hG1XjgLJrz9CtOFPCbrgb1EGTVVoK330fXKfCH2RANQvm82beQJrKQxKnLRyC
	Adnn+Uep7jlO3zM/Oj8XuYicxzCzMVHFHRZFatxk8bDKEUZgkqisgC4oWm0w2KdYn5PjIacs3xy
	8SxUUuV6DRf9FUqapdc0b/OL+kgPOlLskadRRTGc9JC4h+ZItXWOiV1bwZq+xYCG7aDw9fAHDcS
	0OWx8Az89vX9pzis28UQ9V2pZAmGg3stAP+HNPEPsD4ObTgr3g8wP7SvyHBR7senVCx/nRl0GBe
	SZXzZ01eUrHvsmLxzfNG5PPP6BCayE2iNH1p54M2clQ4uI4iZVBTxezcai/GWhALZWSHfOJwSiX
	ITGZYXuY=
X-Received: by 2002:a05:7301:700d:b0:383:600a:4577 with SMTP id 5a478bee46e88-385702565damr39622618eec.23.1796141973282;
        Tue, 01 Dec 2026 08:19:33 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:32 -0800 (PST)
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
Subject: [PATCH 08/17] rcutorture: Emit the version with the statistics prefix
Date: Wed,  2 Dec 2026 00:18:06 +0800
Message-ID: <20261201161815.1637481-9-kunwu.chan@gmail.com>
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

The console progress parser matches the suite prefix and ver on the
same line. Emit both with one printk so that a split continuation
cannot separate them.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 67fc770abc10..397220ed7064 100644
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

