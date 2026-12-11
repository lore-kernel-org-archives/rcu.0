Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997420;
	b=ju2qLNQul0hHDFcLIXxDrgxj3yIF4rZnTugIEvDLiejKOoitLCClF/CkskGVFd6al0nV
	 zLfIkL7LHRWidzF2BHH6igJ0ZMtc2WFsIMaIUgoj6pyV1jSg+NZIYDS3AWjho1cblxqq2
	 /jy9FXePsL2B/W+eOx9kEmP+TIjTJrZNo6mx7gqBqetLxG/C55cI86f+0nqWGoq5sM8Ko
	 EMTPORBGJXBKAlBx4wSDqHaehovhIBE0fn3Bj/vVOA+xlNLCMnlT7cInCB14nA/4mlM7E
	 9g3bCZW2+nRm8eA9rMb29+qkSZYTlNIbX/qp+ggHe+1hgAQcLMj/PEoSV8Umv2rmwnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xKg7+z4ITw2ZZLGiDBaUxbwxfRRlDFOhlKvuivypz30=;
	b=1rEkHtQcTks7TrhsLckpA28C9z25BUP1JVNNP8hiKfRI9unOaM5QuuqLn7k7p0u/w/kC
	 nxKDszVQi4HekqzGCLSCCKlmYRVfYHz/oTw1BvQm7iS3Fw9aly97EpWd9fsLegv/qq+UK
	 yri3Hijsv00tnYtlp1vXq5zVGS9tbaqCkNTHf6QjQJuHfWqCuuwizTYsNYmCWDYD1X5Kr
	 fm/2/EIzHBv1bPEbh7JcrcUMzmScbhBZKLbMmklRUgezKiYnTc+CYq/zJ2H1ILU6R2C7b
	 yoL2BXSF5g4JAcsYHfcLlmuiwk7GITCn9xOQQ+OmNyWEFyuDjoiFUyYlQ6UiCF8k5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reXN7COF;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F398606A31D
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F398606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=reXN7COF
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386ab9ab619so1369348eec.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997419; x=1797602219; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xKg7+z4ITw2ZZLGiDBaUxbwxfRRlDFOhlKvuivypz30=;
        b=reXN7COFimWQRo3yEaQ4ML8mg29nWSPD4DoHpsfcgIDzOGIdnZ7kJvjyml6/65M4gk
         wcVX0Zulxdvj/SJYM6Qv27u7b560zJbQ883H2dxdl4FdcHNFaibDtvBBUmTkjkRjsM/g
         e2wCtEXSP6p+BW8ANLdsEY3oTJD+HEvklBcRIo4e+c1UgNsWp/DDjDY1LhDU5BxQj2Zh
         Wdvk9ebo/oAzZTtlixfndue5+3kc6RihI5FFUo5/Vu0xLC+dRzFu11GTlG+A1p07+rxx
         BqFCuHnhodK6pK//KxzoeUoyXZ9b6W2974PITPkCQW66vPey02cgPcewIsMcj7ltI+DI
         AnVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997419; x=1797602219;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xKg7+z4ITw2ZZLGiDBaUxbwxfRRlDFOhlKvuivypz30=;
        b=cxDTKfEJADCdtZ46o2Opa98Sblo22Vm/xxsWS0EF/Tf7AajgdyqkoGI+gs+Q5APFAh
         +6tP4y+4ZPbZVwdjFGTyewg5HSHCwNU+D2l6/b10pLmdXVIiNrUtgU1dquAjp8suOVup
         zGHlEQsHf2Nl9RLiHf79MI1Bqk0lYDlnepLLWGgKJYb4fTGPTt8dhg9f6pZrczydlTVO
         +d14I6xUGbC8vIc0u+nYujvKOf8BdFbLMrBHDtQFYZaqvNKRt0e0Adx0XK1W65sbJCpE
         A+7Izq+xupD1OUsyQmt7spW8H1asthbmFbgLGzk6tyzuOdXiA/wlkjZPLYlTfHn8lcBN
         cd8w==
X-Forwarded-Encrypted: i=1; AL+hErFyvcjBF6i++0PJiR8dti2qhD5m0X6IOGl6rfoBCzmPztKZnYx4LhjtN7qEMLmDxbtwIoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeOnH15lRFW/WSydlTQcgBRI0N7NGRY88MYvWLuEqsibOnlF/H
	ZHElG06rGoVsA4TrGXs2GEDf9v/vALDMrZqZOLDhXBwg46esCYamZxCb
X-Gm-Gg: AZFdTZeh0G1d9xckO45MQNiNAZHQpcKQ2c1k4cOBh97rIGDe5Yb6GoOF4Cpoo+6bBG7
	v3kwoRRYdxLm2XLUiwLLdYsPnUIpgNMy+pZv5kbH23wSO9/yJUMJkZ65AhKgjAHkJ5qFiEX9FJj
	C3Vj+j4pQi2L9nK0cpM5QW15UZMpPKVZ6xyUQTeiDrCgekhwKr9QPmlXQ2DPjc8WIG6CdaGS0nK
	WnitIPiAxgQE8OQ8yVvvn6ElatZ1KXbRaS7G5tab/gs3jS1Trr+H+Lu59+4eCwWDyM1IWFu8K3p
	3ZLnvCjv40QEMQth/5ofbj/o3lSskln61842oh293JTRU/ZD1EfB000tYec7hVbSr1CT1kKheAL
	rhNmTM3XEelt7q7GIn7YPtLEto4dwoajG6rUAfo6WBvlWjNwOiOZ27Fr17l4/89LlqWK0JPfllf
	hBaRwlyfg8UnYZORY4+1O2kB3fSl45YmVTwtlPnGbziirGpRRLd57RBkiI1QdfQgZqhf+HmCnEl
	hBzARWtC1294dN8ClryI4Nh9VU6u7amOW1iVjJQ1HN7Q2AlxoWNTzBHaVw9Ork+6ctSCBJSODZK
	ZN/Hue474FcVJQ3Xmo4EQX68EY4hCVyZ6v1eTKxxx1LmtIr4E9wcNthW4/11KnH9TU9krE+T1FH
	qbT4qiYBlDgKH+xq07QkuV8PUWQ62GB0Pkt9xVBDY6X0=
X-Received: by 2002:a05:7300:6d22:b0:389:aca0:ed41 with SMTP id 5a478bee46e88-389e3612174mr2804543eec.27.1796997419208;
        Fri, 11 Dec 2026 05:56:59 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.56.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:58 -0800 (PST)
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
Subject: [PATCH v2 02/17] srcu: Let GP completion take a size-state snapshot
Date: Fri, 11 Dec 2026 21:56:15 +0800
Message-ID: <20261211135630.1294602-3-kunwu.chan@gmail.com>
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

Allow callers holding both mutexes to pass a SMALL or BIG size state.
The existing wrapper requests a size-state load during completion.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
---
 kernel/rcu/srcutree.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 1ab5a1cdc1635..16b1a6b677e13 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -974,6 +974,9 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
 			srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, cpu), delay);
 }
 
+/* GP-end sentinel, outside the size-state range. */
+#define SRCU_GP_END_CURRENT_SIZE (-1)
+
 /*
  * Note the end of an SRCU grace period.  Initiates callback invocation
  * and starts a new grace period if needed.
@@ -982,8 +985,11 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * instead prevents more than one grace period from starting while we
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
+ *
+ * SRCU_GP_END_CURRENT_SIZE reads the current size here. The fastpath
+ * samples SMALL or BIG under both mutexes to avoid allocation.
  */
-static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int ss_state)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -996,7 +1002,6 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	struct srcu_data *sdp;
 	unsigned long sgsne;
 	struct srcu_node *snp;
-	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
 	if (!is_atomic) {
@@ -1022,7 +1027,8 @@ static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* A new grace period can start at this point.  But only one. */
 
 	/* Initiate callback invocation as needed. */
-	ss_state = smp_load_acquire(&sup->srcu_size_state);
+	if (ss_state < 0)
+		ss_state = smp_load_acquire(&sup->srcu_size_state); /* Size-state publication. */
 	if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
 		srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
 					cbdelay);
@@ -1095,7 +1101,7 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	/* Prevent more than one additional grace period. */
 	if (!is_atomic)
 		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
-	__srcu_gp_end(ssp, is_atomic);
+	__srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
 }
 
 /*
-- 
2.43.0

