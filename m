Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997431;
	b=jy22k/0L0xIWAvOZp159g+sweifsof4yK5M3jMMojKfB/ET/ziP2SPGwT2WQ8GKJddD5
	 5qhJ10tCKB0X0Byp1oRmE4Z+wrHGcwYcSPRFfcNop3AyYVcxzSw3RQ/2+lDKoo0qij71s
	 7ZpARUWr+WRwihHlSIfEZ65gTaUyFSjLnklcNd2E/MczOtOPhNYZjGlQYJe73YX9v7h3U
	 A88L7JEPuTLtNUCC7PQey/9LvBvEE8cjHQ0/njJ6oCalyVMkvCtKPY2BWLcC0jDEL3qCE
	 OM7JO6h676AhrxQ4VBd7priFnFXc0zDfN7Rszra5Mij2DfbDPgvAfkP85VbuVeGHd2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hreu9bq/ZABhuEvhAAR1diDdzz2RLytuHOYesiki/N0=;
	b=hMuDmIflBfnj6Fv/IAvdG2kpv1vDHKkMDPXzwGdJ+bMhqep7HS8vaha+dU7nxP0+w7U/
	 /YQjKdVeJWWAkuqRLiS1cgqHtS4qEOeCj8tfbznbVYGT3tYJiRyhVg5n9HVNuHf79ZpT5
	 /kzZPH7EgqURDNBX1CipzSOUiFj27J1DIitbbFavsvQ0tE0FK1V0POghcf06n8ZRgFRuU
	 BGjiKk18Nw/LLSFIlPH+pwR5Vg4Pbjss6IYd3AAC8l64qgxPD1Fpc4q1OtFHxSkP0pXkq
	 xbl4eXZBOW8ulEyIaaPa4pzECiQyZlcdIWjgfPTptqTAU/2/IL9D7vCuH4xrLWuW8Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4Bjlh8A;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587E2606A680
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:57:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587E2606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4Bjlh8A
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso1554016c88.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997430; x=1797602230; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hreu9bq/ZABhuEvhAAR1diDdzz2RLytuHOYesiki/N0=;
        b=h4Bjlh8A3z0ODFKiBJTTfYxUUJ+qV7i66Sw4LOGtoquzEo4YZpJqg/AIzNpmIEkwwl
         Te2Dk9Z811gq+drWeKe0ipp5MzTHhxUSOA4aADMGBaMLbU7BVtnPZpvUfRT715wMN8w/
         01yrxKEHyNwXpsXsS+7BezUwvKpEsXujmk7pZF5bfjKZrAA95wcrtInBG3gmDLIfORFK
         7IqQGxYawWf34OGi+3mgAec0fdebmFD9y2NZ6CLFpXexAowe5n/v5VipwYisz/8zCaN5
         UocAcgoIiMR6BSFvlHD3I24V0su6exB/RjZ9Uz67GKWdg0EwpszIl2J2ogW9lQYmXjAs
         dL6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997430; x=1797602230;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hreu9bq/ZABhuEvhAAR1diDdzz2RLytuHOYesiki/N0=;
        b=ln1M5VgZGHpyzo0g4tdAJ4NlMhOChnNwRrRBkDi9HaA3Fz65dSw6vaHpXSpS03LSXx
         EvWcPIif/m0lnrUi4llinLBPJNUUJwBMCUMyayUWv+YETL/SIrv6aVFaJlPTtsEJ13wU
         Od/QSr3/m+J84bsYTqQy2KooVz8PxjK3abfKvpcfvvZF2EXEfltAgW77tYuB8CiXFEJW
         3V5nIT9suUoJzFOWFLn1HyVbvhV/TtafmUOndT62lOGnlaMC4DRK5VttptOZajLeMbLj
         T6x4Lw9+f/j3wtlc+UTuH4MaDRhHFyrBH8aBwPwUAb5XB8Hs4x8PKbHYHH4giQqURzZ+
         2SdQ==
X-Forwarded-Encrypted: i=1; AL+hErFmvKw0ZdkCvDvnwn04EBkDT3dRmxqP3pP8Goz1N6ZurqUrYINosSK1V8ZMn9wCBD9A9JI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuxxAQ1uRCkocGCHCnYm0b2p/xVrEbzxXDzNK4VMKxLGUeACaw
	em9VF7CvPptDGOMkMc/uKKpNBqWEN83eW7AbKENNRzEuqQ3bdsMxKqEod9JjthBJ
X-Gm-Gg: AZFdTZeNh1BEJKLstkGXwOcgEPACCxMdyHi5GtbbdflrGCfF+ukjj83d3scGME+pwUx
	+WT1xQkd4d9ueRQWnud0Nr6tc7JA4N+3kbgl9M4mdm45Aoc/rn3FEcawxUtf9EpwPnUu7zHFnsO
	lvi+x1UN9wrpVHIerobm0CsJdNTQQKqdfvpNS7BVVTAf+F8Nln5Umc2hx5Qs2HmEz6KoCqvcq4x
	LG4sUxw/NqlZt9JUKMrohiq78YTQjDcQABRSfzjblnvZfC7sY1pbD0Tk+6TED3ZerHVugRm4tsm
	PfHz2nihM7Ing5DFMy/8WSg3BXp+GeqzELn9Q4m/do+eys/U9dLiNWivThY+W9UVSG2uBFAP93u
	LIFj43d43S2qsJxVfd5r7kHTUbKL4TE2ZTAbyOyBrWc/ai4WMwWoLZvw06AV+IZReswpVJFpFU7
	lVazesHCWNUrtNOC326QEtMZNUJ53fH7IaLO6TwLpyUFHs2IPX2wwAxcDG5rAsGkMmeM/cUKd2E
	m6c3JPyz9+qlqaW7X/TSBE5kF66TjC68BRVmV+0/xSoDrZ8krslk3/qncSwwOJXYKtN4YpISq3k
	pHKWcw3CmD2apNDNsmXZvLbuXKp/nsN/Qdn0Dfve4fVGQ6172vEyv9URuKgE5Vg5fGxeLI3txxy
	p+k7FvfbQNnseDyK/joq2pJpdKyYXUDOAtWMPXdZmbDleqJJLg2TIpheK1Gc3V6hvUQ==
X-Received: by 2002:a05:7300:6d21:b0:384:b001:4350 with SMTP id 5a478bee46e88-389e364a581mr2606275eec.24.1796997430224;
        Fri, 11 Dec 2026 05:57:10 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:09 -0800 (PST)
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
Subject: [PATCH v2 04/17] srcu: Check only the boot CPU callback queue in SMALL domains
Date: Fri, 11 Dec 2026 21:56:17 +0800
Message-ID: <20261211135630.1294602-5-kunwu.chan@gmail.com>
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
index ba379545023df..5125c0b277c18 100644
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

