Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391747;
	b=HHOkpNvQKXCb4m0yihLT61Z+sXWCSdBtxGTdQjNZqh0VBlsn2/eCZ848lLbUARRtiQB6
	 l+BNKc8yy+oFCuwiy1DITt8iwBT4x5rSRXpyL1Vgqnoctx12wZrfKzYRmh0UZ+q4S2D4H
	 XPM0+isFtIWuXNSxvPL98R3O/AcWv0+qYcfj3O0DQABstOpqlwPYMsEfHflisx1F1Nj8q
	 sORABMIWH3nVnZwKg+mrTpWfn2TyuWN0n1Z46pUDQUw3nFAYkl+5HjQK4izrD3C9Tkksa
	 Mzieex6qEtmTXKkXaqQwTobgN0yslPisegk5QO+jYxPKBfICwa6iVax0L08LuZ3P1Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qX2c5RWNIdvtic/HrVPqym/d5LSbIDEilmaJ793PZ7Y=;
	b=cQyVuReqrdt4aLKaJhXOCQed1baTvSfChH/SU2BmIxr8vRm1SoU90w/llhtnA3+FsN6b
	 7CRgsGyysPXNaYQAd3ZS3PTQh7aKjUOGrbiaI27cZfPtSlPZsC6vSfI1MCrU4lzEGImtI
	 AyCNP9+vB7GPpNlG+824Mr97FOMLfk2AxTZKd5RooW4rRdzX7iTPT/i3SE1KHYtcRAXz1
	 kJy2cSae4LwA/jgQwSx42Egn+dyptwsAHShw9WqYcJAJAAGnA0+4QCnux47mdSLx7FebU
	 3MBB6IAqe2Semx3pgrJlhlulZ8Xy3ImXDMMv7qrXzbsJ1xaJsEZ+hLxlOxsF7hD2ToA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l0bF8pq/";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44100606A327
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44100606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l0bF8pq/
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so6172883eec.1
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391746; x=1798996546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qX2c5RWNIdvtic/HrVPqym/d5LSbIDEilmaJ793PZ7Y=;
        b=l0bF8pq/b85nl/EJ82XQrydQ3fTHibNAxMYO8s/IQ+Y7gI+HSFMoKcOgDliv/jBGiu
         BFR4DM24DpUoY1NNa75F8K6GvRPiqrcU/UkHSMgiG69sY0UHBZ347j2eFVq8l1xS2nck
         ZQ/s4/lxDTCxoxaIVeHziGl+98dJFc4AZ8S2Ivhy3nzg8IAQ37U+Z0Ycz4M6TSo82l2W
         76DDHYAPpPVCHmn3DxJfOV9dMRt1/rSEMraSLg+QmcK9/KXTwx9uGoocQMujRVcSzq5D
         9Avkp9GDMMIlphlfVa1pykOCL8o7DIWYf/IMs+mOfAyCUyHYSSUCOaeWg7koXbRH6zWB
         mMOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391746; x=1798996546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qX2c5RWNIdvtic/HrVPqym/d5LSbIDEilmaJ793PZ7Y=;
        b=MepK/yHrAWxJ472iGACkomEfX8hqghkx6gHGLqfiHyMTMNDE2DhQBNiddJVrOtFKjh
         jIUDJ4VeE44neUurrHQVUIMNQ0ntWySEk6LI3oL4m276jvJiIfWPyVmPtyqEiCOwzdVD
         kwFt807XqJ2HHIcPu1XHJ5iJPjpy+Li8GZsA+iXIXm2aTbFHdg5XO5WRYb9YPBIoS8GS
         wvXjABS3OIMKezfX9Cmz3lU/lrH1yczzOfLDz+3wEq23NWIWwkLY400R93mR2NPgMoIJ
         Tpny3+NLYVhIFAJH7ncuwrhX5sQnXOI2/FWsppi+QXHJXt2Fipyi661horMcOudWvKCa
         RwSQ==
X-Forwarded-Encrypted: i=1; AL+hErFbgfWwHs59s7XBU4cBf7nmHm2dLN3cb3rmFuqmHfLFqkif75IOOB1vKcxlW9kTw90iOeA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi46mExn/KzbDW+RfrQMNqumqtfv4HqWMjyu9dHJxuQNTPyGgn
	g/YqZ489yAkaFFlWRmvXmLKgPM0hJJNh4UIHJTUgJadQh0S5Hu1X620f
X-Gm-Gg: AZFdTZfzEHXfJ6wsjwP1OsB+guAzGCWpRwxeJ1HGW9OJ+tI6sMXWUlcFazCNYQavoun
	EkWbm02QVIkNeUQpTVUz0vJEkedn3HvWyka0aaNA+LwmU58/73nrRo+wTS4C/JYiFAWT24KnJep
	50l3d7xUL+0t5RYBPEx/vOUUQpPn/cOEs7tYYSfxCvDST0sRKBMcKSOappTVZPd9yblhLYhqjY9
	Z0yDkfG+3mIYH0LJe1OCuqSi+xXDH1RvIelmdX799rOIpSbdL0ASj3Q6qV1sqrQqayMw2GmSjOD
	A44R9yBItLLl+LUZYQ8xsC/1Nxsaeytbku4JemmQH561NyM+AIo5i9LylvpUQHmZB4YL2QsumMF
	0sfnxgbmZcqUzWPdvyF3xXdmelEfMByPyNBxpq972j6KwLr6ahqYwra6VHoWu+YYozlOGU75Qkz
	jaYhEo38EmaVfJlup7K0et6rIjMqXN/ev2RvFRE1D68SoO/PUKHQ4pEsLe0HPzFv/1asiGtjMZA
	5D23SRi6lm0uPq/V8nML+2WtStU5xVkxdnUuyZ89YaQCT1x5MzrWGVaKQ0IBJgwxPhd3em79HHu
	7oRu9ruO0fnKiQFf4BFNJrg48GfkJVTZ3qGZevgSYsM7xCYpqM2IEEs9QIk6woNhWhBGR3kE+eq
	xHxl5LnUfbkUbFxDp7yYhw70qlD303kguBOWhZtIlIwZPX6wn9skuakwET7U8i9Um3A==
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr26147928eec.7.1798391746032;
        Sun, 27 Dec 2026 09:15:46 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm16920703eec.19.2026.12.27.09.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:45 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	shuah@kernel.org,
	frederic@kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 14/14] rcutorture: Test KVM result checking
Date: Mon, 28 Dec 2026 01:15:16 +0800
Message-ID: <079e748c0b0a46f84226041709dc5fc2dd7d5de0.1798390398.git.kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1798390398.git.kunwu.chan@gmail.com>
References: <cover.1798390398.git.kunwu.chan@gmail.com>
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

Remove one of two scheduled scenarios during a simulated build.
Check the first summary from kvm.sh and a later recheck.  Also
remove just Make.out from a successful run and a build-only run.

Run make with -sj2 and -s -j2 and recheck both builds after
replacing the top-level log.  Also copy an older silent build
that only recorded -s in that log.

Recheck a good scenario before and after checking the whole run.
In a mixed rcuscale run, only the good guest should contribute a
percentile.  Exercise read errors, failed directory searches and
writes to a full device.

Run tools/testing/selftests/rcutorture/bin/kvm-recheck-test.sh from
the kernel root.  It uses gawk and does not boot a guest.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-test.sh        | 481 ++++++++++++++++++
 1 file changed, 481 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-test.sh
new file mode 100755
index 000000000000..852d90b82894
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-test.sh
@@ -0,0 +1,481 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Test guest verdicts, nested results and rcuscale output.  Requires gawk.
+# Usage: kvm-recheck-test.sh
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+# Run from the kernel root.  No guest is launched.
+set -eu
+. tools/testing/selftests/rcutorture/bin/kvm-test-lib.sh
+
+one ()
+{
+	local name="$1" want="$2"
+
+	shift 2
+	scenario "$name" "$@"
+	check "$name" "$want" "$tmp/$name"
+}
+
+one success 0 0 success
+expect "remove the parser scratch directory" test -z "$(compgen -G "$tmp/parse-console.sh.*")"
+one stack 0 0 "[    2.419200][   T19] ${ok/hazptr/hazptr-stack}"$'\r\n'
+one raw-priority 0 - "<1>[    2.419200][   T19] $ok"$'\n' nocmd
+one unrelated 3 0 $'unrelated SUCCESS\n'
+one arbitrary-prefix 3 0 "[guest-wrapper] $ok"$'\n'
+one failure 3 0 "${ok/SUCCESS/FAILURE}"$'\n'
+one hotplug 3 0 "${ok/SUCCESS/HAZPTR_HOTPLUG}"$'\n'
+one mixed 3 0 "$ok"$'\n'"${ok/SUCCESS/HAZPTR_HOTPLUG}"$'\n'
+one duplicate 3 0 "$ok"$'\n'"$ok"$'\n'
+one empty 3 0 ''
+one no-console 3 0 -
+one no-status 3 - "$ok"$'\n'
+one exit1 3 1 "$ok"$'\n'
+one killed 3 137 "$ok"$'\n'
+one build-only 0 - - buildonly
+one in-place 3 0 $'unrelated SUCCESS\n' buildonly
+one in-place-output 3 - - buildonly kvm-test-1-run-qemu.sh.out
+one pending-with-old-success 3 0 success build.run
+one copied-rerun 3 - - buildonly rerun
+one bare-metal 0 - "$ok"$'\n' nocmd buildonly
+one before-cmd 3 - - nocmd
+check bad-first 0 "$tmp/no-status" "$tmp/success"
+check bad-last 3 "$tmp/success" "$tmp/no-status"
+
+# The parent run supplies the suite and the pending rerun marker.
+ln -s "$tmp/exit1/PREEMPT" "$tmp/failed-link"
+check failed-child 3 "$tmp/exit1/PREEMPT"
+check failed-child-dot 3 "$tmp/exit1/PREEMPT/."
+check failed-child-link 3 "$tmp/failed-link"
+ln -s "$tmp/success/PREEMPT" "$tmp/good-link"
+check success-child-link 0 "$tmp/good-link"
+
+# Ignore diagnostics left behind after removing a console.
+mkdir "$tmp/success/PREEMPT.2"
+touch "$tmp/success/PREEMPT.2/console.log.diags"
+check orphan-diagnostics 0 "$tmp/success"
+echo 'old warning' > "$tmp/success/PREEMPT.2/console.log.diags"
+check stale-diagnostics 0 "$tmp/success"
+rm -r "$tmp/success/PREEMPT.2"
+
+# Checking a whole run must not change a single scenario's result.
+scenario siblings 0 success
+good="$tmp/siblings/PREEMPT"
+cp -R "$good" "$good.2"
+echo "${ok/SUCCESS/FAILURE}" > "$good.2/console.log"
+echo '1. PREEMPT PREEMPT.2' > "$tmp/siblings/scenarios"
+check single-before 0 "$good"
+check sibling-console 3 "$tmp/siblings"
+check single-after 0 "$good"
+check single-failed 3 "$good.2"
+echo "$ok" > "$good.2/console.log"
+echo 'error: test build failure' > "$good.2/Make.out"
+check sibling-build 2 "$tmp/siblings"
+check single-after-build 0 "$good"
+check single-build-failed 2 "$good.2"
+
+scenario build-failed - - nocmd build.run
+rm "$tmp/build-failed/PREEMPT/"{builtkernel,vmlinux,bzImage}
+echo 'error: test build failure' > "$tmp/build-failed/PREEMPT/Make.out"
+check build-failed 2 "$tmp/build-failed"
+
+scenario lost-index/result 0 success
+rm "$tmp/lost-index/result/PREEMPT/Make.defconfig.out"
+touch "$tmp/lost-index/result/kvm-again.run"
+check lost-scenario-index 3 "$tmp/lost-index/result"
+check lost-scenario-index-recursive 3 "$tmp/lost-index"
+
+# A guest may have failed even if its build index has disappeared.
+scenario missing-index 1 "$ok"$'\n'
+rm "$tmp/missing-index/PREEMPT/Make.defconfig.out"
+check unindexed-status 3 "$tmp/missing-index"
+mv "$tmp/missing-index/torture_suite" "$tmp/missing-index/TORTURE_SUITE"
+check legacy-suite 3 "$tmp/missing-index"
+ln -s "$tmp/missing-index" "$tmp/latest"
+check linked-root 3 "$tmp/latest"
+mv "$tmp/missing-index/TORTURE_SUITE" "$tmp/suite"
+check lost-suite-failed-guest 3 "$tmp/missing-index"
+mv "$tmp/suite" "$tmp/missing-index/TORTURE_SUITE"
+scenario multi 0 success
+cp -R "$tmp/missing-index/PREEMPT" "$tmp/multi/PREEMPT.2"
+echo '1. PREEMPT PREEMPT.2' > "$tmp/multi/scenarios"
+check unindexed-second-guest 3 "$tmp/multi"
+echo 0 > "$tmp/multi/PREEMPT.2/qemu-retval"
+echo "${ok/SUCCESS/FAILURE}" > "$tmp/multi/PREEMPT.2/console.log"
+check unindexed-verdict 3 "$tmp/multi"
+echo "$ok" > "$tmp/multi/PREEMPT.2/console.log"
+check repeated-scenario 0 "$tmp/multi"
+
+scenario recursive/top 0 success
+check nested-success 0 "$tmp/recursive"
+scenario recursive/top/child 0 "${ok/SUCCESS/FAILURE}"$'\n'
+check nested-failure 3 "$tmp/recursive"
+check nested-mixed 3 "$tmp/recursive/top"
+scenario missing-dir 0 success
+echo '2. NOPREEMPT' >> "$tmp/missing-dir/scenarios"
+check missing-dir 3 "$tmp/missing-dir"
+mkdir "$tmp/missing-dir/NOPREEMPT"
+check empty-dir 3 "$tmp/missing-dir"
+check missing-results 1 "$tmp/absent"
+check no-arguments 1
+mkdir "$tmp/empty-results"
+check empty-results 1 "$tmp/empty-results"
+check empty-first 0 "$tmp/empty-results" "$tmp/success"
+check empty-last 1 "$tmp/success" "$tmp/empty-results"
+echo hazptr > "$tmp/empty-results/torture_suite"
+echo '1. PREEMPT' > "$tmp/empty-results/scenarios"
+check plan-without-results 3 "$tmp/empty-results"
+scenario config-error 0 success
+echo 'CONFIG_HAZPTR_TORTURE_TEST=y' > "$tmp/config-error/PREEMPT/ConfigFragment"
+check config-first 0 "$tmp/config-error" "$tmp/success"
+check config-last 1 "$tmp/success" "$tmp/config-error"
+mkdir -p "$tmp/build-log/PREEMPT"
+echo 'error: compilation failed' > "$tmp/build-log/PREEMPT/Make.out"
+check build-log-only 2 "$tmp/build-log"
+
+# With no shutdown timer, recheck can still report close calls.
+scenario close 0 success
+echo rcu > "$tmp/close/torture_suite"
+cat > "$tmp/close/PREEMPT/console.log" <<'EOF'
+rcu-torture: rtc: ffff ver: 900 wgps: 901 tfle: 0
+rcu-torture: Reader Batch: 111 222 1 0 0 0 0 0 0 0 0
+rcu-torture:--- End of test: SUCCESS
+EOF
+echo 'qemu -append "quiet rcutorture.shutdown_secs=-1"' > "$tmp/close/PREEMPT/qemu-cmd"
+check close-without-timeout 3 "$tmp/close"
+expect "report the count" grep -q '1 Reader Batch close calls' "$tmp/check.log"
+
+# A good console and a build-only marker both require their local build log.
+scenario lost-log 0 success
+rm "$tmp/lost-log/PREEMPT/Make.out" "$tmp/build-only/PREEMPT/Make.out"
+check lost-build-log 2 "$tmp/lost-log"
+mv "$tmp/lost-log/PREEMPT/Make.defconfig.out" "$tmp/defconfig"
+check lost-both-logs 2 "$tmp/lost-log"
+echo rcu > "$tmp/lost-log/torture_suite"
+check rcu-lost-both-logs 2 "$tmp/lost-log"
+echo hazptr > "$tmp/lost-log/torture_suite"
+mv "$tmp/defconfig" "$tmp/lost-log/PREEMPT/Make.defconfig.out"
+check lost-buildonly-log 2 "$tmp/build-only"
+mkdir -p "$tmp/import/PREEMPT"
+cp "$tmp/success"/{torture_suite,log} "$tmp/import/"
+echo "$ok" > "$tmp/import/PREEMPT/console.log"
+check console-only 0 "$tmp/import"
+
+# An incremental build can have no compiler output, even on a rerun.
+touch "$tmp/lost-log/PREEMPT/Make.out"
+TORTURE_TRUST_MAKE= check no-compilation 2 "$tmp/lost-log"
+echo 'kvm.sh --trust-make' > "$tmp/lost-log/log"
+check trusted-build 0 "$tmp/lost-log"
+echo 'kvm.sh --kmake-arg -Itests --qemu-args -s' > "$tmp/lost-log/log"
+TORTURE_TRUST_MAKE= check non-silent-build 2 "$tmp/lost-log"
+echo 'kvm.sh --kmake-arg -s' > "$tmp/lost-log/log"
+check silent-build 0 "$tmp/lost-log"
+
+# Older builds record -s only in the top-level log, which a copy replaces.
+check_status copy-silent 0 "$bin/kvm-again.sh" "$tmp/lost-log" --link copy \
+	--dryrun --rundir "$tmp/silent-copy"
+cp "$tmp/lost-log/PREEMPT"/{qemu-retval,console.log} "$tmp/silent-copy/PREEMPT/"
+check copied-silent-build 0 "$tmp/silent-copy"
+
+echo 'kvm-again.sh' > "$tmp/lost-log/log"
+echo 'Silent kernel build' > "$tmp/lost-log/PREEMPT/log"
+check silent-rerun 0 "$tmp/lost-log"
+rm "$tmp/lost-log/PREEMPT/log"
+echo '# TORTURE_TRUST_MAKE="y"; export TORTURE_TRUST_MAKE' >> "$tmp/lost-log/PREEMPT/qemu-cmd"
+check trusted-rerun 0 "$tmp/lost-log"
+
+# torture.sh saves the make exit status for allmodconfig, but no vmlinux.
+mkdir -p "$tmp/allmods/allmodconfig"
+cp -R "$tmp/success" "$tmp/allmods/hazptr"
+echo ' CC init/main.o' > "$tmp/allmods/allmodconfig/Make.out"
+echo 0 > "$tmp/allmods/allmodconfig/Make.exitcode"
+check allmodconfig-success 0 "$tmp/allmods"
+printf '2\n0\n' > "$tmp/allmods/allmodconfig/Make.exitcode"
+check allmodconfig-conflicting-status 2 "$tmp/allmods"
+echo 0 > "$tmp/allmods/allmodconfig/Make.exitcode"
+: > "$tmp/allmods/allmodconfig/Make.out"
+check allmodconfig-empty 2 "$tmp/allmods"
+echo ' CC init/main.o' > "$tmp/allmods/allmodconfig/Make.out"
+echo 2 > "$tmp/allmods/allmodconfig/Make.exitcode"
+touch "$tmp/allmods/allmodconfig/vmlinux"
+check allmodconfig-failure 2 "$tmp/allmods"
+mv "$tmp/allmods/allmodconfig/Make.out" "$tmp/build.out"
+check allmodconfig-lost-log 2 "$tmp/allmods"
+check allmodconfig-lost-log-alone 2 "$tmp/allmods/allmodconfig"
+echo 0 > "$tmp/allmods/allmodconfig/Make.exitcode"
+check allmodconfig-incomplete 2 "$tmp/allmods"
+mv "$tmp/build.out" "$tmp/allmods/allmodconfig/Make.out"
+check allmodconfig-restored 0 "$tmp/allmods"
+echo 'ERROR: test build failure' >> "$tmp/allmods/allmodconfig/Make.out"
+check allmodconfig-error 2 "$tmp/allmods"
+rm "$tmp/lost-log/PREEMPT/Make.out"
+check trusted-lost-log 2 "$tmp/lost-log"
+
+# An unprivileged user gets EACCES.  For root, force a read error
+# at offset zero instead.  The caller removes or discards the file.
+unreadable ()
+{
+	chmod 000 "$1"
+	if test -r "$1"
+	then
+		ln -sf /proc/self/mem "$1"
+	fi
+}
+touch "$tmp/lost-log/PREEMPT/Make.out"
+unreadable "$tmp/lost-log/PREEMPT/Make.out"
+check trusted-unreadable 2 "$tmp/lost-log"
+unreadable "$tmp/allmods/allmodconfig/Make.out"
+check allmodconfig-unreadable 2 "$tmp/allmods"
+
+# Let make suppress a real command and check the saved build setting.
+setup_tree
+cat > "$tmp/Makefile" <<'EOF'
+all:
+	: CC kernel/rcu/hazptrtorture.o
+	@touch vmlinux System.map Module.symvers bzImage
+clean oldconfig:
+	@:
+defconfig:
+	@touch .config
+EOF
+for flags in '-s -j2' '-sj2'
+do
+	ds="silent-$n"
+	check_status "build $flags" 0 "$testbin/kvm.sh" --no-initrd --buildonly \
+		--torture hazptr --configs PREEMPT --cpus 2 --kconfig CONFIG_NR_CPUS=2 \
+		--qemu-cmd qemu-system-x86_64 --bootimage bzImage --kmake-arg "$flags" \
+		--results "$tmp" --datestamp "$ds"
+	expect "record $flags" grep -qx 'Silent kernel build' "$tmp/$ds/PREEMPT/log"
+	echo 'kvm-again.sh' > "$tmp/$ds/log"
+	check "recheck $flags" 0 "$tmp/$ds"
+done
+
+# Exercise the first summary, before any manual recheck. Simulate a
+# lost second build by moving its entire directory out of the run.
+cat > "$testbin/kvm-test-1-run.sh" <<'EOF'
+#!/bin/bash
+case "$2" in
+*.2) mv "$2" "$TMPDIR/lost" ;;
+*) cp -R "$TMPDIR/success/PREEMPT/." "$2/"
+   mv "$2/build.wait" "$2/build.ready" ;;
+esac
+EOF
+first_run ()
+{
+	"$testbin/kvm.sh" --no-initrd --buildonly --torture hazptr \
+		--configs "$1" --cpus 1 --results "$tmp" --datestamp first
+}
+check_status "first summary fails" 3 first_run '2*PREEMPT'
+expect "first summary identifies the missing scenario" \
+	grep -q 'PREEMPT.2 missing scenario records' "$tmp/check.log"
+check first-recheck 3 "$tmp/first"
+cp "$tmp/first/scenarios" "$tmp/plan"
+check_status reused-datestamp 1 first_run PREEMPT
+expect "keep the previous plan" cmp "$tmp/plan" "$tmp/first/scenarios"
+
+# A stop request can end kvm-build.sh before it creates Make.defconfig.out.
+scenario stopped 0 success
+mkdir "$tmp/stopped/NOPREEMPT"
+touch "$tmp/stopped/NOPREEMPT/kvm-test-1-run.sh.out"
+rm "$tmp/stopped/scenarios"
+check stopped-before-config 2 "$tmp/stopped"
+echo '1. PREEMPT NOPREEMPT' > "$tmp/stopped/scenarios"
+check stopped-after-plan 2 "$tmp/stopped"
+echo rcu > "$tmp/stopped/torture_suite"
+check stopped-rcu 2 "$tmp/stopped"
+echo rcuscale > "$tmp/stopped/torture_suite"
+# Keep the successful sibling valid for the selected suite.
+cat > "$tmp/stopped/PREEMPT/console.log" <<'EOF'
+rcu-scale:--- Start of test: nreaders=1 nwriters=0 nexp=0
+rcu-scale: start: 0 end: 0 duration: 0 gps: 0 batches: 0
+EOF
+check stopped-rcuscale 2 "$tmp/stopped"
+
+# Configuration started, but the build stopped before creating Make.out.
+mkdir -p "$tmp/partial/result/PREEMPT"
+echo 'kvm.sh --torture hazptr' > "$tmp/partial/result/log"
+echo hazptr > "$tmp/partial/result/torture_suite"
+echo '1. PREEMPT' > "$tmp/partial/result/scenarios"
+touch "$tmp/partial/result/PREEMPT/Make.defconfig.out"
+check partial-build 2 "$tmp/partial/result"
+check partial-first 0 "$tmp/partial/result" "$tmp/success"
+check partial-last 2 "$tmp/success" "$tmp/partial/result"
+check partial-nested 2 "$tmp/partial"
+
+scenario no-diags 0 "${ok/SUCCESS/FAILURE}"$'\n'
+# A readable .diags directory would itself make kvm-find-errors.sh fail.
+ln -s missing/diagnostics "$tmp/no-diags/PREEMPT/console.log.diags"
+check cannot-write-diagnostics 3 "$tmp/no-diags"
+
+# Redirect just the parser's scratch file to a full device.
+cat > "$tmp/full" <<'EOF'
+mktemp ()
+{
+	local dir
+	dir=$(command mktemp "$@") || return
+	case "$dir" in
+	*/parse-console.sh.*) ln -s /dev/full "$dir/$full" ;;
+	esac
+	echo "$dir"
+}
+EOF
+scenario scratch 0 success
+echo 'WARNING: CPU: 0 PID: 1' >> "$tmp/scratch/PREEMPT/console.log"
+BASH_ENV="$tmp/full" full=diags check full-diags 3 "$tmp/scratch"
+printf '%s\n' 'hazptr-torture: ver: 0' "$ok" > "$tmp/scratch/PREEMPT/console.log"
+BASH_ENV="$tmp/full" full=seq check full-seq 3 "$tmp/scratch"
+
+# /dev/full opens successfully, but fails on the first write.
+ln -sf /dev/full "$tmp/no-diags/PREEMPT/console.log.diags"
+check write-verdict 3 "$tmp/no-diags"
+log="$tmp/scratch/PREEMPT/console.log"
+printf '%s\n' "$ok" 'WARNING: CPU: 0 PID: 1' > "$log"
+ln -sf /dev/full "$log.diags"
+check append-warning 3 "$tmp/scratch"
+# Recheck removes old per-test diagnostics before invoking the parser.
+echo "$ok" > "$log"
+echo diagnostic > "$log.extra.diags"
+ln -sf /dev/full "$log.diags"
+PATH="$bin:$PATH" TORTURE_SUITE=hazptr check_status append-extra 1 \
+	"$bin/parse-console.sh" "$log" PREEMPT
+
+scenario scale 0 -
+echo rcuscale > "$tmp/scale/torture_suite"
+echo 'kvm.sh --torture rcuscale' > "$tmp/scale/log"
+scale="$tmp/scale/PREEMPT"
+console="$scale/console.log"
+# An rcuscale guest can leave only part of its result behind.
+rm "$scale"/{Make.defconfig.out,qemu-retval}
+check scale-rcu-no-result 3 "$tmp/scale"
+touch "$scale/buildonly"
+check scale-rcu-build-only 0 "$tmp/scale"
+echo 'rcu-scale:--- Start of test: nreaders=1 nwriters=0 nexp=0' > "$console"
+echo 'rcu-scale: start: 0 end: 0 duration: 0 gps: 0 batches: 0' >> "$console"
+check scale-rcu-import 0 "$tmp/scale"
+rm "$scale/buildonly"
+echo 0 > "$scale/qemu-retval"
+check scale-rcu-unindexed 0 "$tmp/scale"
+
+echo 'NOTE: qemu-system-x86_64 either did not run or was interactive' > "$console"
+check scale-launcher-note 3 "$tmp/scale"
+echo 'Linux version 6.8.0-rc1' > "$console"
+check_scale scale-boot-only 3 '' "$tmp/scale"
+echo "Total time taken by all kfree'ers: 9000 ns, loops: 10, batches: 1" > "$console"
+check_scale scale-kfree 0 '' "$tmp/scale"
+
+cat > "$console" <<'EOF'
+rcu-scale: start: 100 end: 2100 duration: 2000 gps: 1 batches: 1
+rcu-scale: 0 writer-duration: 0 2000
+EOF
+check_scale scale-valid 0 2 "$tmp/scale"
+sed 's/^/<6>[   12.123456][   T78] /' "$console" > "$tmp/caller"
+mv "$console" "$tmp/plain"
+mv "$tmp/caller" "$console"
+check_scale scale-caller 0 2 "$tmp/scale"
+mv "$tmp/plain" "$console"
+unreadable "$tmp/scale/scenarios"
+check_scale unreadable-plan 1 '' "$tmp/scale"
+rm "$tmp/scale/scenarios"
+echo '1. PREEMPT' > "$tmp/scale/scenarios"
+: > "$tmp/scale/torture_suite"
+check empty-suite 1 "$tmp/scale"
+echo > "$tmp/scale/torture_suite"
+check blank-suite 1 "$tmp/scale"
+echo rcuscale > "$tmp/scale/torture_suite"
+unreadable "$tmp/scale/torture_suite"
+check unreadable-suite 1 "$tmp/scale"
+check unreadable-parent-suite 1 "$scale"
+rm "$tmp/scale/torture_suite"
+echo rcuscale > "$tmp/scale/torture_suite"
+
+# find can print usable records before failing on a nested directory.
+cat > "$tmp/fail-find" <<'EOF'
+find ()
+{
+	command find "$@" || return
+	case "$*" in
+	*"$fail"*) return 1 ;;
+	esac
+}
+EOF
+for fail in scenarios Make.out
+do
+	BASH_ENV="$tmp/fail-find" fail="$fail" check_scale "find-$fail" 1 '' "$tmp/scale"
+done
+
+# Only the specified analyzer fails.  A fallback could hide a real error.
+cat > "$tmp/fail-gawk" <<'EOF'
+if test "${0##*/}" = "$fail"
+then
+	gawk () { return 73; }
+fi
+EOF
+BASH_ENV="$tmp/fail-gawk" fail=kvm-recheck-rcuscale.sh \
+	check_scale scale-printk-error 3 '' "$scale"
+cp "$console" "$tmp/printk"
+# Reach the ftrace threshold, first without and then with a matching end.
+for ntrace in {1..100}
+do
+	echo "task 0 11us : rcu_exp_grace_period: rcu $ntrace start"
+done >> "$console"
+check_scale scale-fallback 0 2 "$scale"
+echo 'task 0 14us : rcu_exp_grace_period: rcu 100 end' >> "$console"
+check_scale scale-ftrace 0 3 "$scale"
+sed -i 's/^/[   12.123456][   C12] /' "$console"
+check_scale scale-ftrace-caller 0 3 "$scale"
+BASH_ENV="$tmp/fail-gawk" fail=kvm-recheck-rcuscale-ftrace.sh \
+	check_scale scale-ftrace-error 3 '' "$scale"
+mv "$tmp/printk" "$console"
+touch "$tmp/scale/kvm-again.run"
+check_scale scale-rerunning 3 '' "$tmp/scale"
+check_scale scale-rerunning-child 3 '' "$scale"
+ln -s "$scale" "$tmp/scale-link"
+check_scale scale-rerunning-link 3 '' "$tmp/scale-link"
+check_scale scale-rerunning-dot 3 '' "$scale/."
+rm "$tmp/scale/kvm-again.run"
+touch "$scale/build.run"
+check_scale scale-running 3 '' "$tmp/scale"
+rm "$scale"/{build.run,qemu-retval}
+check_scale scale-no-status 3 '' "$tmp/scale"
+mv "$scale/qemu-cmd" "$tmp/scale-cmd"
+check_scale scale-imported 0 2 "$tmp/scale"
+mv "$tmp/scale-cmd" "$scale/qemu-cmd"
+echo 1 > "$scale/qemu-retval"
+check_scale scale-failed 3 '' "$tmp/scale"
+
+# A failed guest must not suppress its successful sibling's measurements.
+cp -R "$scale" "$scale.2"
+echo 0 > "$scale.2/qemu-retval"
+sed 's/2100/7100/; s/2000/7000/g' "$console" > "$scale.2/console.log"
+echo '1. PREEMPT PREEMPT.2' > "$tmp/scale/scenarios"
+check_scale scale-mixed 3 7 "$tmp/scale"
+rm -r "$scale.2"
+echo '1. PREEMPT' > "$tmp/scale/scenarios"
+echo 0 > "$scale/qemu-retval"
+
+touch "$scale/build.run"
+check scale-rcu-pending 3 "$tmp/scale"
+rm "$scale/build.run"
+touch "$scale/Make.defconfig.out"
+echo 1 > "$scale/qemu-retval"
+check scale-rcu-error 3 "$tmp/scale"
+echo 0 > "$scale/qemu-retval"
+rm "$scale/Make.defconfig.out"
+echo 'WARNING: CPU: 0 PID: 1 at kernel/rcu/rcuscale.c:1 test' >> "$console"
+check scale-rcu-warning 3 "$tmp/scale"
+touch "$scale/Make.defconfig.out"
+rm "$console"
+
+# A successful sibling must not hide a missing rcuscale scenario.
+mkdir "$tmp/nested"
+cp -R "$tmp/success" "$tmp/nested/good"
+mv "$tmp/scale" "$tmp/nested/scale"
+rm -r "$tmp/nested/scale/PREEMPT"
+check scale-missing-nested 3 "$tmp/nested"
+rm "$tmp/nested/scale/scenarios"
+touch "$tmp/nested/scale/kvm-again.run"
+check scale-pending-nested 3 "$tmp/nested"
+
+finish
-- 
2.43.0

