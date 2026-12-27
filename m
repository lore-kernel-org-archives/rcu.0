Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391744;
	b=amqrFeNhS8BGzqYRW72Ww5hvs/KYJItsH0hO7t+g9IBYc8K9nv4O7GyUcIrZi7q+LByH
	 SZ3tD2qRoimSGei5YF4TUVtnuiOFjmqjhFGD3wAFU4EwBt7hPToODgOwKTYHf3Aim0GYI
	 4zSGWw9HPIe40aXZmNEWLhuVLIdUC5P2pw5SBy8udLQbb20/G3omfY+ZjkYsQlfPNxaWP
	 w2pgZWp8LxUfwOC+0JIFV3E9ubcMP7h67iNvlNeX+NGBRY1beT0E2wiT3lAMLQSEDC7p6
	 mn671t+KWNmyYXRQqYZ5gPtTznS8ZmpSSZqspCoBjiuJYXMpYa5oIexE9U7t3p69c+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EBTrvJw02npjKbwiFXHDHe0jJSc6XQ+yfvGxroNla9Q=;
	b=nBdDVtamRvU2oV6tTMBMnUQrjgROQ9tS9EK9J77Xk1Sn/qAzJ4gx9S/O6/SlWNADZ6c4
	 7z/VZZm1RW2jhkvKmUMRXHZAi0joFEx7jGyG4EJVVCsDKrRm8RNqEBKNva8wIofCyK/po
	 uL+AXZHOl3U1HBOZ0gXP1eIiuPKImxT7S5kTIJTk67xpToNHjXjRvdiEJecnJR1INkx61
	 fwhYqBCo0UrVU4RVriktVzu1zQwXL2Tf+jC9t/urkdOfcTnNrBLtYdqnda2/7Pi99kpc9
	 OmAbIqayIBnr4otM/c4yl/g+dBPDcsUOPCBaBTF6CCSiXjmirkvFYbBYhchxMmIkDZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNFjSqJa;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C08606A324
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C08606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LNFjSqJa
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ab58f2d41so11126241eec.0
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391742; x=1798996542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EBTrvJw02npjKbwiFXHDHe0jJSc6XQ+yfvGxroNla9Q=;
        b=LNFjSqJaR0z862/krkKmHsozbwBjE/QF5GMS/dAfxajcmi81X4DK2DLO9uUqGNz81r
         /tJ+XWOmaElJTZw2xUkewch90UO5pOr1KUr7Jftv+o8zv9ElI4BO5dqwUa+dt/ssxM4M
         6KN26uvNXnb2Vl8jNVRw8itJJWN1fiiesHxChawT2k4CFahlsvabZupp8ArOnr/LtWjd
         crWqbcHSQwu71rdV2dagcZaouZdGiH4aBt421e2o3OX4LHhK80fHttHUPDlIugbWnJ/w
         k/F/bOyurpLLf5SM5qzJ7WvyQjGb7wDDVjI+WaqIl32Uryn7FvP0MF5+mA2fRjk6p3lt
         YJAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391742; x=1798996542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EBTrvJw02npjKbwiFXHDHe0jJSc6XQ+yfvGxroNla9Q=;
        b=LvStSG8dKo2CyMXY/t1uiHk7yBVnJv6TWVWSzyVSbixpMdpCAvAfqWOYG2rDRRcIhM
         gE7pdc5AOy+vD4UcG1xZHLGg4EqlCTW6pICyHPx6fhuG6D8ptT895WQBfymBLFJvVmOw
         KU3gz75FhBUxfPJ9X5qgRh+eoPKYja1Kj3zLAM1jpoUgUB/e6JIOL2BOa31Hwp6Ca/0w
         zKExj0m9ycck0/e6/oWP4bhhyF0stjT3xWltGSg5c/tAK7PAyx/8YFT2qmcq7CAgvNZl
         UkCYOaWqoxycfm0c1GYJ7X/gcvVgoe3cTc2PwpVC8Mp5uX84/rE9skxo/qlIL9r08v7S
         CD0w==
X-Forwarded-Encrypted: i=1; AL+hErFngXjqlZOwDZtBnK3s6h6b7ZP/f2QH+Lqor9p1bfaCsx9U/sN0TAhn6eOeisJ2w6vb51M=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFqeWo9hF7taqmPXUs7NoKMi9GGlPfuVXVk+2292LiPL3eHCc7
	+A1Hr2iuwBAEDEe1O5knTDwhqIAe8d0zz1XHy2PK/Q/aXYv0dLeqIqCllOZNQ/AU
X-Gm-Gg: AZFdTZcDPXpE1ZSdU+WkQOnYXx0HelkS4SNITJXArV9V3IK4UAwA4ks/w0Vkqi5oqVi
	ZF/YhTK2WHqwUCDhWmeeUlamBIlgq0xIstbKn5dhNr2ZEbTGItcBPkqS1OX0qL3sozu8+DeLNTG
	Bl3aQ/DgZdPe5rmsrWtGWcPpWcQARYnfGcnwQh9fVW3mtN9xeTR08PwioGmfEMoRGoETd3Afttt
	cN0/84jfHnjqyh+yj9BibcfZZrUFDbDyfug07F2slWhWEbBzLBTF3QwAjZH8iqZRTvX25QZH2di
	SG9eKNVt0ls95sEYajHamjyJ1fj7y7CGgjLtty1AaRx63zz9wYwkNKuqyZfEBLvAWs4eoP9kz5r
	1Lip0O/m2tY6JXlXZdMIphF0UlIOlbunKx8QhbKF2Sy02d4ECDQJlqhKpZUk4/A2zYfgTMlo9Ng
	xGcK2XrMGVuWRRQYR12m22aO3Z4vhv0NcIQMZSowJlQ62nVtY1CNcTiL2ebdhI2B/p8M9q68WSm
	E/QpbcrBpbeJuxjrttyDVBICRZnscZfXoHKIf9lFTWz8OAEXXw6fRx2R5QiCruF7FsS4J3LcPfk
	WJnX+ucObSNujPviH5jgN0LrBjEbyDBlnb82CryS1BdUNP9Vm/n7dcGz+8U0XDQBkg0gS4+NS4u
	97ziTN8t67H1f1/wPcL6HlWg8WpWqwgCNEqK6URswSTDxR34hUkSJ3lUHjq6rP7lTw0gR4dZtAo
	sIXdTjzobIUoI=
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr21595818eec.19.1798391742198;
        Sun, 27 Dec 2026 09:15:42 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm16920703eec.19.2026.12.27.09.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:41 -0800 (PST)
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
Subject: [PATCH 13/14] rcutorture: Test KVM reruns and saved QEMU commands
Date: Mon, 28 Dec 2026 01:15:15 +0800
Message-ID: <642308453b25f6c12c96a9674e3435b05137e48f.1798390398.git.kunwu.chan@gmail.com>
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

A saved command can pass bash -n and still give the kernel the wrong
reader count.  Rewrite a saved command twice and check that the
second command calls the QEMU stub exactly once with the expected
arguments.  Check the rates printed by recheck as well.

Fail a copy after the old samples have reached the destination.
Drop a directory after the plan check to exercise a batch failure.
Hold back the QEMU exit status until the monitor waits for it.
With a two-CPU topology, fail the second affinity calculation and
check that neither guest started.

Run tools/testing/selftests/rcutorture/bin/kvm-again-test.sh from the
kernel root.  It uses gawk and timeout and does not boot a guest.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-again-test.sh          | 546 ++++++++++++++++++
 .../selftests/rcutorture/bin/kvm-test-lib.sh  | 114 ++++
 2 files changed, 660 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-again-test.sh
 create mode 100644 tools/testing/selftests/rcutorture/bin/kvm-test-lib.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-again-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-again-test.sh
new file mode 100755
index 000000000000..c6d3c7044c62
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-again-test.sh
@@ -0,0 +1,546 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Test rerun plans, copying results and rewriting saved QEMU commands.
+# Usage: kvm-again-test.sh
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+# Run from the kernel root.  No guest is launched.
+set -eu
+. tools/testing/selftests/rcutorture/bin/kvm-test-lib.sh
+
+setup_tree
+again ()
+(
+	cd "$tmp" || exit 1
+	"$testbin/kvm-again.sh" "$@"
+)
+
+# Lose the second directory after preflight, on entry to the batch.
+mv "$testbin/kvm-test-1-run-batch.sh" "$testbin/batch"
+cat > "$testbin/kvm-test-1-run-batch.sh" <<'EOF'
+#!/bin/sh
+mv MISSING "$TMPDIR/${PWD##*/}.missing" || exit 1
+exec "$(dirname "$0")/batch" "$@"
+EOF
+chmod +x "$testbin/kvm-test-1-run-batch.sh"
+
+check_interrupted_batch ()
+{
+	local name="$1" link="$2" plan="$3" armed="${4-}" rd="$tmp/$1"
+
+	printf '%s' "$plan" > "$rd/scenarios"
+	if test -n "$armed"
+	then
+		mkdir "$rd/MISSING"
+		cp "$rd/PREEMPT/qemu-cmd" "$rd/MISSING/"
+	fi
+	check_status "$name batch" 2 again "$rd" --link "$link"
+	expect "$name pending" test -f "$rd/kvm-again.run"
+	if test -n "$armed"
+	then
+		expect "$name started" test -f "$rd/PREEMPT/build.run"
+		expect "$name stale PID" test ! -e "$rd/PREEMPT/qemu-pid"
+		expect "$name stale status" test ! -e "$rd/PREEMPT/qemu-retval"
+	fi
+}
+
+scenario interrupted - - buildonly
+check_interrupted_batch interrupted inplace $'1. PREEMPT MISSING\n' armed
+check interrupted 3 "$tmp/interrupted"
+
+scenario interrupted-rerun 0 success
+echo 12345 > "$tmp/interrupted-rerun/PREEMPT/qemu-pid"
+check_interrupted_batch interrupted-rerun inplace-force $'1. PREEMPT MISSING\n' armed
+check interrupted-rerun 3 "$tmp/interrupted-rerun"
+expect "explain how to retry an interrupted rerun" grep -Fq -- '--link inplace-force' \
+	"$tmp/check.log"
+
+# Check for a missing status without also failing on the missing scenario.
+rm -f "$tmp/interrupted-rerun/kvm-again.run" "$tmp/interrupted-rerun/PREEMPT/build.run"
+echo '1. PREEMPT' > "$tmp/interrupted-rerun/scenarios"
+check interrupted-rerun-awaiting-status 3 "$tmp/interrupted-rerun"
+echo 0 > "$tmp/interrupted-rerun/PREEMPT/qemu-retval"
+check interrupted-rerun-status-arrived 0 "$tmp/interrupted-rerun"
+
+# A successful second batch must not hide the first one's failure.
+cat > "$testbin/kvm-test-1-run-batch.sh" <<'EOF'
+#!/bin/sh
+test "$1" != "$FAIL_BATCH" || exit 73
+echo "$RESULT" > "$1/console.log"
+echo 0 > "$1/qemu-retval"
+EOF
+scenario batches - - buildonly
+rd="$tmp/batches"
+cp -R "$rd/PREEMPT" "$rd/PREEMPT.2"
+printf '1. PREEMPT\n2. PREEMPT.2\n' > "$rd/scenarios"
+FAIL_BATCH=PREEMPT check_status first-batch-failure 73 again "$rd" --link inplace
+expect "skip the second batch" test ! -e "$rd/PREEMPT.2/console.log"
+RESULT="$ok" check_status retry-both-batches 0 again "$rd" --link inplace-force
+expect "clear the rerun marker on success" test ! -e "$rd/kvm-again.run"
+mv "$testbin/batch" "$testbin/kvm-test-1-run-batch.sh"
+
+# Both reruns abort before any scenario can be marked pending.
+scenario interrupted-before-first 0 success
+check_interrupted_batch interrupted-before-first inplace-force $'1. MISSING PREEMPT\n'
+check interrupted-before-first 3 "$tmp/interrupted-before-first"
+
+scenario empty-scenario-list 0 success
+check_interrupted_batch empty-scenario-list inplace-force ''
+check empty-scenario-list 3 "$tmp/empty-scenario-list"
+
+# Reject an ordinary in-place rerun before marking, but an accepted
+# forced rerun must be pending even when the entire plan is missing.
+scenario no-plan 0 success
+rm "$tmp/no-plan/scenarios"
+for mode in inplace inplace-force
+do
+	check_status "no plan $mode" 1 "$bin/kvm-again.sh" "$tmp/no-plan" --link "$mode"
+	if test "$mode" = inplace
+	then
+		check rejected-rerun 0 "$tmp/no-plan"
+	else
+		check missing-plan 3 "$tmp/no-plan"
+	fi
+done
+
+scenario partial-scenario-list 0 success
+printf '/bin/false\n# seconds=1\n' > "$tmp/partial-scenario-list/PREEMPT/qemu-cmd"
+check_interrupted_batch partial-scenario-list inplace-force $'1. PREEMPT\n2. # no scenario\n'
+check partial-scenario-list 3 "$tmp/partial-scenario-list"
+
+scenario duplicate-scenario 0 success
+printf '/bin/false\n# seconds=1\n' > "$tmp/duplicate-scenario/PREEMPT/qemu-cmd"
+check_interrupted_batch duplicate-scenario inplace-force $'1. PREEMPT PREEMPT\n'
+check duplicate-scenario 3 "$tmp/duplicate-scenario"
+
+check_dryrun ()
+{
+	local title="$1" want="$2" rd="$3"
+
+	shift 3
+	check_status "$title" "$want" "$bin/kvm-again.sh" "$rd" --dryrun "$@"
+}
+
+mkdir "$tmp/bin"
+scenario remote-invalid - -
+printf '1. PREEMPT\n2.\n' > "$tmp/remote-invalid/scenarios"
+check_dryrun remote-invalid-batch 2 "$tmp/remote-invalid" --remote \
+	--rundir "$tmp/res/bad-batch"
+printf '1. MISSING PREEMPT\n' > "$tmp/remote-invalid/scenarios"
+check_dryrun remote-missing-scenario 2 "$tmp/remote-invalid" --remote \
+	--rundir "$tmp/res/missing"
+echo '1. PREEMPT' > "$tmp/remote-invalid/scenarios"
+rm "$tmp/remote-invalid/PREEMPT/qemu-cmd"
+check_dryrun remote-missing-command 3 "$tmp/remote-invalid" --remote \
+	--rundir "$tmp/res/missing-command"
+
+# A missing command in batch two must not cost us the first result.
+scenario late 0 success
+cp -R "$tmp/late/PREEMPT" "$tmp/late/PREEMPT.2"
+rm "$tmp/late/PREEMPT.2/qemu-cmd"
+printf '1. PREEMPT\n2. PREEMPT.2\n' > "$tmp/late/scenarios"
+check_dryrun late-remote 3 "$tmp/late" --remote --link inplace-force
+check_dryrun late-local 3 "$tmp/late" --link inplace-force
+printf '/bin/false\n# seconds=1\n' > "$tmp/late/PREEMPT/qemu-cmd"
+cp "$tmp/late/PREEMPT/qemu-cmd" "$tmp/cmd"
+check_status late-batch 3 again "$tmp/late" --link inplace-force --duration 2s
+expect "keep the first command" cmp "$tmp/cmd" "$tmp/late/PREEMPT/qemu-cmd"
+expect "keep the first result" grep -Fxq "$ok" "$tmp/late/PREEMPT/console.log"
+
+# kvm.sh accepts '+' in a configuration name.
+scenario plus - -
+mv "$tmp/plus/PREEMPT" "$tmp/plus/PREEMPT+DBG"
+echo '1. PREEMPT+DBG' > "$tmp/plus/scenarios"
+check_dryrun plus 0 "$tmp/plus" --link inplace
+
+scenario command-empty 0 success
+echo '# no guest command' > "$tmp/command-empty/PREEMPT/qemu-cmd"
+check_dryrun command-empty 3 "$tmp/command-empty" --link inplace-force
+
+scenario remote-source 0 success build.run
+printf '# first batch\n\n4. PREEMPT # one scenario\n' > "$tmp/remote-source/scenarios"
+echo previous-build > "$tmp/remote-source/re-run"
+cp "$tmp/remote-source/PREEMPT/qemu-cmd" "$tmp/original-cmd"
+cp "$tmp/remote-source/scenarios" "$tmp/original-plan"
+for mode in soft hard
+do
+	copied="$tmp/res/$mode"
+	check_dryrun "remote-$mode" 0 "$tmp/remote-source" --remote \
+		--link "$mode" --rundir "$copied"
+	expect "$mode skips stale state" test ! -e "$copied/PREEMPT/build.run"
+	expect "$mode keeps original state" test -f "$tmp/remote-source/PREEMPT/build.run"
+	expect "$mode source command" cmp "$tmp/original-cmd" "$tmp/remote-source/PREEMPT/qemu-cmd"
+	expect "$mode source plan" cmp "$tmp/original-plan" "$tmp/remote-source/scenarios"
+	expect "$mode source link" grep -qx 'previous-build' "$tmp/remote-source/re-run"
+	printf '1. PREEMPT\n' > "$tmp/normalized"
+	expect "$mode batch numbering" cmp "$tmp/normalized" "$copied/scenarios"
+	printf '%s\n' "$ok" > "$copied/PREEMPT/console.log"
+	echo 0 > "$copied/PREEMPT/qemu-retval"
+	check "remote-$mode-result" 0 "$copied"
+done
+
+scenario nested/old 0 success
+check_dryrun nested-remote 0 "$tmp/nested/old" --remote --rundir "$tmp/send/res/new"
+expect "stage the remote batch script" test -x "$tmp/send/bin/kvm-test-1-run-batch.sh"
+
+scenario multi 0 success
+cp -R "$tmp/multi/PREEMPT" "$tmp/multi/PREEMPT.2"
+rm "$tmp/multi/PREEMPT.2/Make.defconfig.out"
+echo '1. PREEMPT PREEMPT.2' > "$tmp/multi/scenarios"
+check_dryrun repeated-plan 0 "$tmp/multi" --remote --rundir "$tmp/res/repeated"
+printf '/bin/false\n# seconds=1\n' > "$tmp/multi/PREEMPT/qemu-cmd"
+check_interrupted_batch multi inplace-force $'1. PREEMPT\n'
+check omitted-scenario 3 "$tmp/multi"
+
+# A previous measurement can survive even after its qemu-cmd is lost.
+scenario stale 0 -
+echo rcuscale > "$tmp/stale/torture_suite"
+mkdir "$tmp/stale/notes" "$tmp/stale/PREEMPT.2"
+cat > "$tmp/stale/PREEMPT.2/console.log" <<'EOF'
+rcu-scale: start: 100 end: 7100 duration: 7000 gps: 1 batches: 1
+rcu-scale: 0 writer-duration: 0 7000
+EOF
+check_dryrun stale-console-copy 2 "$tmp/stale" --rundir "$tmp/res/stale"
+check_dryrun stale-console 2 "$tmp/stale" --link inplace-force
+expect "identify the omitted scenario" grep -Fq 'Scenario missing from plan: PREEMPT.2' \
+	"$tmp/check.log"
+mv "$tmp/stale/PREEMPT.2/console.log" "$tmp/stale/PREEMPT/"
+for record in qemu-retval builtkernel
+do
+	touch "$tmp/stale/PREEMPT.2/$record"
+	check_dryrun "omitted-$record" 2 "$tmp/stale" --link inplace-force
+	rm "$tmp/stale/PREEMPT.2/$record"
+done
+check_dryrun ignore-unrelated-directories 0 "$tmp/stale" --link inplace-force
+
+# Fail after copying the old measurements but before removing them.
+check_scale original-sample 0 7 "$tmp/stale"
+cat > "$tmp/fail-copy" <<'EOF'
+cp ()
+{
+	command cp "$@" || return 1
+	test "$1" != -R
+}
+EOF
+BASH_ENV="$tmp/fail-copy" check_dryrun failed-copy 1 "$tmp/stale" --rundir "$tmp/partial"
+check_scale partial-copy 3 '' "$tmp/partial"
+check_scale partial-child 3 '' "$tmp/partial/PREEMPT"
+
+# Check the original files before any simulated result collection.
+scenario original 0 success
+ln -s "$tmp/original" "$tmp/current"
+echo prior > "$tmp/original/PREEMPT/qemu-affinity"
+echo old-trace > "$tmp/original/PREEMPT/console.log.ftrace"
+echo old-summary > "$tmp/original/kcsan.sum"
+touch "$tmp/original/STOP.1"
+cp -R "$tmp/original" "$tmp/before"
+for mode in copy hard soft
+do
+	copied="$tmp/res/from-link-$mode"
+	check_dryrun "copy-link-$mode" 0 "$tmp/current" --link "$mode" --rundir "$copied"
+	expect "$mode independent directory" test ! -L "$copied"
+	expect "$mode original results" diff -qr "$tmp/before" "$tmp/original"
+	for old in PREEMPT/qemu-affinity PREEMPT/console.log.ftrace STOP.1 kcsan.sum
+	do
+		expect "$mode discards $old" test ! -e "$copied/$old"
+	done
+done
+
+check_dryrun recursive-copy 1 "$tmp/original" --rundir "$tmp/current/sub/run"
+expect "keep a recursive copy out of the source" test ! -e "$tmp/original/sub"
+
+# Even a default name can collide with an existing run.
+cat > "$testbin/date" <<'EOF'
+#!/bin/sh
+case "$1" in
++%Y.%m.%d-%H.%M.%S-again) echo fixed-again ;;
+*) exec /bin/date "$@" ;;
+esac
+EOF
+chmod +x "$testbin/date"
+dest="$testbin/../res/fixed-again"
+mkdir -p "$dest"
+cp -R "$tmp/before/." "$dest/"
+check_status collision 1 again "$tmp/original" --dryrun
+expect "keep previous results on collision" diff -qr "$tmp/before" "$dest"
+rm "$testbin/date"
+
+# A dry run must leave a completed run paired with its original command.
+scenario preview 0 success
+cp "$tmp/preview/PREEMPT/qemu-cmd" "$tmp/saved-cmd"
+check_dryrun preview-inplace 0 "$tmp/preview" --link inplace-force \
+	--bootargs hazptrtorture.nreaders=0
+expect "in-place preview keeps the recorded command" \
+	cmp -s "$tmp/saved-cmd" "$tmp/preview/PREEMPT/qemu-cmd"
+
+touch "$tmp/preview/kvm-again.run"
+check_dryrun preview-pending 0 "$tmp/preview" --link inplace-force
+check keep-pending 3 "$tmp/preview"
+
+scenario linked-scenario 0 success
+mv "$tmp/linked-scenario/PREEMPT" "$tmp/target"
+ln -s "$tmp/target" "$tmp/linked-scenario/PREEMPT"
+check_dryrun linked-scenario 2 "$tmp/linked-scenario" --rundir "$tmp/res/linked"
+
+# An unrelated link must not let an in-place preview rewrite another run.
+scenario other - - buildonly
+scenario local - - buildonly
+ln -s "$tmp/other/PREEMPT" "$tmp/local/other"
+cp "$tmp/other/PREEMPT/qemu-cmd" "$tmp/before-cmd"
+for mode in inplace inplace-force
+do
+	check_dryrun "linked-$mode" 2 "$tmp/local" --link "$mode" --bootargs foo=1
+	expect "$mode keeps linked command" cmp "$tmp/before-cmd" "$tmp/other/PREEMPT/qemu-cmd"
+done
+check_dryrun physical-parent 0 "$tmp/local/other/.." --rundir "$tmp/res/physical"
+expect "resolve .. after following the link" grep -Fxq "$tmp/other" "$tmp/res/physical/re-run"
+
+scenario jitter - - buildonly
+sed -i 's/quiet"/quiet hazptrtorture.shutdown_secs=2" -s -S/' "$tmp/jitter/PREEMPT/qemu-cmd"
+echo '# seconds=2' >> "$tmp/jitter/PREEMPT/qemu-cmd"
+echo '# TORTURE_JITTER_START=". jitterstart.sh 1 /old 2 100 10"' >> "$tmp/jitter/PREEMPT/qemu-cmd"
+check_dryrun jitter 0 "$tmp/jitter" --rundir "$tmp/res/jitter" --duration 5s \
+	--bootargs hazptrtorture.nreaders=4 --bootargs 'hazptrtorture.nreaders="0"'
+expected='quiet hazptrtorture.shutdown_secs=5 hazptrtorture.nreaders=4 hazptrtorture.nreaders="0"'
+jitterdir="$tmp/res/jitter/PREEMPT"
+cmd="$jitterdir/qemu-cmd"
+expect "preserve kernel argument order and trailing QEMU options" \
+	grep -Fq -- "-append \"$expected\" -s -S" "$cmd"
+expect "redirect the kernel and console to the copy" grep -Fq -- \
+	"-kernel $jitterdir/bzImage -serial file:$jitterdir/console.log" "$cmd"
+expect "monitor duration" grep -Fxq '# seconds=5' "$cmd"
+expect "jitter arguments and duration" \
+	grep -Fxq "# TORTURE_JITTER_START=\". jitterstart.sh 1 $tmp/res/jitter 5 100 10\"" "$cmd"
+
+# A second rerun must recognize quoted values and alternate parameter spellings.
+scenario quoted - - buildonly
+echo 'qemu -append "quiet hazptrtorture.shutdown_secs=\"8\""' > "$tmp/quoted/PREEMPT/qemu-cmd"
+check_dryrun escaped-duration 0 "$tmp/quoted" --rundir "$tmp/res/escaped" --duration 13s
+expect "update escaped duration" \
+	grep -Fq 'hazptrtorture.shutdown_secs=13"' "$tmp/res/escaped/PREEMPT/qemu-cmd"
+check_dryrun quoted 0 "$tmp/quoted" --rundir "$tmp/res/quoted" \
+	--bootargs 'hazptrtorture.torture-type=hazptr hazptrtorture.shutdown_secs="8"'
+check_dryrun quoted-again 0 "$tmp/res/quoted" --rundir "$tmp/res/quoted-again" \
+	--duration 13s --bootargs hazptrtorture.torture_type=hazptr-stack
+cmd="$tmp/res/quoted-again/PREEMPT/qemu-cmd"
+expected='qemu -append "quiet hazptrtorture.shutdown_secs=13'
+expected+=' hazptrtorture.torture_type=hazptr-stack"'
+expect "update quoted duration and replace a dashed parameter" grep -Fxq "$expected" "$cmd"
+
+# Init arguments can have the same names as kernel parameters.
+scenario separator - - buildonly
+echo 'qemu -append "quiet rcuscale.shutdown_secs=2 -- initarg rcuscale.shutdown_secs=9" -s -S' \
+	> "$tmp/separator/PREEMPT/qemu-cmd"
+check_dryrun separator 0 "$tmp/separator" --rundir "$tmp/res/sep" \
+	--duration 20s --bootargs rcuscale.scale_type=hazptr
+check_dryrun separator-again 0 "$tmp/res/sep" --rundir "$tmp/res/sep2" \
+	--duration 30s --bootargs 'rcuscale.scale-type=rcu -- another'
+expected='qemu -append "quiet rcuscale.shutdown_secs=30 rcuscale.scale-type=rcu'
+expected="$expected -- initarg rcuscale.shutdown_secs=9 another\" -s -S"
+expect "keep kernel overrides before -- and preserve init arguments" \
+	grep -Fxq "$expected" "$tmp/res/sep2/PREEMPT/qemu-cmd"
+
+# Run only the commands generated from this fixture.  Check the arguments
+# seen by QEMU, since valid shell syntax can still split the -append value.
+scenario init-quote - - buildonly
+echo 'qemu -append "quiet" -s -S' > "$tmp/init-quote/PREEMPT/qemu-cmd"
+qemu ()
+{
+	calls=$((calls + 1))
+	test "$#" = 4 && test "$1" = -append && test "$2" = "$expected" &&
+	test "$3" = -s && test "$4" = -S
+}
+
+run_qemu ()
+{
+	local calls=0
+
+	source "$1" && test "$calls" = 1
+}
+
+check_args ()
+{
+	local name="$1" expected="quiet $4"
+	local cmd="$tmp/res/$name-2/PREEMPT/qemu-cmd"
+
+	check_dryrun "$name" 0 "$tmp/init-quote" --rundir "$tmp/res/$name-1" --bootargs "$2"
+	check_dryrun "$name-again" 0 "$tmp/res/$name-1" --rundir "$tmp/res/$name-2" --bootargs "$3"
+	expect "$name shell syntax" bash -n "$cmd"
+	expect "$name kernel and init arguments" run_qemu "$cmd"
+}
+
+override='hazptrtorture.nreaders=0 -- nextarg'
+check_args escaped-init 'hazptrtorture.nreaders=4 -- initprobe=\"alpha\" -v' "$override" \
+	'hazptrtorture.nreaders=0 -- initprobe="alpha" -v nextarg'
+check_args quoted-init 'hazptrtorture.nreaders=4 -- initprobe="alpha" -v' "$override" \
+	'hazptrtorture.nreaders=0 -- initprobe=alpha -v nextarg'
+check_args quoted-separator 'key=\"a -- b\" hazptrtorture.nreaders=4 -- initprobe' "$override" \
+	'key="a -- b" hazptrtorture.nreaders=0 -- initprobe nextarg'
+check_args quoted-standalone 'hazptrtorture.nreaders=4 "--" initprobe' \
+	'hazptrtorture.nreaders=0 "--" nextarg' \
+	'hazptrtorture.nreaders=0 -- initprobe nextarg'
+check_args escaped-standalone 'hazptrtorture.nreaders=4 \"--\" initprobe' \
+	'hazptrtorture.nreaders=0' 'hazptrtorture.nreaders=0 -- initprobe'
+check_args quoted-value 'dyndbg=\"file foo.c +p\" x=1' 'dyndbg=off' 'x=1 dyndbg=off'
+check_args quoted-name 'key=\"a  x=1 b\" x=1' 'x=2' 'key="a  x=1 b" x=2'
+check_args quoted-override 'quietly=1' 'key="a -- b" x=1 -- initprobe' \
+	'quietly=1 key="a -- b" x=1 -- initprobe'
+check_dryrun unclosed-quote 1 "$tmp/init-quote" --rundir "$tmp/res/bad-quote" \
+	--bootargs 'key=\"unterminated'
+
+# Rewrite an entire quoted assignment, not just a quoted value.
+for arg in '"rcutorture.shutdown_secs=60"' '\"rcutorture.shutdown_secs=60\"'
+do
+	rd="$tmp/res/timeout-$n"
+	check_dryrun whole-argument 0 "$tmp/init-quote" --rundir "$rd" --bootargs "$arg"
+	cmd="$rd/PREEMPT/qemu-cmd"
+	timeout_arg=$("$bin/kvm-transform.sh" --shutdown-secs rcutorture < "$cmd")
+	expect "read the quoted timeout" test "$timeout_arg" = 60
+	check_dryrun replace-timeout 0 "$rd" --rundir "$rd-new" --duration 15s
+	expected='quiet rcutorture.shutdown_secs=15'
+	expect "replace the entire timeout" run_qemu "$rd-new/PREEMPT/qemu-cmd"
+done
+
+# Bash removes quotes around a saved "--".  Recheck must use the last
+# kernel timeout, not one in a quoted value, an init argument or a comment.
+scenario rates - - buildonly
+args='quiet rcutorture.shutdown_secs=-1 key=\"a -- b\" locktorture.shutdown_secs=0x1e'
+init='rcutorture.shutdown_secs=90 locktorture.shutdown_secs=90 scftorture.shutdown_secs=90'
+printf 'qemu -append "%s "--" %s" -s -S\n# seconds=120\n' "$args" "$init" \
+	> "$tmp/rates/PREEMPT/qemu-cmd"
+scf='scftorture.shutdown_secs=10 scftorture.shutdown-secs=\"0x1e\"'
+check_dryrun rates 0 "$tmp/rates" --rundir "$tmp/res/rates" --duration 15s --bootargs "$scf"
+rd="$tmp/res/rates/PREEMPT"
+expected='quiet rcutorture.shutdown_secs=15 key="a -- b" locktorture.shutdown_secs=15'
+expected+=' scftorture.shutdown_secs=10 scftorture.shutdown-secs="0x1e"'
+expected+=" -- $init"
+expect "replace disabled and hex timeouts, keep explicit overrides" run_qemu "$rd/qemu-cmd"
+for suite in rcu lock scf
+do
+	echo "$suite" > "$rd/../torture_suite"
+	case "$suite" in
+	rcu) echo 'rcu-torture: ver: 900 foo' ;;
+	lock) echo 'Writes:  Total: 900 foo' ;;
+	scf) echo 'scf-torture: scf_invoked_count ver: 1800 foo' ;;
+	esac > "$rd/console.log"
+	echo SUCCESS >> "$rd/console.log"
+	check "$suite summary" 0 "$rd"
+	rate='(60/s)'
+	test "$suite" != lock || rate='(60 per second)'
+	expect "$suite rate from kernel arguments" grep -Fq "$rate" "$tmp/check.log"
+done
+
+# Wake the monitor only after the guest is reaped.  Hold its status
+# until the monitor waits for the writer, or returns without waiting.
+scenario delayed - - build.run
+printf '/bin/false\n# seconds=0\n' > "$tmp/delayed/PREEMPT/qemu-cmd"
+mkfifo "$tmp/reaped" "$tmp/release"
+cat > "$tmp/monitor" <<'EOF'
+sleep () { read -r writer <&3; }
+wait ()
+{
+	if test "$BASH_SUBSHELL" = 0
+	then
+		test "$1" = "$writer" || exit 1
+		echo release >&4
+		builtin wait "$@"
+	else
+		builtin wait "$@"
+		status=$?
+		echo "$BASHPID" >&3
+		read -r <&4
+		test -f "$resdir/build.run" || return 99
+		return "$status"
+	fi
+}
+. "$1" "$2"
+echo release >&4
+builtin wait
+EOF
+unset TORTURE_AFFINITY TORTURE_KCONFIG_GDB_ARG TORTURE_NO_AFFINITY
+unset TORTURE_JITTER_START TORTURE_JITTER_STOP
+check_status delayed-writer 0 timeout 10 bash "$tmp/monitor" \
+	"$bin/kvm-test-1-run-qemu.sh" "$tmp/delayed/PREEMPT" 3<>"$tmp/reaped" 4<>"$tmp/release"
+expect "publish status before clearing build.run" grep -qx 1 "$tmp/delayed/PREEMPT/qemu-retval"
+expect "clear build.run after a failed guest" test ! -e "$tmp/delayed/PREEMPT/build.run"
+
+# Exercise the real CPU allocator on a fixed two-CPU topology.
+cat > "$testbin/kvm-assign-cpus.sh" <<'EOF'
+#!/bin/sh
+echo 'numnodes=1; nodecpus[0]=2; cpu[0][0]=0; cpu[0][1]=1; curnode=0; curcpu[0]=0;'
+EOF
+cat > "$testbin/kvm-test-1-run-qemu.sh" <<'EOF'
+#!/bin/sh
+echo "$TORTURE_AFFINITY" > "$1/started"
+rm -f "$1/build.run"
+EOF
+initial_plan ()
+{
+	"$testbin/kvm.sh" --no-initrd --dryrun script --torture hazptr --configs PREEMPT \
+		--cpus 2 --kconfig CONFIG_NR_CPUS=2 "$@"
+}
+check_status initial-affinity 0 initial_plan
+expect "assign both CPUs" grep -Fxq 'export TORTURE_AFFINITY=0,1' "$tmp/check.log"
+check_status no-affinity 0 initial_plan --no-affinity
+expect "disable initial affinity" test "$(grep '^export TORTURE_AFFINITY=' "$tmp/check.log")" \
+	= 'export TORTURE_AFFINITY='
+
+# Catch use of plain awk even on hosts where it defaults to gawk.
+mkdir "$tmp/awk-bin" "$tmp/batch"
+ln -s /bin/false "$tmp/awk-bin/awk"
+cat > "$tmp/awk-bin/gawk" <<'EOF'
+#!/bin/sh
+for arg
+do
+	if test "$arg" = "scenario=$FAIL_CPU"
+	then
+		exit 73
+	fi
+done
+exec "$REAL_GAWK" "$@"
+EOF
+chmod +x "$tmp/awk-bin/gawk"
+export REAL_GAWK=$(command -v gawk)
+run_batch ()
+(
+	cd "$tmp/batch" || exit 1
+	PATH="$tmp/awk-bin:$testbin:$PATH" FAIL_CPU="$1" \
+		timeout 10 kvm-test-1-run-batch.sh PREEMPT PREEMPT.2
+)
+for d in "$tmp/batch"/PREEMPT{,.2}
+do
+	mkdir "$d"
+	printf '/bin/false\n# TORTURE_CPU_COUNT=1\n' > "$d/qemu-cmd"
+done
+echo '# TORTURE_JITTER_START="touch jitter.started"' >> "$tmp/batch/PREEMPT/qemu-cmd"
+check_status fail-second-affinity 73 run_batch PREEMPT.2
+expect "do not start jitter on failure" test ! -e "$tmp/batch/jitter.started"
+expect "do not start the first guest" test ! -e "$tmp/batch/PREEMPT/started"
+expect "do not start the second guest" test ! -e "$tmp/batch/PREEMPT.2/started"
+check_status batch-affinity 0 run_batch ""
+expect "assign CPU 0" grep -qx 0 "$tmp/batch/PREEMPT/started"
+expect "assign CPU 1" grep -qx 1 "$tmp/batch/PREEMPT.2/started"
+
+# Reuse the first build to generate a real command without starting QEMU.
+scenario saved - - buildonly
+mkdir "$tmp/saved/PREEMPT.2"
+touch "$tmp/saved/testid.txt"
+save_command ()
+{
+	PATH="$PWD/$bin:$PATH" CONFIGFRAG="$PWD/$bin/../configs/hazptr" \
+	TORTURE_BUILDONLY=1 TORTURE_NO_AFFINITY=no-affinity TORTURE_ALLOTED_CPUS=2 \
+	TORTURE_QEMU_CMD=qemu-system-x86_64 TORTURE_MOD=hazptrtorture \
+		"$bin/kvm-test-1-run.sh" "$PWD/$bin/../configs/hazptr/PREEMPT" \
+		"$tmp/saved/PREEMPT.2" 20 '' ''
+}
+check_status save-command 0 save_command
+cmd="$tmp/saved/PREEMPT.2/qemu-cmd"
+expect "record --no-affinity" grep -qx '# TORTURE_NO_AFFINITY=no-affinity' "$cmd"
+grep '^# TORTURE_NO_AFFINITY=' "$cmd" >> "$tmp/batch/PREEMPT/qemu-cmd" || :
+check_status saved-no-affinity 0 run_batch PREEMPT.2
+expect "leave the first guest unbound" grep -qx '' "$tmp/batch/PREEMPT/started"
+expect "clear the second CPU assignment" grep -qx '' "$tmp/batch/PREEMPT.2/started"
+
+finish
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-lib.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-lib.sh
new file mode 100644
index 000000000000..04b2dc6b1774
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-lib.sh
@@ -0,0 +1,114 @@
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Build temporary torture results and check script output without a guest.
+# Usage: Source from the KVM test scripts, from the kernel root.
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+export LC_ALL=C
+bin=tools/testing/selftests/rcutorture/bin
+tmp=$(mktemp -d)
+export TMPDIR="$tmp"
+trap 'rm -rf "$tmp"' EXIT
+ok='hazptr-torture:--- End of test: SUCCESS: nreaders=4 nwriters=1'
+n=0
+failed=0
+
+# Run the real scripts with selected tools replaced in a private tree.
+setup_tree ()
+{
+	testbin="$tmp/$bin"
+	mkdir -p "$testbin"
+	cp "$bin"/*.sh "$testbin/"
+	ln -s "$PWD/$bin/../configs" "$testbin/../configs"
+}
+
+# Use "success" for a valid console and "-" to omit a status or console.
+scenario ()
+{
+	local rd="$tmp/$1" d="$tmp/$1/PREEMPT" flag
+
+	mkdir -p "$d"
+	echo 'kvm.sh --torture hazptr' > "$rd/log"
+	echo hazptr > "$rd/torture_suite"
+	echo '1. PREEMPT' > "$rd/scenarios"
+	touch "$d"/{Make.defconfig.out,.config,ConfigFragment,ConfigFragment.input}
+	touch "$d"/{builtkernel,vmlinux,bzImage,qemu-output}
+	echo ' CC kernel/rcu/hazptrtorture.o' > "$d/Make.out"
+	echo 'qemu-system-x86_64 -kernel bzImage -serial file:console.log -append "quiet"' \
+		> "$d/qemu-cmd"
+	test "$2" = - || echo "$2" > "$d/qemu-retval"
+	case "$3" in
+	-) ;;
+	success) echo "$ok" > "$d/console.log" ;;
+	*) printf '%s' "$3" > "$d/console.log" ;;
+	esac
+	shift 3
+	for flag
+	do
+		case "$flag" in
+		buildonly)
+			echo 'kvm.sh --torture hazptr --buildonly' > "$rd/log"
+			touch "$d/buildonly"
+			;;
+		rerun) touch "$rd/re-run" ;;
+		nocmd) rm "$d/qemu-cmd" ;;
+		*) touch "$d/$flag" ;;
+		esac
+	done
+}
+
+# Record a failure without skipping the remaining checks.
+expect ()
+{
+	local title="$1"
+
+	shift
+	n=$((n + 1))
+	if "$@"
+	then
+		echo "ok $n - $title"
+	else
+		echo "not ok $n - $title"
+		failed=1
+	fi
+}
+
+check_status ()
+{
+	local title="$1" want="$2" rc=0
+
+	shift 2
+	"$@" > "$tmp/check.log" 2>&1 || rc=$?
+	if test "$rc" = 3 && test "$1" = "$bin/kvm-recheck.sh" &&
+	   ! grep -q 'Summary: ' "$tmp/check.log"
+	then
+		rc="3 without a summary"
+	fi
+	expect "$title" test "$rc" = "$want"
+	if test "$rc" != "$want"
+	then
+		echo "# Expected $want, got $rc"
+		sed 's/^/# /' "$tmp/check.log"
+	fi
+}
+
+check ()
+{
+	check_status "$1" "$2" "$bin/kvm-recheck.sh" "${@:3}"
+}
+
+check_scale ()
+{
+	local p99
+
+	check "$1 exit status" "$2" "$4"
+	p99=$(sed -n 's/^99th percentile grace-period duration: //p' "$tmp/check.log")
+	expect "$1 percentiles" test "$p99" = "$3"
+}
+
+finish ()
+{
+	echo "1..$n"
+	exit "$failed"
+}
-- 
2.43.0

