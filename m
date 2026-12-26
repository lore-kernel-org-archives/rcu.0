Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798276455;
	b=YEMGGI9UT+Elh3bAjCfvC0bqIdXIwosxuIN712yLJJbJzebmdRGwVFt2YNNqeIfV9L4C
	 lbrtU7wjISQGQB8T7ThNBuxFAnT+xRnbY9aEJ/CJ5VZFzPPh0qd7o0+rEeR+xdQPmbLQW
	 P1uaw4fmLJXVbPq7ShRMq8zSagax3lfrNzHS1uiwJ53DXaOViQvfE0RdCAi9VvT1il6q1
	 v9D3Nlm3njzPGmsIDE7iU+h90edQiAt6/tFGAC1SIdZVij6pX60Flvhw4y17jlhGvGcEC
	 zfouTvPSp7eGUlOiKgKOZgho+I9NrdF461ckBKToXMfW+0kvPTwEL1gSZI8TT9SVNvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798276455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JktoxZrtqJTuSBh0FnPAkoXmWONYyfvaeRgIXl5EphQ=;
	b=v31GiEvf6GWUIE1LDJbnrLyDl7UXVeUjEMPdfyKwsqQ7Q0S3NqzzfvoZSmM0Sr2UMMVA
	 5Vxj5uT74zxBbXccysCB9PLnru+SE3bVBqr4tJ/PX3sz/cdNe3P8/TSDn7zeuf+d2ptpB
	 SgD99k9QYREk6As3MVMk9rlLPCi15wcXX5j8X433kcXqUxJMACVbYiuF7QjpjihdjpSla
	 s7C5H84IOBAxrPY+HtO8U4San1YwhH73I7W4/bBifKLNF7sgnt2fFmMp6qI221Il37mhU
	 CF2PUeIYGNh8toyBi+wN3EQ+9NmMJPZ09bKk4zhvbNh84iAJPxXZ0EwJGnPkl6cgc6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuR2MHS4;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA765606A31A
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA765606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuR2MHS4
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f720af013eso25436515ad.2
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798276454; x=1798881254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JktoxZrtqJTuSBh0FnPAkoXmWONYyfvaeRgIXl5EphQ=;
        b=cuR2MHS4ZOtcB6og44OCJvCETiZoun+udm8TZNCsjmhn+vN7FBBHRW4MonToJBh7DS
         9y4+tjWGxyC4fiiO11pp05djRvYtRBVUfC2P9LMGXvyHaPfvSL2ErqhfgjQBCWXd68dH
         ZLLazBCgGF4la/kN03bvaWbjwZOSy0Ta6UNZd1teEsIAX+9cZl6W2XRnKSu+R0JVQUTR
         0M/xIsQ8IoDNVKemYn2XNOuBsSaNnMoD3JviXh6ChhNvcERAoSdOnKDfZwsfddk+ceLk
         NovxJBf+83maOWWkuwJ+2T1p4/eEzitkx6KFXKATnKqsdyAvalqR8lkYH4QYq4gPXAJT
         OCVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798276454; x=1798881254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JktoxZrtqJTuSBh0FnPAkoXmWONYyfvaeRgIXl5EphQ=;
        b=dlnH4Qjy/X/A9Sgr4Xkp+jJot0RDDQw8sS2j77TgMMszMajDX8o1d7Bf0I8MfHgTol
         ep78gj161JXM31EhgSNE2CR7DmD0N6OC7STkqsi17H8leU0OkTHXCsGIihDCSekoAMNv
         M1P7CH5tGx+lIniWRLJdjNsc7ZWxDgbZqi+CvNEL1zX81bITRypCG5L5wwc59ir0Q9GA
         3EiCRfHy5eTXNapBmJEkh2dD7Msev/cJhT7eMgUCU5PhK4nPu8Y/1zzkCJFd48pCsryE
         KUkZtVXYHiQ6/rzd8mNEqvQg5kP9iKakay4tjt/sk/gxt5eVohp4RzepaaQny39t+EG6
         jU2w==
X-Forwarded-Encrypted: i=1; AL+hErFIrYXFa5Z1xPedwpUIglt1ng4PTO+zl2+BpbXx4ly8i8/BFLIvgogoIoXlTQogDZXbLmY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDPmtHl/85q2VJxmVJO+/AlVq5W1eH79900BlBU9zLl+gmErHe
	3ytPvgLWTg+XMUo8VsHorl99h4KCG0YRwKn1pL0MVVDhzegPGzQMxIpn
X-Gm-Gg: AZFdTZfV3CUhNXQfZ6RKRv+EdrHHXIdXksJuwNPyvFvvcYGwNGvu4Os6dDU1nQMrc5o
	9V/0D1qjkAEExywqbMajvM5hGWfX3F1crvaD5ciMM2COtJgReOgQbuoS9vvuVkXkzq1UaTROtqt
	la/5el/xaHS+E8VewZlHS2cTSV3ko5lBt6IoQCehVUm0R4SZM7Qo6ZsZquUlDos88eQG1v8p/X3
	HZIabA5wVoF+oUP13V89ECARR59BxY7TVjfQ1mADOaVrARUvxLlRc1/9VakiNz2ejgqP3npi2xb
	3Suj2BAYQzNnZgtIZCC/MLDk/YDOZMc0RFoZA0JuvgT4oUJQnkKQ5r4LAfChSaXUU4qsiRv4+0/
	Hl//DSBEq/+X3Big7qmKTzQg/uKu3VHqpS5IvaeJdUmVyKepn6yliEAt+r4pMwZEcbmn1CZelZG
	V9Gmas1qL7a8ebt84YN2MbVDorvprFaWCFgarlTjwFnIDDYTTNwpjxbQFvGxsbALte83k6c3m2Z
	HvVBlVli5k7rabWWW54BzshVn0uI19gcYvmC2I5B1SqmNfOD1GKf8SSkc43uHzetXU6LovIi+Ax
	0FUxdKXI2IbR0GvZy8BZr8G1ASo+PoajCgZrJ8JcjM2x8hYAOpe0YzB2qMn8Tri8Bt4WYUHba6e
	jSJZ5/zMDN9CwYZaagt+BMLxk2Fe0+howwCgSAs1VFPyp1ZLhmWmxby81vQtP4wgL4g==
X-Received: by 2002:a17:902:ce01:b0:2f5:626b:6fa3 with SMTP id d9443c01a7336-2f77214a94amr110097245ad.49.1798276454077;
        Sat, 26 Dec 2026 01:14:14 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm115557315ad.35.2026.12.26.01.14.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:14:13 -0800 (PST)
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
Subject: [PATCH v3 00/17] srcu: Try idle expedited GPs in the caller
Date: Sat, 26 Dec 2026 17:13:38 +0800
Message-ID: <20261226091355.1070781-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Allow an eligible synchronize_srcu_expedited() caller to complete an
idle Tree SRCU grace period without waiting for a completion callback.
A cookie taken before the call still polls complete on return.

v1: https://lore.kernel.org/all/20261201161815.1637481-1-kunwu.chan@gmail.com/
v2: https://lore.kernel.org/r/20261211135630.1294602-1-kunwu.chan@gmail.com/

Changes since v2:

- In 03/17, recheck the original cookie before falling back to a
  callback on early exit (Zqiang).
- In 05/17, honor the selected parser and fix temporary directory
  handling in the writer-progress selftest.
- In 06/17, report a truncated final version as BAD SEQ. Only the
  patch context changes in 07/17.
- In 08/17, add the Fixes tag for the split statistics line.
- In 11/17, report Tasks RCU quiescent states between waits. On Tiny
  RCU with gp_exp_burst > 1, count completed waits as progress.
- In 13/17, handle an empty TMPDIR or one starting with a dash in the
  NMI selftest.

In v2, a scan miss hands the original GP to the worker and waits for
that GP. A caller completing a SMALL GP skips callback work when it
can lock the boot CPU's callback list and find it empty. That revision
also randomizes writer bursts, fixes startup progress checks, and
hardens the NMI checker and its selftests.

With the v1 SRCU code in nested x86 KVM, stopped-vCPU memslot move p50
fell from 8.95 to 5.15 us and from 12.58 to 4.77 us in two pairs
without bus registration. With immediate MMIO eventfd registration,
p50 stayed near 19.6 ms. On the v3 code in an arm64 KVM guest, the
reader-free synchronize_srcu_expedited() p50 with one millisecond
between calls fell from 5.3 to 0.48 us on 4 vCPUs and from 11.8 to
7.9 us on 192 vCPUs.

The writer-progress and NMI selftests passed 37 and 35 cases with
mawk, GNU awk and BusyBox awk. On x86 KVM, Tiny RCU passed with the
default burst limit, 64 and INT_MAX. Tree SRCU passed SMALL and BIG
runs with a burst limit of 64 on both x86 KVM and arm64 QEMU TCG.

Earlier directed tests covered mutex trylock and GP eligibility failures
with the original GP both completed and pending. Four instrumented
scan-miss tests returned on the original cookie without a fallback
callback. Rechecking seven saved x86 KVM logs gave six passes and one
PMU-off SKIP.

Kunwu Chan (17):
  srcu: Move callback mutex acquisition to the GP end wrapper
  srcu: Let GP completion take a size-state snapshot
  srcu: Try idle expedited GPs in the caller
  srcu: Check only the boot CPU callback queue in SMALL domains
  rcutorture: Add selftests for console writer progress
  rcutorture: Compare console version counters exactly
  rcutorture: Recognize completed writer waits in console logs
  rcutorture: Emit the version with the statistics prefix
  rcutorture: Report completed synchronous writer waits
  rcutorture: Use writer wait counts in kernel stall diagnostics
  rcutorture: Add randomized bursts of expedited waits
  rcutorture: Check NMI coverage
  rcutorture: Test NMI coverage result classification
  rcutorture: Test NMI summary field validation
  rcutorture: Test NMI console-log boundaries
  rcutorture: Document how to check SRCU NMI coverage
  rcutorture: Document directed SRCU NMI tests

 Documentation/RCU/torture.rst                 | 109 ++++++++++
 .../admin-guide/kernel-parameters.txt         |   7 +
 include/linux/srcutree.h                      |   1 +
 kernel/rcu/rcutorture.c                       |  84 ++++++--
 kernel/rcu/srcutree.c                         | 187 ++++++++++++++++-
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 192 ++++++++++++++++++
 .../rcutorture/bin/kvm-recheck-nmi.sh         |  88 ++++++++
 .../bin/parse-console-progress-test.sh        | 147 ++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh |  49 ++++-
 9 files changed, 834 insertions(+), 30 deletions(-)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh


base-commit: 68dcfb0e34ee3a9628f6b5ce7e06931b5248bb9e
-- 
2.43.0
