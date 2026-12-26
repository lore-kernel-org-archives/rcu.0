Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276462;
	b=lCPa6+j5BNaePxkQEBzPMwJ8WUqjyYMqN5Rvkijr7UipoktalignBrqiKdxatSO54+Ru
	 QnxDH1Hu26Wxz7Asl+rxybGJgmDr9TfxGkEBISfwkyWi7Tj5GobueM/rEB+YKmnPSI+A9
	 kC1AxLbuaep4s6m52SP8GWHrmEq8MBcgeeb+fEiY627dXadESMI1U1t6QgYUtiaK7Yi3K
	 vbUvxnolqvfnnaFcJV7ndDkkGA+koE2X5OFvs0eAQKTOBjR3haarwe+RaWLllcHLqRW8x
	 ron4sIAk/hJcLULnG3ocYZneujU1UnoY8CScTWcQ1lx6bSTAKi7Qg4EhFTe5fyPiK0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
	b=yAirxY2D8Vxd+9LrJIFbIIB5mPiCDU12TZ3MroJvtlepaqeILb0H8DhOdpXRMJ0G3KjE
	 aokQjjilo3ihokyvaqDtZoKlGkScr9cvQP/QSJwmRxjRe2Wj7xRer8IlrgxgLozpiFYpL
	 BY1i+hpLPkSpTmydu4UzMSlrvhF+Y4G0C0ORObxEYDrbGISrqBWyOrbvM8kfNrZMAstvd
	 OS+R5C4CszIow+O2i2J3xexsNAncbSmdpwVTNDclQbNiciD4wjzvNnjhhz9aYGzfjTJUK
	 1eArIr6pxEPB0/1kfLCS+K90g8CiA4YVfwDMHNvRIruGdwq3MW/8/jcqj9h05vsndMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH59Co6W;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B69606A320
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:14:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B69606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QH59Co6W
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f743644693so23458805ad.3
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276461; x=1798881261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
        b=QH59Co6WXnS9uEDTSjqnHomhGEy9akUns4rNP0oFLtJsBZunABA9TE8iggbMzJbWQc
         TqtVucbLMbmfXyb/a7ECDT7g4kMfUlwR6h/Qckdg67H6AKYgrycTUnaFV1SE+sKu9/8J
         wkn1CDuX50LJPz8YRCT9tx1SatzSI/YhVmXnuRzcIzVxJNDvs1eLKt2b2N6JLVMW2UBf
         DxiuDs33rK/dc791+uTpgQ8NarBXQIfLua1YmsH6mvmk3Y9EjXG1dgziQf0H9SS9uLas
         o+XH7FZDcF38NK39BlAp0oUxLMzX+ICNM6Vy/+673befc/veL9K0JpB8Wb9Ju1zJDsdI
         rItA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276461; x=1798881261;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B7Eugc0RaLU7JielnmfJMLIlK53G7tu/2aBHhnYl08M=;
        b=NrbPjcG3c3qQ5zE1I5L+cMHwWd1PrH98bJK9TKkUC6thqsxYfhrEFGPqec0gGT3CzW
         S/4nVSp6WZBReFej+VZD7hLNyhpYpvZBcmTKSNYI5BTf/ArmsXvjrE/Y71pvOoc0UfeC
         XwdjnfrXdgxk9oUjyVydkKxYksPPdvDFWJAZqCJYC3wBkq+01OXbQdaBLDgizr2i4nh0
         Xk6SPTElJQi2pAl/AnkvXNTNU4ejc2WhT5eS2TDMP+BJ4P8RW4kqqblY19p0GRRTKkWE
         18THMyvArjv32hIrBdE2lZM2OyPL5RlT+7QXb6disb25e+9TIAH9AmEFDSYNh1ghrSjd
         ncfg==
X-Forwarded-Encrypted: i=1; AL+hErEX93SefiiKNr4s0q20FcfugcK1t4k2Z4JEmNJODs+muSLjwRvWkBU5KE58aoa4Lb5QybE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhAwPVfe7h8azvV1QlQobwZerERF6m+Y+ATDe7aj7CS4IEK2Go
	8HXn28pPUjipJ1XRFrA3RVlsoJkbCNENKNT03EPEzXk7DSrVp/AvePXFTS6WhgyB2ag=
X-Gm-Gg: AZFdTZfidddP5uRSe2U7ysm5dZbMcVP1RPso5Zy7s/qRR3CsX424glO3i/JMkF/VN4H
	CjkfGeQeER8OQe+OcmfuvnUIP4X4EinLOQpgmGgujffZuJIFMjs/DFvbbbglyXuIyPvWhdqQKU0
	r6VW8/bPms0vfgoF2negpjLzPkk0lwQ8PGXrX4UKHU8Pj3Xc2SVsutFnXDvj+HZA3ANHxoV4V6r
	FZwdtmDo+D6/eODs70LLayzFxQ4B9BhPE/y2hfvDWYAcb4fytL7ORbwY2l/vab5IqCPfP6QhGMk
	VW74zWLBoDSuSgYDlRbSOOBEc2c4sLtx982UvKkL3l/fgoTK1M9edH+qoGORZRIX/Xky24Isvob
	hkYr5wVXT2R4XnPQqhQfF6lFJyUP8ZEGPeNY1xf64Hil0D4vdB0cItadUZzgvwi8B5syFmft2vh
	y6qZxf+ZnJLuJr7M1ZXFAFdi3fIGzlEjg1wvvOMiKfLZRUx34FlaqyzHJEGVHRBKXfhMh9thJNq
	uY8XQZQ2+30KyNHopTXHdJa1BF9NKx8aYw6+uu2jaMsa+9Xjgxw1Ek1jCC8IPif9mlT/+ciaSSZ
	nK9kGtQFi+zWtkr7IMFgCCu+Evaz/RXWDXKtYxtwNueOWt/g93+wdQRW69PbDMu0sYIlVflS2hD
	akvac4fctOAZl/yV9dD3+MAcWdkSrOMQgQvzG+v01hIeVnnWqDrTYy+tvI47peNUFng==
X-Received: by 2002:a17:903:284:b0:2f7:2f20:790a with SMTP id d9443c01a7336-2f7722fe7d9mr128114725ad.32.1798276460718;
        Sat, 26 Dec 2026 01:14:20 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:20 -0800 (PST)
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
Subject: [PATCH v3 01/17] srcu: Move callback mutex acquisition to the GP end wrapper
Date: Sat, 26 Dec 2026 17:13:39 +0800
Message-ID: <20261226091355.1070781-2-kunwu.chan@gmail.com>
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

Move the srcu_cb_mutex acquisition into srcu_gp_end() so callers
that already hold both mutexes can reuse the completion body.
Keep the size-state load and mutex releases in the completion body.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/srcutree.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
index 75ff54c9025e5..1ab5a1cdc1635 100644
--- a/kernel/rcu/srcutree.c
+++ b/kernel/rcu/srcutree.c
@@ -983,7 +983,7 @@ static void srcu_schedule_cbs_snp(struct srcu_struct *ssp, struct srcu_node *snp
  * are initiating callback invocation.  This allows the ->srcu_have_cbs[]
  * array to have a finite number of elements.
  */
-static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 {
 	unsigned long cbdelay = 1;
 	bool cbs;
@@ -999,9 +999,10 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	int ss_state;
 	struct srcu_usage *sup = ssp->srcu_sup;
 
-	/* Prevent more than one additional grace period. */
-	if (!is_atomic)
-		mutex_lock(&sup->srcu_cb_mutex);
+	if (!is_atomic) {
+		lockdep_assert_held(&sup->srcu_gp_mutex);
+		lockdep_assert_held(&sup->srcu_cb_mutex);
+	}
 
 	/* End the current grace period. */
 	raw_spin_lock_irqsave_rcu_node(sup, flags);
@@ -1089,6 +1090,14 @@ static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
 	}
 }
 
+static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
+{
+	/* Prevent more than one additional grace period. */
+	if (!is_atomic)
+		mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
+	__srcu_gp_end(ssp, is_atomic);
+}
+
 /*
  * Funnel-locking scheme to scalably mediate many concurrent expedited
  * grace-period requests.  This function is invoked for the first known
-- 
2.43.0
