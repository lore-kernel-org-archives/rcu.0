Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997475;
	b=W1i3uRfD4hAw2V/y+QYiCcFlmOrYgew/v6s+m2mWmRX2PcNp8B63unALaQJg/ZGdBfxM
	 hZffvZMP/KDuDeGG6uGWHoVppWZ9Q4jitWr+OSo3AxYS7YMEbD0Xir0c579QmfjDlQair
	 uUHPwbyY7qo3/hG+wm4nf3y7KDV1evCQwpIZUpFEqti5V+jYffJ6hGW6+WuLoOWb2HfIn
	 bVj5TENy7b0q9Dh1bYf86vFWk5sDIHlny5Tq5FK9PeZZx68d9nPP4we/2nGeJtvddJzIp
	 /77dAJ8/XIb40wh9ubjdWkx/sGzICyECw43wwugA84306A6jVmdH9V0ikhlWP+N6GFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q5QTeGbi56pFS+BCAbeHisFmifekHzmX6Cr2tRfautE=;
	b=Vk2PQluKFDuUdPeMQQU+PMaV5Fdm1nhXkLy9YdMMsMPnGYA39S1t+0XXVamXNXCmeiYY
	 PvAECSE0oqVrs1FY7e5vTytqKumHt3fHIIx1Ra6yeXMlRNy8i29dAcdk4JajFVzmeo7bZ
	 FCVEHTe4Q46iaCHYcOYgVTcE4NMJsQUW7A5OmkIt6IHNB92HtHROR2kpef2TXpqsSMGBy
	 Sg04cxm/adYBLdJjklEf15YwwNff3Oe7sJQHFOQOb5LwQKorIheaOUsHOph0KiChSxT+y
	 BSJ6Jb/ja86aiTm1I2Lj4K/db/46WqFTRCsK/b5RckEk3I6NFxb2geiI+FSAXapqDAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ef1L86uz;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E05606A334
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E05606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ef1L86uz
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ffcf160dso976004c88.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997474; x=1797602274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5QTeGbi56pFS+BCAbeHisFmifekHzmX6Cr2tRfautE=;
        b=ef1L86uzQrTOHBcTaax4twejbTKiwji9ZL4kLWRSndSXoMW77qaKFYAMcQXd5bAadK
         EfYqxE+X0TXDjJ7TaHr05OJIHgF0GggKuBnPKqSrGiHWbETxEP81S5ba6o1ayXNv2TfP
         O524/Rm7wHV3oEBvK3DwTnUh8HCbGCsefGdC4FFXa/UYeL5INbQ2jKLl4Zcu6alYbxrA
         s8Ejyb0tzXTXWK/ZdX/ouK6dS6z+nwKLITWsDbSk47Vb4BUTcOIXuAfC7DynLvAxCGag
         s+5lLmnemNKM8JaLBL7RwCN/6yhJCv6Tu32xT4MDCSxedocG8H4kwZZb0diwigNhx0k3
         vYOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997474; x=1797602274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5QTeGbi56pFS+BCAbeHisFmifekHzmX6Cr2tRfautE=;
        b=2NVFOCGufsiLcjaGny1m5s2hecgH6hIZNq4y3lngCx3qJUbaweUEGCx1YOjrFtkDF7
         SvsOCdr03yHng49ro3oxgLnKAQ4/nxT0h3Iioz1eQqDOZssBllWaDV/Rp8ebhIWe4oFm
         oxMGQge62Qrs8H0988cugXQh0/8KXuqoJw3Z8wZGGmx9Byr6Q7hVN2b8+Vl8113ubGD+
         ny3Ha+q86DYskIL41f6TTBut55ghqS5kjh1xlR7MlxHfZF4Z+n7Y9c9nDIsZZjQa3qES
         WTTMMFYKkMY3WFObXwpyzyjfkcOxfG4bgYq50Ia/spVL6nz84uW88vmO7wKBkE2MZlza
         Li0g==
X-Forwarded-Encrypted: i=1; AL+hErGz4eVORWPyKHZZeO+hA/P0qgKcX5EQC5TB2st3yQVw9KC+F9IyqxbzO0pjkBO+Mx6coy8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbAR1s4C0VfyErkRaNHTehgM5jRTh7gDQmB7minpUq4MUzexQN
	zUCPwbldQF2r9bsXtC6vX4Rt1P5ms7dO0Pee9cVi00nx3ZVlA/VEOa2u
X-Gm-Gg: AZFdTZeMruosM3LtaGqp9jMNHSQ8mSEiQHdpix9W9ztCxPhP1hv+7Pvvt72pOLKPlYb
	GKfIlVy2Rzz1isflR3uJ9f+IYWUQyiH7b4GLLjPfHYvzpg7Bj8sJRe/MENbwzYx03zpqjx6LF8u
	GSzAW0GhCLR6cCFdiaALH1bQCZ/CJeOPOeCslKiKrvFMtt5/Ap42v65ZMYaRUz2zguJCjamgT7B
	Z6Ufg3NzBilUZSOdHIkb2Rqzfjpcj5wIemBnXhqt6PwIp+gnhz7Vkyi0lUBr0Ust9kf/rlZTIqa
	gEd/vfQFlyWKqPFesJpW8gFv7+mzy54qLC8V9bKXiYclp9Cgf86XGXx8p0TL5X1oS37S4K8x6i5
	0/4zqphNNgKvr9PoeLJuM51yu9aEDct80NtnlrnG6qy6uZJZKeQ+1UnGK6YWjsMA0JNdy7jVZVj
	XledBlV9xf8fh9Or7GwPHoeZQP1HipNSLQitcsqEG+C5b17CnJoxDPzYA9YuKhfj/ZR7qvxbSmZ
	iadJcF54iss2ZtY7ePZDFmBn+coOxy5GzU0tQcOgpBckyj4KF5J+pAsWYt9x/XkQ/e4Z9U+o7De
	Uu3/64WieLFChauVpuZ/MRnW20PSA3ApQWX2Q+THB+a+aP+XvVyPoV1zm0Y+vDeim7vQmjf0ulw
	GI9rbn8ykaxg0RQTkrJ2U4vg9hjZwmJzx+mB2fdwblQ7E
X-Received: by 2002:a05:7300:8185:b0:389:9662:df38 with SMTP id 5a478bee46e88-389e34c22afmr2859939eec.5.1796997474158;
        Fri, 11 Dec 2026 05:57:54 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:53 -0800 (PST)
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
Subject: [PATCH v2 12/17] rcutorture: Check NMI coverage
Date: Fri, 11 Dec 2026 21:56:25 +0800
Message-ID: <20261211135630.1294602-13-kunwu.chan@gmail.com>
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

A kvm.sh run can succeed without exercising the requested NMI path.
Check the saved scenario log after the run so the tester can choose
reader coverage, callback coverage or both.

Periodic statistics use printk continuations and can split across
console lines. Emit a single NMI coverage summary after the perf
events and statistics thread stop and the callback barrier completes.

Require one valid summary followed by SUCCESS from the same flavor.
Return 0 when the requested activity was observed, 4 when a successful
run lacked it, or 1 when the log or run failed a check.

Accept the optional printk priority prefix used with
console_msg_format=syslog when reading the final records. Recognize
malformed summary markers as candidates and reject them even when
the log also contains a valid summary.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2 
  - Document post-run usage and SKIP.
  - Accept syslog prefixes and reject malformed summary markers even
    when a valid summary follows.

 kernel/rcu/rcutorture.c                       | 22 +++++
 .../rcutorture/bin/kvm-recheck-nmi.sh         | 88 +++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index ae4d6f266f82b..3ec7fbe648a4f 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3476,6 +3476,27 @@ rcu_torture_stats_print(void)
 	writer_snap_valid = rtcp != NULL;
 }
 
+/* Print one complete record after the NMI sources stop and callbacks drain. */
+static void rcu_torture_nmi_coverage_print(void)
+{
+	unsigned long count, samples = 0;
+	unsigned int too_old = 0;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(rcu_torture_nmi_pipe); i++) {
+		count = atomic_long_read(&rcu_torture_nmi_pipe[i]);
+		samples += count;
+		if (i > 1 && count)
+			too_old = 1;
+	}
+	pr_alert("%s%s NMI coverage: reads=%lu samples=%lu too-old=%u calls=%lu callbacks=%lu\n",
+		 torture_type, TORTURE_FLAG,
+		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_read),
+		 samples, too_old,
+		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_call),
+		 (unsigned long)atomic_long_read(&n_rcu_torture_nmi_cb));
+}
+
 /*
  * Periodically prints torture statistics, if periodic statistics printing
  * was specified via the stat_interval module parameter.
@@ -4738,6 +4759,7 @@ rcu_torture_cleanup(void)
 	rcu_torture_mem_dump_obj();
 
 	rcu_torture_stats_print();  /* -After- the stats thread is stopped! */
+	rcu_torture_nmi_coverage_print();
 
 	if (err_segs_recorded) {
 		pr_alert("Failure/close-call rcutorture reader segments:\n");
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
new file mode 100755
index 0000000000000..04476b07a0e3b
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi.sh
@@ -0,0 +1,88 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Check NMI coverage after a kvm.sh run.
+# Usage: kvm-recheck-nmi.sh resdir [readers|calls|both]
+#
+# Pass the scenario result directory containing console.log. rcutorture
+# prints the final counts after the NMI sources stop and pending callbacks
+# drain. The log must contain exactly one final NMI coverage summary
+# followed by SUCCESS from the same torture flavor.
+#
+# readers requires at least one protected object sampled from NMI.
+# calls requires at least one callback submitted from NMI and a matching
+# number of completions. both (the default) requires both.
+#
+# Exit 0 if a successful run has the requested coverage. Exit 4 (SKIP)
+# if the run succeeded with a valid summary but lacked that coverage.
+# SKIP alone does not tell us whether the guest supports NMIs. Exit 1
+# if the run failed, a required record is missing or invalid, or a
+# counter check failed.
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+resdir="${1-}"
+mode="${2-both}"
+case "$mode" in
+readers|calls|both) ;;
+*) echo "Usage: $0 resdir [readers|calls|both]" >&2; exit 1 ;;
+esac
+if test -z "$resdir" || test ! -f "$resdir/console.log" ||
+   test ! -r "$resdir/console.log"
+then
+	echo "FAIL: unreadable console.log in $resdir" >&2
+	exit 1
+fi
+
+LC_ALL=C awk -v mode="$mode" '
+function fail(message) { print "FAIL: " message; exit 1 }
+function skip(message) { print "SKIP: " message; exit 4 }
+{
+	sub(/\r$/, "")
+	sub(/^<[0-9]+>/, "")
+	sub(/^\[[[:space:]]*[0-9]+\.[0-9]+\][[:space:]]*/, "")
+	sub(/^\[[[:space:]]*[CT][0-9]+\][[:space:]]*/, "")
+}
+/printk messages dropped/ { dropped = 1 }
+/^[^[:space:]]+-torture:[[:space:]]+NMI coverage([[:space:]:]|$)/ {
+	if (++summaries != 1 || results || NF != 8 || $3 != "coverage:" ||
+	    $4 !~ /^reads=(0|[1-9][0-9]*)$/ ||
+	    $5 !~ /^samples=(0|[1-9][0-9]*)$/ ||
+	    $6 !~ /^too-old=[01]$/ ||
+	    $7 !~ /^calls=(0|[1-9][0-9]*)$/ ||
+	    $8 !~ /^callbacks=(0|[1-9][0-9]*)$/) {
+		malformed = 1
+		next
+	}
+	flavor = $1
+	reads = substr($4, 7)
+	samples = substr($5, 9)
+	too_old = ($6 == "too-old=1")
+	calls = substr($7, 7)
+	callbacks = substr($8, 11)
+}
+/^[^[:space:]]+-torture:(---)?[[:space:]]+End of test:/ {
+	result_flavor = $1
+	sub(/---$/, "", result_flavor)
+	if (++results != 1 || result_flavor != flavor || $5 !~ /^SUCCESS:?$/)
+		bad_result = 1
+}
+END {
+	if (dropped) fail("console reports dropped printk messages")
+	if (!summaries) fail("missing final NMI coverage summary")
+	if (malformed) fail("invalid, duplicate or misplaced NMI coverage summary")
+	if (bad_result || !results) fail("missing matching successful test completion")
+	if (too_old) fail("NMI reader observed a too-old object")
+	# Compare decimal strings exactly, including counts beyond awk precision.
+	if (length(samples) > length(reads) ||
+	    (length(samples) == length(reads) && "n" samples > "n" reads))
+		fail("NMI object samples exceed reader count")
+	if (mode != "readers" && "n" calls != "n" callbacks)
+		fail("NMI callback count differs after cleanup")
+	if (mode != "calls" && samples == "0")
+		skip("no protected object sampled from NMI")
+	if (mode != "readers" && calls == "0")
+		skip("no callback submitted from NMI")
+	printf "PASS: NMI reads=%s object-samples=%s calls=%s callbacks=%s\n", \
+		reads, samples, calls, callbacks
+}' < "$resdir/console.log"
-- 
2.43.0

