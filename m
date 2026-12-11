Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997502;
	b=blMSftC+b+RhOuNBIEjQgfnsNBJADbRUpRqxMrRDhDVgeeLRKjmk7GR7+EMQBNe+KvjZ
	 qigXVvpj91kEYnVa7ZVSwap4VxMMC9xEnlcuWY/IRSbTdJGSjJqmhUkjEEZXPujqjJotq
	 oZILIiE8g0QRtcWjyDYQGbf0noQXE5nC+P47g64F+ocvnn9zKPQkYaYYdpajRD+nmYKnw
	 sfl4jcHBE1jhMu2beAvQ8xuC3Atj3LUH1ZI0l12APEwfYk7fhi1vd12KnNxWcVWWzzO2f
	 gaTHUyNm48bGheXxX2aV9yMEdtnbH/yLHMyXPQCDEc+tp1UTbLMWr3j/86L4hIN5BVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
	b=uCKX8RUEVj0pGwyKeJr7F9DaJWaMvUzcY/CkyQttraJsXxgiVDH0/6h2l7qgmnrGlff0
	 mHsU8Znuly3xzRaS8NtjvXdOm/tpvyYy1RH9/6A2Oy1mp8VLFG3ouY9Ws3s8aXc0gEgPB
	 hsoz2h2T3WkAuEZf2yUerwT5GvrS+l5o8jd9NZdrbNghKOODz7v3sdqlKLB5KTibdvRHM
	 iCDYQguq0Rn7UuZ4KjygHVnvg4pmMwjFFCKkLmyEXgDo5WqpbVSUc4Ac07HlUgxBptY4E
	 6p6KUTo2USpATG1SGabtGdLlebkhpdu9HUKHArWvjpYW7gxH80TArFf5JiKRVnONUcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVCg1EcF;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C21606A31D
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AVCg1EcF
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33fb4680717so1992065eec.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:58:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997501; x=1797602301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
        b=AVCg1EcFyzyZM7luI2uMfIcB/BmMZ2RL9+xF+5w/OlsFBwkIJpa+wCZ5uFAdKPfp7e
         uUWUAu8S/ucBVUOnOi/57ZQZ/8riG8N4jpU/1thoFQv8UM51eaE/b2hKXTrcVDpPGSiC
         EuJyoKSF8O46lFHR4Tm6y9rF/EXAPsUkbdE5Tlk9D8RpLxXDDyXY9I4H9Kx5Zye5jqe/
         AbXNJ4DBtoNggL6ZrV88gFgKaSeNZfUr6KYAyjwQCHCygyWyKHSZ8LnFqEmvwCVpEITE
         uhP2DUo3EQyOY1csiu9ZTn3eO0WF+uIjhPGrOdOi8ushKaCPTWMwDevfyGfAZm0jbrWf
         3jzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997501; x=1797602301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
        b=NKZp9S8NKppbbTsigzZYzJ/dT7dvWX3UloNGVHWbh2DQHVRCSelw4EW0YSizueJSGq
         qX6L4JqSLAVUXL2LLf+IaHk5L+qZvje/rDiJXkpIE8L+0BsQTNdeNLNApeV932RpABNx
         zfxOdc7lINJ3kg1mJN8WPkFypn2qm68mLKXioyNj0iUyPkailuTRMANzseKoIDTkSOKF
         uIvxhI4QxDLCZcMtyuQRmIqTpuZTdTGStO+AMzWlmIPs7GmYie0iTBgvvWV/oAaG/6kK
         RGZT1i/npiJpjQIPvzZqcKvu3Kawf1IZ9/SDUllvyTzz09zd3U1g8erhz8TqxZ5pT6JD
         KuOg==
X-Forwarded-Encrypted: i=1; AL+hErFk8ZoDNvy6c0RZH4nzBHgdJe9nDMlVrPkHJGv1MHBMERs6B1bN5dSL7V0qikRHQOBgCGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL1tMtknLBhwRFFIaZbxKseFwWHaU2+kNrM6JnDC5jvT6N8dbm
	yNPzaHvw4K+3/jjKLis735hoHqrIZiq8d+TES5kbnoKFSBMqy7Ij9KN3
X-Gm-Gg: AZFdTZcSeNUmC2eyXgAdVqnd4SECA2gX/PiWVWIJ1k9n+OcLebmp0rFZv8SfwByh7Jw
	jbbasgffCavrBX5sNBYInL0MMcDXsgjM2MSy5gmYxC3xkdMEMBUHRqJiCLH4IyiXAdiVU+ppcE2
	6x0uw4u3t+aM1s3/h4OLNolmsYt4lgjuVSOU2hbR/c4KirsBMyj+jOqF8roFk1SpBZ/4PYxptw2
	GIO28pugrqZfKZMRalu0mWrld/JYGyOmWac75Lky3VKZptlKD+sOtLiPyszIeEV0J/AAdXFf+Ot
	fTfLUFhXJOkpS2RMP8l9F5Kzrvjk6XjbfvHujsRUB0+SkfD9GiLvWD8iLEL2HG0rj9cRK1mjnXJ
	ovJ+MTAIgkMupcyH6UIASBu0IVEmoIi43EYKSo+7pxxxgXGvm+/evQcDDJnpxFaSPMKk8Us4H94
	GGkGiBfXJWh7qsenxDCTa2xCivGdNkacaHZ6NXYKzpBedUvF7nrutA0cV+YDXthIAvQLGdBSSnQ
	qY2w90oAjS+x7CJ7spovBcVUsU1zm8/C1DVC2q/R9xRTsFzEvEh3ncjhzpuf4fFvOocOs8N7TlK
	6NlOoC9zQs8MMik3ZnYjx87/mboNSU+sFzM6ltZdOXZxshk6H/RVx/dU0Hqot+4Dhtu1phnsn5u
	T4a7sQMPlWP4cp/CYbNbVFgpCT6Xihg4548Xl7DgJkhg=
X-Received: by 2002:a05:7301:3c88:b0:386:e392:5031 with SMTP id 5a478bee46e88-389e35ee579mr2702708eec.14.1796997500849;
        Fri, 11 Dec 2026 05:58:20 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.58.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:20 -0800 (PST)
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
Subject: [PATCH v2 17/17] rcutorture: Document directed SRCU NMI tests
Date: Fri, 11 Dec 2026 21:56:30 +0800
Message-ID: <20261211135630.1294602-18-kunwu.chan@gmail.com>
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

Describe the idle and loaded workloads and the reader-flavor matrix.
Explain how the writer chooses its burst length and how to interpret
ver and wgps. In the atomic tests, NMI readers use the plain atomic
API. Keep task readers enabled to exercise the irqsave variant.
Describe how to disable PROVE_RCU for the FAST runs.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - Document randomized bursts and what wgps counts.
  - Explain how to configure the FAST runs and exercise atomic irqsave
    with task readers.

 Documentation/RCU/torture.rst | 54 +++++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/Documentation/RCU/torture.rst b/Documentation/RCU/torture.rst
index f2e522be74395..e3b49e5527999 100644
--- a/Documentation/RCU/torture.rst
+++ b/Documentation/RCU/torture.rst
@@ -352,6 +352,60 @@ console log for close-call analysis.
 Observe fastpath hits separately.  To check autonomous callback
 progress, observe completion before the cleanup barrier.
 
+When the writer selects the synchronous expedited operation and
+``rcutorture.gp_exp_burst=N`` is positive, it randomly chooses from one
+to N wait operations for that iteration.  ``ver`` counts completed writer
+iterations.
+``wgps`` advances once per completed ``do_rtws_sync()`` operation, so it
+can advance while ``ver`` stays fixed during a burst.  Choose a statistics
+interval that accommodates stutter and slow readers.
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
+For the atomic cases, keep task readers enabled to exercise the irqsave
+variant.  NMI readers always use the plain atomic API, so a ``readers``
+PASS establishes coverage of that API only.
+
+For Tree SRCU on x86, toggle ``CONFIG_FORCE_NEED_SRCU_NMI_SAFE`` to
+exercise ``this_cpu_inc()`` and atomic increments.  Verify
+``CONFIG_NEED_SRCU_NMI_SAFE`` in the built configuration.
+
+For the FAST and FAST_UPDOWN runs, add ``CONFIG_PROVE_LOCKING=n`` to
+SRCU-P's ``--kconfig`` argument and check that ``CONFIG_PROVE_RCU`` is
+disabled in the built ``.config``.  These readers have a different
+ordering contract and fall back to the worker.
+
 For the PMU-off control, rerun kvm.sh with ``-cpu host,pmu=off`` and a
 fresh ``--datestamp``.  If torture reports SUCCESS, expect a zero-count
 summary and SKIP from the coverage checker.
-- 
2.43.0

