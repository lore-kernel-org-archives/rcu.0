Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142036;
	b=oYYhBd2rxOXPyUKWThxO44FfMrTYdGNGLRKe1cVaIMIMsGvsYMmPlTcamcxjvS9sKYaY
	 geQwkYJZYz4PDdXmsA45sqtlPvDyWfuBdsLX27e56ulT28YA/Ok4myHvUZMj8t+LSu8Ib
	 9CAeM9GhyzPyOHEM6Hgxa53pMowcni+CnwLoy5OGVab44iJCv3j96lec+YevHVSHFHOEn
	 rok552nfuwyp0EIib9ByMHhaRMo49iwd1ICNwfhGm02E7hx8WQdVtug+5009gL525kYbf
	 YCsdiYpGWq4cd//vRH1Lr/t/kdwxsrRtVyT2pCCFF9HuKpzmDR4cGA2omcgXt9N4dgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142036;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v/2FXzQans2aBmyp+WY1CGmqNHUS26rhZmTJHWLfIhE=;
	b=uXrPWXuYCjImUEmoScCPfQuPA3AHWr/X0Bg3fVfKxT6BiEPHZbKxFPxFfjFRr4kcY+hq
	 Qt8qveGdhZhfjdtb6zI1CZVCZa00vfA7W6kOjuDXEkMMPbWR+Nd1qOkm/KQP2Uj4DMVY/
	 i6Bh8K/cZyoL6Xk43oE6Po0VOukDXsMs9Ce9c+gUIXtBKJ82PkuBxW0S1aXHSm8ADLQWa
	 B9iWstlnZEsd8nzBCdb6Bdyn6glPGI3smAzGT8A9FyP6lp8JaWcT0ADCATI5Z5N+EmUcX
	 MxNd8LpRNbJuuGNYcon8OeE8Ax9vdlFGPTsJR4Uj2fhitJXHkkz4d5h7v0rowZPWn5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdWe79bc;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC5F606A6AC
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:20:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BC5F606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdWe79bc
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so22418364eec.1
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142036; x=1796746836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/2FXzQans2aBmyp+WY1CGmqNHUS26rhZmTJHWLfIhE=;
        b=VdWe79bcyqaQRdSjmEy07mj0jNGPV1vNwE1qfT43nSdj9bFZzLHkF/Cef5c8VLx5CD
         O121rmKff9J5m7dT92yDosKpzjkCW1+0Mfv9CT9UggHAfeLP6JnFuBTcDwSCQCXFnlCu
         plJ0WL9Dij8MaTms7iA21dKTKyKt4cuV8CiP2kLH+OkLS0ZgYEaxWk6EaxUeqwc3MlwI
         7tDSTeZyMxspdfAeymJ0tWoJ8w9iJNj/pEjwXWu9s21BqNLGvZjpjJe9ausAWxaHCuRA
         8BYbJV79d91SGAHSSd5ppekl6Gk+I7kTGhBVFZvXVFTQ9eCGP4AF9TA87CJwW5bcBPXM
         v0Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142036; x=1796746836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v/2FXzQans2aBmyp+WY1CGmqNHUS26rhZmTJHWLfIhE=;
        b=mkNagbQAKLxkH8764iP2p12z2+Zx1LgWMhywgvMzd9Z89fEJj0T/ezZUBHEewbOxnb
         2gaaCTPkAtzXk9xKyY9xu1b6I84JG76GydW9Gd8z/8n2BBeaGDMpM2qtL6XGLKFXRPdE
         iBniCP39lhGrqdB/anHMKS4D7urPTLiQTk8PLVsetp3g7fbUiFGVKUWlebXmpcR5UxRl
         6/kHwSp6G/ocaoU19LBSSZrA9ozn7AWUGnXHftq692dnqLtxbo66Hmk5g83d/PJ/ObtJ
         gEFJomqhUeEySZos/y1i/6qWIGU1bzxEVAdgkm6l2nHf0jqRf2HKGHtZc9mLYJoHugxZ
         2FTA==
X-Forwarded-Encrypted: i=1; AL+hErFdcYItl/HJkwKNuRAWgDEKoaGrV9rR9mBWhKsoi02lo2QIkRn+O6Y6m094JXDLlmBg8lw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8I8zCu+N6ftnB8aZG44NLyYWfNy+YMWCyTk7alQyIhMgVUtlFT
	1MClU0wo2z5MGTbImA9Gdgvm0jOQqzlTdbcndbF5A5SzDP4SRHm7mckM
X-Gm-Gg: AZFdTZdeUyiydJ5puk+6Ih43qjyPVGJ6kvvY1ocDt6damsfgbkpmbD0TQUFsZjo9ztf
	RyCNuG2rVfglAU2hT7yoGRRiObekN7aQZHD0NvUBmxtmPHwtCa/pR4OCgGwJms0Jf4S02XN/45X
	8DjfU1AKR+sak6Akpy0jjQ+xEncYw5NEQXR5iixGQQpcsqnVul5IMisTHGdLJ4eLQ4vAurMRgwC
	CnQqpdW/a6753X9uc51Q31ooyoNwkaSfTU0kraGKXzI/mI9/dKFM8lWAD0S5FlrEVRRTU6FmNBi
	MptCu9hS+9tlSjoQRTqivxyiAtkyTvivWxifblnVuk1IJFwR58qCpZ2jkE4w1Q0LLmDa0ofvffV
	1i+nGebYHg9efYjlB6jqDKwcEndTi/ZkWCicVpfKwtWhTWElrWsvU7REQ7J/05p892AB03fJ4bu
	IsBU1IhvCWYnarnbrJD8zlDqVTxzj9pKIh7uG8BjpBJGq5SUEpcOI1s/dpwuP7mGFrVyOiv3bME
	bpAvJMv38F8i/CrUSyeX/dQk+GW9/cVHAc3TRNcfR2XfcokO7cT3gkOziOT65uRGAjkNcRDtaEP
	vbiEneojUJTSND9nmFua9ShKV6RDNMtbG/uTwxPiDmvlvtmiNKB1fPqnXhbHdmD2j4vfIsdjSyj
	1Y+jdAtDXtYE+ZbKacqrkiLyEvcAY
X-Received: by 2002:a05:693c:69dc:b0:386:aff0:6109 with SMTP id 5a478bee46e88-386aff061f8mr28209086eec.2.1796142035146;
        Tue, 01 Dec 2026 08:20:35 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:34 -0800 (PST)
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
Subject: [PATCH 17/17] rcutorture: Document directed SRCU NMI tests
Date: Wed,  2 Dec 2026 00:18:15 +0800
Message-ID: <20261201161815.1637481-18-kunwu.chan@gmail.com>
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

Describe the idle and loaded workloads and reader-flavor matrix.
Explain how to read ver and wgps in a burst. Note that irqsave
readers require task context and are not exercised from NMI.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 Documentation/RCU/torture.rst | 49 +++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index d6fcc900ccab..791774698440 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -349,6 +349,55 @@ console log for close-call analysis.
 Observe fastpath hits separately.  To check autonomous callback
 progress, observe completion before the cleanup barrier.
 
+For a synchronous expedited update, ``rcutorture.gp_exp_burst=N`` is
+the per-iteration limit of waits when the writer selects the
+synchronous expedited operation.  ``ver`` counts completed update
+iterations and ``wgps`` counts completed synchronous waits.  Choose a
+statistics interval that accommodates stutter and slow readers.
+
+An idle-biased NMI reader run can add the following boot arguments to the
+ordinary expedited example::
+
+    rcutorture.gp_exp_burst=64 rcutorture.nreaders=0
+    rcutorture.nfakewriters=0 rcutorture.n_up_down=0
+    rcutorture.read_exit_burst=0 rcutorture.fwd_progress=0
+    rcutorture.irqreader=0 rcutorture.stutter=0 rcutorture.n_barrier_cbs=0
+
+Keep a loaded run with task readers and callbacks enabled.  Test reader
+flavors separately.  The atomic cases exercise a separate updater.
+
+.. list-table:: Directed SRCU NMI coverage
+   :header-rows: 1
+
+   * - Case
+     - Configuration and workload
+     - NMI checker mode
+   * - Ordinary expedited
+     - Flavor 0x2; SMALL and BIG; NEED_SRCU_NMI_SAFE disabled and enabled
+     - both
+   * - FAST fallback
+     - Flavor 0x4; PROVE_RCU disabled; synchronous expedited updates
+     - both
+   * - FAST_UPDOWN fallback
+     - Flavor 0x8; PROVE_RCU disabled; NMI readers unsupported
+     - calls
+   * - Atomic regression
+     - Flavor 0x10; atomic_irqsave=0 and 1; both counter implementations
+     - readers
+   * - Tiny atomic regression
+     - SRCU-T; flavor 0x10; atomic_irqsave=1; PREEMPTION enabled
+     - readers
+
+Keep task readers enabled to exercise the irqsave variant.  NMI
+readers always use the plain atomic API.  A ``readers`` PASS with
+no task readers validates only the NMI atomic reader, not the
+irqsave variant.
+
+On x86, toggle ``CONFIG_FORCE_NEED_SRCU_NMI_SAFE`` to exercise
+``this_cpu_inc()`` and atomic increments.  Verify ``CONFIG_NEED_SRCU_NMI_SAFE``
+in the built configuration.  FAST readers have a different ordering
+contract and fall back to the worker.
+
 For the PMU-off control, rerun kvm.sh with ``-cpu host,pmu=off`` and a
 fresh ``--datestamp``.  If torture reports SUCCESS, expect a zero-count
 summary and SKIP from the coverage checker.
-- 
2.43.0

