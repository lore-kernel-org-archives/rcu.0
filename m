Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997409;
	b=eN1XlpsLZLd3URR3AScDkttd+8oLtWSFGvEFjgAhKkCOOUgaAISbGMOWEiSEriwVMhRi
	 tKNDf8NLbIL5xzzAcbqBYTq9m+Cv+TmkcwI+cho23fSbC2N/pw69MVza3JfO/uNkNB8Lw
	 f73z+BeML4flZEbGqin3tmqJB0tvkHLgmYtDA0oLCaQrT5LLLXd2jq9Eo5EAwncjTzLkb
	 jaFRgi8KnKYVQjw3Ff04NyRozPSqGWmcbxUZ7zMggq96rNc1WvZxUOD8a35mcNhck2D0m
	 LCKMNFhTjJx9tV+cv18RXt0cegIUIwYfdyU1Y1p3JEyt7xSTcaZgRAYmsVZWKjw2DVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nOKDH/H1QnsSZ/5oVjW53Xt3n2v5c9XD2jGKyow301E=;
	b=LLGow7cqU0ZBfDaVjV/aVCFS1TdtxFsboNArGd3Pm3wJfbmdBgKxiussdDPmmzKla1AA
	 xbvWpch+tuB4csMc94PbPTRZVhSnCV7C+5Nq+TBrk47E6kbogrX6sPps772kLc8jjhg9F
	 iK3REuvn1gVRYs/YMzBRdy68gV92HSr3bGnMGh6lbzjRRPN26jhKX+z6dD7FCgf4MHfsE
	 WIi8SqZlfShvrSObZmVm5yjEAQcGBYCxOIgxMsnM9voSyPmPIsexbt2RJNK42rOcPBzIc
	 GLTwZVL7pZ6VYWjvryp9Ws7SjI5E15tpARpIRk8EmgIyg+llliwpmZMm+tPfchjw1mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iboln1jZ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0288C606A31A
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:56:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0288C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iboln1jZ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so1045947eec.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997408; x=1797602208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nOKDH/H1QnsSZ/5oVjW53Xt3n2v5c9XD2jGKyow301E=;
        b=Iboln1jZw6W3G0DlucsuGyhLsYqYhJhK35VeIYp5+fjP55KLkOeY4kcRHSNLZaZP85
         4rtMjeda0mXB6NNhNTmZ/OqpCqLTz3j7Q2veb8C7ghROJOkB8YSa0oZXnAmAS9XJRoHD
         gBP7tSWuX+3+CHzOPmyjUI3dEBhKIw3hyEyp6RDSCkmQG8EwuGUnz/MMmmB2d5Thbymv
         mhiVh17Hk23fbnliyvjMFGQTL5Zz8h39vjNApZ90bFGPx6SnKeLHuhdOaO6/rCDSWJJV
         ZGMi0gAR9Ifsk8GII0E2B+7GmXVuuS11q540447xywJHaTOO6tRKV9qNtJo6XL9nMTiZ
         iRPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997408; x=1797602208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nOKDH/H1QnsSZ/5oVjW53Xt3n2v5c9XD2jGKyow301E=;
        b=s46X7dr9LeKi6+qDauIvDOXqpBnMHlLmtyI3XXwxgNA+xNkEF/b2p1HQZcuX2LeO9S
         l1LNsSZBhgFUUSRpAh69ghOO1MwbB/O848futGvaV8YlFZMZhcGJNSvU+sZUOdGSVIfn
         1TzvLLM5ymHZOlcEa7omg6bMLsdCiDiNLispD3wTEEwNRx7O2luGmJz/2lu+K1kyjv7I
         eqVgQJ9GqLYihlx85rAITYqMZ8ux5M9PcMVvhs5hzZKxOlqKiLWXNqYcJHq3SQkwOHdW
         YKYrt2cQByvAMWzLT7SPoXBnb9KDXqM8byr8TL+q8aMbHMBeAkAcQ1+Uznh3KTWKcnyd
         8wrg==
X-Forwarded-Encrypted: i=1; AL+hErFVTJGP3m76iTQCIlJLWsqFgqB9br/iLLCgvx24kY0OctNSQcJVbrOFBCf/Q4TLd0zl5w0=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7AmGYScGDs+JtCPnJvtSkWfIdT7NDxzsKcpH838ajbKzsGmf4
	m//eJSWocKBycTHgmhxcJlg/HmQ3rHWJc0GQ7I9P7caigWzfLYSuonYh
X-Gm-Gg: AZFdTZeSWKbj2tvH82MQhsYOs87wVvf7vTrnfOS9/QPst8A7R5+BejuxCcG1AztwxJ2
	w+5ze4f+Cwkb4ZAF59rpL47uKippKw47eSZlovovBuTlJv6/JelJnynNZHNOk5YYfR1QEeI7ZVG
	ST7dZt73aqNIdonjoH1MW4ScsfOrwnINX2hByyHYs/LfHqCEEB1JpI/UuxIDRs7wumkcZ5GSg/F
	EOUaYNYrx0MgRFTbFwea3Dggn8kw5vxXnkWmrd/Q0DMgDpnzYRUl2SU5DB2cgPX1re0BLCcedJm
	LZLJ0GQDH//XyD4wO/8BGpcGYdvkhHN7aLRmxRprD4HDXUufufrn72fHndMHUGy/MEkkVFPEmC0
	sNnhqo7MGVXJi4H1SdR5BkklqOeiyo7MUeg5xSE4+bnTRD6Ju7XiA20nepaNgL79+gW+/GbYydQ
	ulaFzBhEHOichTZl8Tk1cJxrVxr1IwtIEd+M6CnPHRDJT3cFAr/nNKBrRlf87LhcgvLY+6STuaS
	kepFNlOO0HreN1J7NGQwwDvwHL62gGh5h5F1B/XW1eJn/Is5oq/nsjCvrc5fEf+JFSaKH+PSxu0
	GGtdk5NhKLchT9fJ0ho8dnvGlyKJQxWCmuQ2Q6MDAGgac0p2w2x+YOjKCUhMT18fWXRNfLqm+zp
	RkGIDOmGdMTZQ+QrXzlwMuevUhozus64sFhG+OIwYgXOD53JsLQe7QYoqGh6TqUIW
X-Received: by 2002:a05:7301:9c90:b0:387:4b48:637c with SMTP id 5a478bee46e88-389e35f47e6mr2785258eec.8.1796997408029;
        Fri, 11 Dec 2026 05:56:48 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:47 -0800 (PST)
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
Subject: [PATCH v2 00/17] srcu: Try idle expedited GPs in the caller
Date: Fri, 11 Dec 2026 21:56:13 +0800
Message-ID: <20261211135630.1294602-1-kunwu.chan@gmail.com>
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

In v2, a scan miss hands the original GP to the worker and waits for
that GP. A caller completing a SMALL GP skips callback work when it
can lock the boot CPU's callback list and find it empty. This revision
also randomizes writer bursts, fixes startup progress checks, and
hardens the NMI checker and its selftests.
 
See the individual patches and their revision notes for details.
 
With the v1 SRCU code in nested x86 KVM, stopped-vCPU memslot move p50
fell from 8.95 to 5.15 us and from 12.58 to 4.77 us in two pairs
without bus registration. With immediate MMIO eventfd registration,
p50 stayed near 19.6 ms.
 
The series applies from the stated base. Writer-progress and NMI
selftests passed 36 and 35 cases with mawk, GNU awk and BusyBox awk.
Rechecking seven saved x86 KVM logs gave six passes and one PMU-off
SKIP. Four earlier instrumented scan-miss tests returned on the
original cookie without a fallback callback.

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
 kernel/rcu/rcutorture.c                       |  77 +++++--
 kernel/rcu/srcutree.c                         | 187 ++++++++++++++++-
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 192 ++++++++++++++++++
 .../rcutorture/bin/kvm-recheck-nmi.sh         |  88 ++++++++
 .../bin/parse-console-progress-test.sh        | 140 +++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh |  48 ++++-
 9 files changed, 820 insertions(+), 29 deletions(-)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh


base-commit: 68dcfb0e34ee3a9628f6b5ce7e06931b5248bb9e
-- 
2.43.0

