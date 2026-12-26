Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278599;
	b=jo4RCDJW93sXBkTd5ouIAwnPqUZyQD8cHGt1SjJ+qTgfuFRDnsfLRyew6K5syyzniqYL
	 Zhxv9E96V7r747bQuUY7udwmqgPeHjVwmn5Gn9+P4t12RsXhteEpxJDoF9ottgfdHDIRG
	 j3+p0DWiRjwG6km78skwylT+eKPDdNPr3hz/OY9aLuMi1O1EZEjGBhONwSnNSX+dHmtMI
	 tgMKdhWgzo9TIPlG78sL9cVNgK5vCWOl1F5c24honzfDPEJi7S6FlCVrVgimzpcAtmRMN
	 6pmXbrxWai8+ceeOXG0L3Co84ipp9hQSNlxYSr2gog7vPcsMyib7MY9u76n6v9aRcGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
	b=bxeQ7+63G78cBKFcfK40Yyx+cFEmcrzaN5/wh1paM2AhuEA/eaoTwD0ue3J8R7x2GP9F
	 +sAyh+MjRDz1q7LqzNFThAGUWNyPuJxieiB/flIf44Ra79EYEviI1KaRFNRd4AkehEOK5
	 GsVueUlrqfc13tP4mjOsTC5fq1JYa+SH8wtYKYk+DQsFN8jLy2w83bpKnblA2MJWTYNAr
	 B1DFwTjwZpHhBeAnjvNtlc7RcBa4b5K6iaHx5Aw8cpRd9H0gBNhAEt6SSLf3vPx+6ln7m
	 bAdqtFphHIYXc0/gY6RnSKWfNQKjAq9dt8T/vzwDbjuYS8lubrFehEzSwoZ80Tju2gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T37+wA7l;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AA4606A320
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AA4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T37+wA7l
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59c999af7so28731905ad.2
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278598; x=1798883398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
        b=T37+wA7lntF0igqTCV3HGbqIJmBCC/nnV9kXhU9Q0q4SkI8r4b2SOt0cnc9Y68MKPe
         YS3MhJKy0gU1q9qpLsla9VXzn3A72wzlt0Wo6FRhloBh3fQlyn+yEEpruGiobpjpSPG2
         ZfcKclGVe62XPPI6V/AlapmIeu5arkX1P0Q0NJWzcBM2z1rV8GFqII/eKQuzkutAya0m
         YkVHXIChAfNzmu42I/0j93xM+se6ucu+JPcWs0J7P2KvaOh3DbpictQlJsvAg98NFIFG
         WZ5rhq1Youd7XlWL0dDyZw2mrfNVdg280E50pLdAfvnkbrCQ27VIPEgwNWKTPq9Svi+h
         leLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278598; x=1798883398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dbCaL3Ec5zEirmLjzzGx7khvrSl7qZN0P28jNs3FM7c=;
        b=RtVRBqW0vCY4Uos90cE/Vmg9JoGzYdumSukZgNLNekTI+FcpifJwNrp9wZ+OaAfUMr
         uuLZCgEiNCGsSI9SmHaybGfFuTUDikfZt5keJMWBfJPFOvRKcboTMnPp3IwzLadXBjsI
         wkBY8sRogob3CKne4GfbkQZcFOnWJ1BfGUi6ozefwmh78KzMnsr9O3lmroxBoEWbmpNy
         dJCCmo+UMc9n4ZpKPQmV6SbCtXtFbGILIMZTzVOcT3ifFVuIq71hFMOh7nLMwRILgnTg
         jNw1bfatsyL1h4H8bxIq5lCB0Q1aRbMfCIx7Pqfvc2QcXeFntnHAa8hqTUhDrb9dYfsp
         MuNg==
X-Forwarded-Encrypted: i=1; AL+hErHnog6Pjwtu/NvnUpRyUcmBQpbTN/+vxd4x2A4AvhXmhuB33j8hRJsNEeOKxtYCnqNWt8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5BlODxkmvBnedBPnMFHYwUpnpNHLEywr8t4H1X3KXZhWMM5uL
	+0trRK4xDq8agWf1bGycPyegUK1yAZd3k5gdHyGJVeEfVJa7NVjW7lMF
X-Gm-Gg: AZFdTZfQvqKp6GnK7oLl+zIji8uy8oCqWD2zrSKCoV8wH/5QyYltDqFsy7/OJsb1nQT
	NrcTafXjpAcwphjY8lUErvlxar4rEO1NRDpfW+FjJeOHsShdYqs/4kPUhk6/lsXR0I7cvemdgOU
	k9a4pnbKNIWyE/SnwbBJl+1dzelqLDf7Vdv0bdkchi9QLgRAVKffbMPcOVLwJ1L23ZWwiEGcukB
	x3KBSvdZfHhHJmGHtzUJHgGAjQ+2b+xw5S0S95v43aM2xQ+gtjzVpxtruZKLkPxeJabCFolhzKY
	ZyGmM2Qp7QmW0XO4wj8fi9i6YMAH3NiC/d+6pfUJkyPPx/ZssnyhorBntt8R+DAwrUPqIig4np3
	zkD1C0WRvRktlPj1QzVLjDh62eFAQLXIbYPaUY4E0EtTeXyi44oSbkooQVEuq8pgAyDVjiAJ3Cq
	vQquWkCCz6LxNCDIaY0o2EN8n0knpS3ri84xWRa5gQ8j06GzENK3f6qGgcOvF+ENgCihLJkI4m6
	j8siLK2hjteYUS86iNqTzzJX9srDjUqBvbQSB2/0mPjNJ/VFIINQ+2B5AFfIHdtltCDh8/kGv4j
	I6ydNeOzkuwVAFdYdTFoLz5X1lnOLXQ5cM3fq52wWRWm+l4OdfblL1FDPtQYoPVw91CwjYAm2wx
	k9h7tuvLUcGr35sBK+kRCIpjaQS9IEbA2Fat6gjuc8GuIfQEp0gggLzvjOaccvvOG
X-Received: by 2002:a17:903:3787:b0:2f0:22fe:65e5 with SMTP id d9443c01a7336-2f772385b1dmr154582575ad.60.1798278598193;
        Sat, 26 Dec 2026 01:49:58 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:56 -0800 (PST)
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
Subject: [PATCH v3 17/17] rcutorture: Document directed SRCU NMI tests
Date: Sat, 26 Dec 2026 17:48:05 +0800
Message-ID: <20261226094805.1081268-15-kunwu.chan@gmail.com>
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
