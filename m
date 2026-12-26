Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276468;
	b=NRPj1st59Xkmyc58NepBj4bd65EcGzA1K2gOmdqCZWc5+l89edw2CLwjgn8tNgySN7Sx
	 PfR/uwRT9/rIJ0XAdoPL+4H9P+bBI+aTWthq9F4/08Gi7YE19OvzVrycTMAdYBw/ObKAY
	 6lF1T9pD7AQL5AGLjYU6GsJPNqxmKm/Dvzq/CIDZ7OXDxvnFZcWmzwEY41onY8qexKEKo
	 756IfTv3rsCOBqy2EjF1G74C6JlO/rn7eeRzTp3VN/lzFvVZMAbkXLpIVPFYdiF2ZCsgf
	 cbwYzXvoGg+64B2b/q2O2c3bCCYABgSjWhdLtjzvqR6c54uV2Fd1j5RoaM2r/mXlwGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
	b=umIsVS3QHW2dv6dsaD33ZMeFC9fmFueaggNrOO7MgaCUZ0+eFpv6SNHYfkXD99sx8f9F
	 wvToSFt41SKjfIKAHphZkrCXhQk7pR/Ei0okQwatcWz/PLbekU4iayEiaqKqwALb/QhqR
	 FIrlAr+Z18ENCB4nPE0vzXCbqsAu30g07taUdZw+pcDq3MpHhfQUPzr2TbaaWxyzLUIGm
	 0aVrGOV3QtsraYQ5bIsLZCVVELasskZ9HnDhYWmvZu4pNH6B95xTaiieTpTLtzYgmcNou
	 PVFbrQASiY/qhBgR8purzr4vpNolpAlnmWSoCvU/gBV6TumDTVPKqYfY8Bvd0YnYABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlpqnTfc;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3D1606A322
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A3D1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FlpqnTfc
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f79ad9e321so20779215ad.1
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276467; x=1798881267; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
        b=FlpqnTfcyp0gdHd39Gw20wzL6lWn7Ia02LT7DWvnrQdLmQy7qO46GUZ4QeCoYYsmkS
         HZd1zktsL11LfO6+Q9HaPmCFLxPK8Q/hZpUyHcmOagwu+pcq9wc60RVInZj7YSpgLdk7
         f6LP8L8/oAgtiefne3VbER9lgCZXZNWqEINzcfnU+sots3WUp7krIH3AbPca1gkugecd
         QeVWZpPoBhqOk7mh8/1QnVLhKyB3KTQR3/RSv3obNi5k+8TOLVijTMlcI/OL/sf6Wjhh
         RgCw8iDv/TJ097h2fs1hUGFnlb80cEcPYp5VHuWGLYu6AQNruXW6VW/FPEb6nnrlc16l
         KxZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276467; x=1798881267;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xagdQRM3z77wkdY5eVe9yTc8zm/9XO7n19qyQHSC2YE=;
        b=Oc3Al89FAtnNmSXUEvUfuosuwkRL/gq0vIFQ1n1ST70C6WZLyJ+P9MfWbVHAZqUFno
         s4B040RKXUAQow7ohwcC6ihH2LJz1fKRjl2aylqSIPogRDT8MeprSK1MqwyRdygVTCD2
         2P0kxev97oGc+BckJs5Dn0uGDy4RIa6DyGUycAe0TAFPiPzVGg34ZPqdd2sBa9nNDUPo
         O8SGfYnbF+xvI6TLPDDpFISfR8TX/NL679rK98MtA5avePyei5War6j57cZZji04X+db
         jqwEmq89FVK2UdKiWkOoCTtwMBH5uw8e6E7qfjMP1cwM9RGL7pOMjjmiBaVaVfvWgCKu
         eK4w==
X-Forwarded-Encrypted: i=1; AL+hErEnagv6Dvggk3GQ4gG+rBA8UDCAfW7J9m+2eYYOm0COBOXJ4yZOh0crpj1UWoUEfErtMVU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGq8kT3CRbYpE2SBdhAVPtGeMHlyGCtMna1UAHKdxTmGMIu5Ia
	2mguDvi8EGuIja12S2Z+Z60swZGcdPswR/FYLlXFCe2Kd8ylAjTNSYQM
X-Gm-Gg: AZFdTZcxj1OY62rf6OfVXns6Z/V0TMTowxSgHueyAqYHAPh4iE8/5F4UPzZWm5dcRke
	st7xso5jqNt2yMDoXbZZtKNL7cC5A/edSUKhA7U61QrTEFs4o1XVfIvOS7RA3X3krY2bqlxa+8F
	5XuOiryfPV0N3mFRhdfiR6m8qnvZanUeeiLjFEOv/TIoQ4B/oZpjP0Wb9KkqeL2qf8ly6xDV+/s
	CY4LPlOKIM8noiyNnrJC4S6RS+USY7GbAF5J88w9+ehKc7E5t/9WRSQ10Zx5mwvK0GnuKxh2GCj
	mvry5LkiUgkKrQdZ/oR/2I1lrOJJvKRRjUB9prqoTRuHSPkVukYnR7IbWHucHM0ILU6Culu+ZIt
	ubwi2tBeFnjvRiCJs/qQDOMswZmLbllSGdu7Xojcn3sjoUmdPv9eb84WtDohAtpTIlDJ9k97tpB
	2WgHTz/S4+7ImI9UkjPkVhmwV53+sx2U0vfoaXPDAUDJZHOAmZnU0m9zejLSPQ8hiiO15u4A/qo
	m4wfxcZmbr/hBox7zP3RJiT6PGpFeyEEyK4GPRzZX+gOsgPY6zbIRgCEjw07rZ2/bIqOw8ccwzS
	9HTXq5vLT66m/PYLeuRZlCWDfriGeHoq+sh6h0EnfO41X9F2nFM5pq0AVsBSrbOKvB9YuvlwKKt
	0qP3g5TQMCxsmvyN3Ipakb5rB6YtbfwUIoeb47zKYgQcbgE8T0V/PNof0sEElsAFt8w==
X-Received: by 2002:a17:903:230f:b0:2ef:ee1b:8e50 with SMTP id d9443c01a7336-2f77210e902mr128553075ad.18.1798276467391;
        Sat, 26 Dec 2026 01:14:27 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:27 -0800 (PST)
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
Subject: [PATCH v3 02/17] srcu: Let GP completion take a size-state snapshot
Date: Sat, 26 Dec 2026 17:13:40 +0800
Message-ID: <20261226091355.1070781-3-kunwu.chan@gmail.com>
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

Allow callers holding both mutexes to pass a SMALL or BIG size state.
The existing wrapper requests a size-state load during completion.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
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
