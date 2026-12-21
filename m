Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869523;
	b=PKWZM9S3rUc8FZkyJEF+mjzvvPF/181hl+cMRznzanW1If3WWlJFQDlbb/eg1mSAeHJ1
	 hWQccPisajwDmg87RUgX8otzQQxhteqBhptFlpsqmtvgU0MICH6CQ0FJt4CIHcpdsJGHo
	 oZKDTrV0Nd9UyNvkwdDqxaeGXfSEa+eTIwS3d+I+lY9BW2ZYL2Zt1pcfXmyToKTdIhP51
	 BDFKxsIVyXdeQlIz5/CHsGy8RvyQU74DI8CfXmjDdNVVqz/6CQwb6MmJmz65fifnIUNIc
	 2nSHbKUKLnpI0xZNOiO2v9i0BycA3bsKaj/O6x2BOowtkbfBcTDc0smxY8bXGyzIGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AbDcMUZojgA0vl9+Un2BkrdlUAVnWVlpSn8/chi/Bf8=;
	b=i+UHDN2DU+e+YhJwuFZ+nYXtURaQpysy5AgMzP5NtpTr5qjYbZybPWVroPgNbcbDqC7F
	 gArau4lruUIdlOdtslEryeU2nfeuv2/l5yzy9myOCK6FarA5X0A4SmzknPAhW2xlfSSyL
	 LIPDuO332Jc+DeYKIMHvR0Lp9vCCPxLoFprydXw3fFAm5l0WMFgC1w+D/2zy4xI9Xy3YT
	 GdiBD+mRtE05qbKW5VGl11IwCpqC0KJfGIQpZLJjnzex3LtVcw5FeXwcn/zCiXoFP0l4c
	 VqFkMY3r+urnysgXjsTLsBB50w2lPic8Z2hYtf9RRStow9gSGDJKKF0q588FdiW6/YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jc1dGMiv;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2598606A31A
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 16:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2598606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jc1dGMiv
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f156ce1844so2279684b3a.1
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 08:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869522; x=1798474322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AbDcMUZojgA0vl9+Un2BkrdlUAVnWVlpSn8/chi/Bf8=;
        b=Jc1dGMivWoRhTwvGPH6t+nn7YtLnRePpJ+bclMGSrly9ddL0+9QheyVNqpQSCn3vtI
         bWHKS3dWuuKVDJJLb/8gG9N87aHQfkhPhhbGCiKN+kdRDLADyz4FXhLXN98mwGOlzJxk
         ETkEfqs3f1rZrXffbO1Ws6UxY5GyjjHZK5lh1JF1assOErbCk+bIK/7VSSYXoSkZF6Ru
         V9elS5waH8qx8U6cG8fjBPMs1urtdZVkZUeDWZvCsX75THqWxvAWbOBdHwUfM9lKd1fE
         k7TeN7TtqZ6/VOEPVqs1738KC4J5UrUz7a0X49oxM/7qSYS0YpZphpcpkcAgw6ZXoVO9
         iK/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869522; x=1798474322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AbDcMUZojgA0vl9+Un2BkrdlUAVnWVlpSn8/chi/Bf8=;
        b=t/ptZo1ob//4ciFYmAtBRYKxAog7FkX93QDimXKJSewSoF5jV9TVAKVgbChAuzmBZq
         UscPJ5wIBzfjCI9x/O2j5YoWnd1xW7bYdxiaZf8soBppH4WCXxGE8plawI8y9eL7thC0
         z4xpVLUclmUtOpP5k4QzrwMK50zZCUrMFddItW3d7chZzKN5ObRiLYqfHIwitsQduD/v
         vaKqpvpKHf9ttY82IxHxj8qmiAccMJZmXhm49PAUw1peTbc/gs0dcCmQVxKipCWon5zr
         BhYr28MAkb8N3X/xn4Z4wTLfkkEK+JdLJRTulJoL/eAQf9y8OF0SByv1zTJpx6EHgLnJ
         8bjA==
X-Forwarded-Encrypted: i=1; AL+hErF+L+/GLPqcFT2SsuQho44gNrX+I5jLo+stBDBkF6EpMrJNunPbb1+eKg/b/GntH2iLRFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE47WX0C7h3DBGyTZgsteV2V50EK/R2O3JcIIRpISkmvxf7DHVb
	dmvnG/GCTuTnXXTUCq5JrS4jArReEF5aYxBYJTrt2F7RwnWRTrjc5Oqt
X-Gm-Gg: AZFdTZf/FuXWQUe38Pb/y6UgtA2lSkmnJC7uXvBHyNsiUEdDnaz7fClJwrY38HNP8jU
	s2Rjyz3yOs+Ri3R3dzhcj9TeA1IhgfggXXMEIW6bR6r36QgxF/n8+3DehUWI2E52C0uATIhzVJW
	zAsiGGnOq6ICzvX3jKCCwExRrbdhJUl/nq4E2xPjN4Bpckjgv6lJveKZOg085pk3s+03hWmRvsE
	0jO+8flFqL+L4NzdRbhmeAJaLRHBRxjJnrD6UmnYcCeUIN9CZ3WlrTE+oJSJ+BsmBDW1zo+0Su4
	5biZn/2/zVVH2rI1sO6jWF8qhNmh12DI26n+OxpJTVrqYbIAnUk48DPI+HTrmQK3oUhzKmNsbfD
	EgN7iE9eDGcAzRlMo5xpEniyOLJaxBDSYhoFcqV5NG3+d1fqWph/kke5Se8RxvsV2xGRZ0gIRRX
	l+musyzHAUvoFrKo7uLQoaK+ZzSWr+qdbkVDmn25mCp6vUdhiMN4iuuGSgLkgTX5ULsQdAAnxht
	+rqR818vtzpLBPUmjswGcjU6O7D6HRvJJtktXPu9MQ/NwJhwvDa1BBuqkb9StMp9qsVqsQwoM/6
	vzqRJTdNY7RO9VQ5rXwg+Y7amc2lq29LUU9jYwVj8mASOajQzDXsrNYrYaFm1zvYYqjgTDc0/mf
	LFEVH5RUPeA1jia4QacCodDl5aQ+/FLZty27a7P2bo2DKHARa2IyaE9DWuavHMPW9zEYXltCKDo
	+mtFRMRnr1Um7+ERuIXg82pyxx0HEyrrfPu7WlyiE7
X-Received: by 2002:a05:6a00:893:b0:8f2:283c:92db with SMTP id d2e1a72fcca58-8f2462638a0mr5253825b3a.59.1797869521940;
        Mon, 21 Dec 2026 08:12:01 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:12:01 -0800 (PST)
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
Subject: [PATCH v2 4/9] hazptrtorture: Stop the statistics thread before the writer
Date: Tue, 22 Dec 2026 00:11:18 +0800
Message-ID: <20261221161123.1111643-5-kunwu.chan@gmail.com>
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

The statistics thread uses writer_task for stall diagnostics
without taking a task reference.  Stopping the writer first can
free its task_struct while the statistics thread is using it.

Stop the statistics thread first.  Skip the periodic sample if
shutdown wakes the thread early, as a short interval can look
like a writer stall.  Keep the final sample in cleanup after the
writer and readers have stopped.

Fixes: 7fe384584d73 ("torture: Add a hazptrtorture.c torture test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index 0e24a6dd2d51..09d2910512f9 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -732,6 +732,9 @@ hazptr_torture_stats(void *arg)
 	VERBOSE_TOROUT_STRING("hazptr_torture_stats task started");
 	do {
 		schedule_timeout_interruptible(stat_interval * HZ);
+		/* A shutdown wake can cut the sampling interval short. */
+		if (torture_must_stop())
+			break;
 		hazptr_torture_stats_print();
 		torture_shutdown_absorb("hazptr_torture_stats");
 	} while (!torture_must_stop());
@@ -804,6 +807,8 @@ hazptr_torture_cleanup(void)
 
 	torture_stop_kthread(hazptr_torture_do_pending, do_pending_task);
 	torture_stop_kthread(hazptr_torture_preempt, preempt_task);
+	/* The stats task uses writer_task for stall diagnostics. */
+	torture_stop_kthread(hazptr_torture_stats, stats_task);
 	torture_stop_kthread(hazptr_torture_writer, writer_task);
 
 	if (reader_tasks) {
@@ -814,8 +819,6 @@ hazptr_torture_cleanup(void)
 		reader_tasks = NULL;
 	}
 
-	torture_stop_kthread(hazptr_torture_stats, stats_task);
-
 	/* Do torture-type-specific cleanup operations.  */
 	if (cur_ops->cleanup != NULL)
 		cur_ops->cleanup();
-- 
2.43.0

