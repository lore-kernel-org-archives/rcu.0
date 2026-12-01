Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141947;
	b=lWgsIHoHXkPWwPD3x3Ehu1aTl1CZMKlSyjDKmkAO7Z8w7ZJzSm/ILtHnB8HXGesfLlbb
	 sXqzDQIq8wjPfVFY+Fy4Ld59MT+c+rK/w8B+MTMdamNx+1IYVBoslJjp0lchqab/cZCvy
	 kOdT4f6S+wVbMs/DJ8RrJfHXnc2K6TZu6lvdABqYj4k9p+e6DHX6ZyhdAWtn+GT8+APie
	 5LraHN36UdER57a6D6yDjbqe2xM3pFLp7UAscM/Dcu2nD+XsAhjrpvCihncDRVZCn4EYV
	 XwDbLZyX7VINZaGMHyfKLmPYMHc2bspSvnpmwgh5dpl/DRw2oAWoUvj0W+Bs0EAl/cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e+/XaGFKuVhtZOSzsDvbJf+gvQUFHE4SbHBgsnt/hjU=;
	b=Re+d30qFnPG1jgfAobXAhCpAgwPLPQK5TLrg2s+FTBiogp0HvJ5w7GT/6FdJORTapLzH
	 PV7R925z7OmWS+1EQI/F3pkgnVecXanw6ebhIx43T6mU3PO8gWtUH4NcyrA5j8nDEaLzQ
	 +FsUiwuLlQlMoJmoM8IbFqCAsbjFcC1jrfvZhO7+mwxf8Fjs5It73U7Y4eXkeZtVDbUz/
	 LPf7BRHnrOR/XolD0L4sFMOFtbFxoANdEP3EEkfidpjaC0ke9d45IJ/1LEr+mxLSBCZ1M
	 gkXQ6mYiX36ruoMaIVFhUqSAjW7cUuBowDIXFeoL9lTIAfyLqZ2gK/wHRuKMTCxYenQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ev5l/mk1";
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94DBF606A6A6
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94DBF606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ev5l/mk1
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3866a784546so16709125eec.0
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141947; x=1796746747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e+/XaGFKuVhtZOSzsDvbJf+gvQUFHE4SbHBgsnt/hjU=;
        b=Ev5l/mk1BZYq/t/7et9JIdJqvhaIGSXTeVbqZkpP1f37KwBMVjbmgkEzjXIQFqyGti
         Cswu+88W9ms/9vlFQe9/BDkfooLj5XEXXK9MxYLXzdzkBeXFZirin0MdY5vD0QOKryZD
         /HE3YgC5tlafzVaUdDNNqLORTILLJlWg5El6J6jsEfKHlSnVcOCYaDcda/mhevrrZNrU
         9LD8ytkE3AazXYwZ3D+D1v0mjwzQe2PAH7jta4lnJAe//Gsm19IJpnlw3D/NGs8waLeg
         OvgBVAM0+VrlTuN2CkLuGVAnqmOSTg1LgGiQIxzCvzTvj8jXmQ7jHeAXaWI4ki7YWaP0
         bJEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141947; x=1796746747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e+/XaGFKuVhtZOSzsDvbJf+gvQUFHE4SbHBgsnt/hjU=;
        b=gIKWTmivtyw44nrS2fzF0NHcsO3cvT2908ttjPOB1DV/yZMaERV8dT05A/nvPndI1l
         EJx4zMQzOdRTTCCnk51VnI5U3bfUFdvB1kSv06JQnN100GXH8lLpCIqh0QtC39J55QPi
         R4vBUkKc7dL3tK6UlV//UXSNCDAuQv3IJZr9gAsUq0zW9lzeDkU00tETgt+iSe6HT8vD
         KrzFNFGgSkP2piPTfac+1shyvF1ayyyeQbZ75WUApyaTKL52wG/vMXwpiEaLhwyapGIy
         0DU4i6djYMqssJVhsCbyU5/xAxVwrIy5anlWEYbGf7HfLqCsvIZ5wCH6eayg35N9NFXS
         TDUw==
X-Forwarded-Encrypted: i=1; AL+hErF/n5aKGCBrCyRpFdWpWeOvwU30Fxt1YUIn4fv1ASw306+hEuskcR3NFQQBisAoyrdReaw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9+K7BSh+/GK7UFDGIOyx6dEDT5ayNkc3isnKA8KxkoQdvHg9xN
	6VP/a0uEEsNlbXU+DnXEXdRdbaSAW9fHULQ033R7BX176GkPKsb22MVV
X-Gm-Gg: AZFdTZftIDXMZFckbZ86IPQHoEBZdWmrHwDY1KC51nUh6CFaE66AMryGb1Djdp2KCpA
	+LLQuNFo7rsjZjENxLgFxfF6QFqi6Y0v6gp35gEGYGEtq4Cn/24svhcFIMly/lS4vLikFW987xN
	bwicTEa8PEBC340WMnQtKRAkMcCBsbmiQKGUiWmxBb7avXLChhBMAzeurvQ/7kLZVj0u0/H89D4
	j02BC4taY6XugaBFz6sUpsskamEsQaX19VrE3vS1XLX19gbpBzxKAq8rcLbahBtDV+hLvT6Ogsy
	7lEpDCFgnpr0HELIdI3uNheyIPlnEU1lTkvUtZjlAY4DlkFAAi4honQbLbIC49gLIIT8/ehd6la
	ap0lA6TL0tcd5cV0Pq4Pu5LO7365G6BV565+Np+PQI9rqL4sjiY78pfvFCKuGtANBsY4TYNrQdF
	XhWbPsHg1L8qyxDJuPvOwgaBIaZTouznDl1ZxMcOgY4oYXPGBJ1CYNlmzVqVyjvYGxgFyQV9VJr
	R2SYi6zD2Q8D73xwBuBanF0WAiHEGfgrkIKfpMjVvTT2P67shyV0U5CMpX0VdG2ZW6gVEvoPXrw
	1Q6DsSvGZ/2h5I8Pq97suvVR+kyeh/835Gvf09OydVE48wPzbVvwYOCoyFoZu5vv/jM0JE2UXvO
	MxXYXEdNi/RWcnQH3q/pgFKbZlzRd
X-Received: by 2002:a05:693c:20c6:10b0:36a:15ee:c20e with SMTP id 5a478bee46e88-3869a150409mr33962433eec.33.1796141946166;
        Tue, 01 Dec 2026 08:19:06 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:05 -0800 (PST)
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
Subject: [PATCH 04/17] srcu: Check only the boot CPU callback queue in SMALL domains
Date: Wed,  2 Dec 2026 00:18:02 +0800
Message-ID: <20261201161815.1637481-5-kunwu.chan@gmail.com>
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

SMALL domains route callbacks through the boot CPU. Check only that
queue before attempting a caller-driven expedited GP.

In three earlier paired idle SMALL runs on 192-vCPU arm64 KVM, p50
fell from 15.25-15.26 to 14.26-14.30 us versus the all-CPU check.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index d7773825e814..1588973432cb 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -1721,6 +1721,7 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
 	unsigned long cookie, flags;
 	int cpu;
 	int ss_state;
+	struct srcu_data *sdp;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
@@ -1728,9 +1729,18 @@ static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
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

