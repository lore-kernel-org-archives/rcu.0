Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390902;
	b=VpF6Yx+Eb0UyAOQVfa1zczC75vKt8u8piRp/E7rh9ftOLmEuY0ZG/0jQCIv65lfVNhr7
	 hWStfgownCnXtDUEyuDmD+o5c4Ou7e+7EVk7NA/wqrORnJ6MSp1b88072qsGnjpuAZUmL
	 skqK0nOf1V6rqEk2YfN84jhrYwmRMSvpKrWBYjSTlXwmoCgHUA9ybTdVdT4B9NkCyXl3U
	 Vw8A8VKLQ3S3V+F58hJ1VfNJeBWTryhzULxKQhCRjqz8jcISLW9IRkREwJWIjJhOcQTN3
	 Y2B4FGrNtczAHU6JtatKJ0ZVX2alG+33IOjZk1LpkoZ6g/MwAYN8ifiqudbh0h84wtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390902;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=neMvPwByyNvHbynSlN6BkHTNLYbdlIoKHU972Khmamg=;
	b=wQQnLcYdecHMRwFjJW9QwBwI/y1egqc0iBtlJPOJPiqcUN3jpCaS1KC6SAg6njqwb7kF
	 edb33p4yZI/uRD2GGL9gIUWuTofzbaob71BlmFJ3XZR8WwH0P51JeGavA2/eAJmsEL2lg
	 JA23zg67fh6uRBHZzOJnVqNhgzwXLu9lklvCrGcJ+7F85Nlyyb8yZQ9NTpT8Z0ZyqPtRA
	 s/Dj9EXa5Dgv/lzGL0mll1CbrFO+foTkP9P/K3nSVx7Su4qRd9OkUHR1/QGue53s/+Eax
	 eXpMiucfsOTnRqeCTAUeS67Bc5v+RySqyX/VZfzXwVgTTuwMM4JELF3nCkosfZt1now==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxVXu097;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3A5606A321
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C3A5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxVXu097
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2891893a91.2
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:01:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390900; x=1798995700; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=neMvPwByyNvHbynSlN6BkHTNLYbdlIoKHU972Khmamg=;
        b=xxVXu097/aHkzpw0O5g/PQh2f5xMWAveqNCuTWYHtHgAC8B3+G/I39lKs6lYP/Nk84
         W0Y9CPmv0A24IN+3Oegq1dkWu/zN+Ynti05jGiAJzsiOd58+llYMMCZJp9UKOYAScjpu
         RWNKhnUpKQl/sca5PC33g/FSKyH7kyyy149GmHWcZxEQXHLYjxM0BcVVdh74PJB1uJNw
         GH9iX9ZTQ0uolec8qNhs62FXVP7PCYWUtLD1Vwtwj/synZYnPwHs7zt4KQ6xJjyfwNq2
         m3ReiHglSWVbKh8bdzkt+SbWmpbt6/80tEoOMIwreddhlTdnEL5SaZqsSg1LQ21gzflJ
         Sd+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390900; x=1798995700;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=neMvPwByyNvHbynSlN6BkHTNLYbdlIoKHU972Khmamg=;
        b=MW9Mn3jThx7zgVE4T0PknTefusQ0FcqdaJrML5c8LKuKZrw2b9Y6jMSE33JDEuHNtn
         NyYCAfsGhuxcwkz4Ew5sPQswQeJwFYc1KEiRYgGZB57471BkuEWZ5kjp6r7+Xg8iqh9Y
         24I0iv0Mlln3Vhjbf22WQY95bVhKC53Sh5fy4bGSq+eZ9pegkQa3PE06ThQbBu1fU+uY
         NI4h9YyAp96XIvnT5hALh988fTJm3QaepNKRhe8AkBCnPLYsvwjBa4Xt8IvZT0H/8CJC
         7+ZyYJEenT0q1WO5GN7ogJMCKkCKks+PZ8mHQYLmTNo76xJJrMrUQqMZH1vXIOhHPGeU
         3SLg==
X-Forwarded-Encrypted: i=1; AL+hErHjIAumVYwNpta2/Eeib1l9tujEtUSg9GkcwUflWASxzjRwmdlxs7Qhqab0Z1lkWRfeFII=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdrjJRPIFrqgkws+l/4O8pXECE9dyCMHOPk8WaXp/toh8vYRx1
	9O03j6R8euUoJNKyzNyveVLfo+I00PD30P1mFsV38gwdirSkBxzbCgY1BVL4UP+j
X-Gm-Gg: AZFdTZdT8vfV1WbUCJpcwjRqaRufa2w990mzAzzhg+mOxSnLZiQ3mQ2T8gaJbfh9I/0
	2V7yCD1qAvzHxA511lXzYjBAGuDdxrUH89VNFSDvVCf5r6n7qcflxOejzoue4Y6go3orOjY6Oto
	JvIrF+tuyaUwd2uesvMmJEgtd0hRiqbySOO3ti7kzs6phbBH5/iW1TJr0xZLi5MmTuZeVuFbTZA
	Kwfzd0KUOS7ObEpd7L+Qio715eVsOgBrW1FyBeBOxwa5SUtSVUI1Ir0gdXuIZ8KhYa1dL/1MuaM
	RPbav9GQzLQkLpH33l1OlYoWo3F7FrUN8s6oAjbg5OvoBush806dDRzl0kJMwhvjB+Uxkx+Y3Vs
	gVbju84ozE9QeTklk1nnBjqWy13OIb1pEnSAnbYa27zIZSTEBF+sFyOPjv4kNzUJ7BsobZC1JuI
	0KQO+Qg2e62pdpsmaROmI2wvjKHuVVFh9JYIrlyTSFkRI6NqKcV2GWOWtChv0aErbV3zvmgIa+p
	hzRuPL0bL0pKu8e9iSmIMPxjN27ofhbEFquhqI279Z9PjwgnPV8eXUBTo04d9whZGaCTiV+3g5W
	XpjZaMYVYwdK+S9e6XsF7jI48dVt/efFdKjuyVjDiies4DePC5ERIy7z5mwkQAqiQopm6Cp6vki
	PaRg2BEaZ3qUcvCDV3MQmKXcjLDwJK8a6clzf4yymxy7uF46c2qZ1TTeswP2FOCYJtA==
X-Received: by 2002:a17:90b:48c7:b0:3b9:47e8:159a with SMTP id 98e67ed59e1d1-3bbbb48d814mr13120228a91.20.1798390900378;
        Sun, 27 Dec 2026 09:01:40 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:39 -0800 (PST)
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
Subject: [PATCH 04/14] rcutorture: Check the entire scenario list before a rerun
Date: Mon, 28 Dec 2026 01:00:57 +0800
Message-ID: <14000a8c2f37f66b09958188452dc08119eb73a4.1798390398.git.kunwu.chan@gmail.com>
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

I left TREE.2 out of a simulated rcuscale rerun and removed its
qemu-cmd.  Recheck still printed the old 7 us 99th percentile for
TREE.2 alongside the new 2 us result for TREE and returned 0.

The reverse can happen too.  If the second batch has no qemu-cmd,
the first can overwrite its results before the rerun fails.

Check that the plan covers every directory with build or guest
records and that each listed scenario has a command.  Reject empty
batches and duplicate scenarios.  Use the same list for local and
remote runs, ignoring comments and blank lines.  Allow names such
as PREEMPT+DBG, which kvm.sh accepts in --configs.

This rules out partial reruns both in place and in a copy.  Either
would otherwise leave old results where recheck could find them.

Fixes: 7cf86c0b6279 ("torture: Add kvm-again.sh to rerun a previous torture-test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/functions.sh     |  10 ++
 .../selftests/rcutorture/bin/kvm-again.sh     | 106 ++++++++++++++----
 2 files changed, 96 insertions(+), 20 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/functions.sh b/tools/testing/selftests/rcutorture/bin/functions.sh
index 6e415ddb206f..590b99c57a2f 100755
--- a/tools/testing/selftests/rcutorture/bin/functions.sh
+++ b/tools/testing/selftests/rcutorture/bin/functions.sh
@@ -360,3 +360,13 @@ extract_ftrace_from_console() {
 
 	capture == 2'
 }
+
+# List directories with build or guest records.  A rerun must account for
+# every scenario that kvm-recheck.sh can find, even without a qemu-cmd.
+kvm_result_dirs ()
+{
+	find -H "$@" \( -name Make.defconfig.out -o -name Make.out -o -name qemu-cmd \
+		-o -name qemu-pid -o -name qemu-retval -o -name console.log \
+		-o -name kvm-test-1-run.sh.out -o -name builtkernel \
+		-o -name kvm-test-1-run-qemu.sh.out \) -printf '%h\n'
+}
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-again.sh b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
index 5ee19e98bff9..f71df5e9f6a0 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-again.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
@@ -28,13 +28,6 @@ then
 	echo "Usage: $scriptname /path/to/old/run [ options ]"
 	exit 1
 fi
-if ! cp "$oldrun/scenarios" $T/scenarios.oldrun
-then
-	# Later on, can reconstitute this from console.log files.
-	echo Prior run scenarios file does not exist: $oldrun/scenarios
-	exit 1
-fi
-
 if test -f "$oldrun/torture_suite"
 then
 	torture_suite="`cat $oldrun/torture_suite`"
@@ -183,6 +176,88 @@ echo ---- Re-run results directory: $rundir
 qemu_binary="$(find "$oldrun" -maxdepth 2 -name 'qemu-cmd' -type f 2>/dev/null | head -1 | xargs -r grep -v '^#' 2>/dev/null | awk 'NF { print $1; exit }')"
 boot_image="`identify_boot_image "$qemu_binary"`"
 
+if test "$oldrun" = "$rundir"
+then
+	# Check for a run having already happened.
+	find "$rundir" -name console.log -print > $T/oldrun-console.log
+	if test -s $T/oldrun-console.log
+	then
+		echo Run already took place in $rundir
+		if test "$arg_link" = inplace
+		then
+			usage
+		fi
+	fi
+fi
+
+if ! test -f "$oldrun/scenarios"
+then
+	echo "Prior run scenarios file does not exist: $oldrun/scenarios" >&2
+	exit 1
+fi
+
+# Use one validated list for local batches and for a remote copy.
+awk -v plan="$oldrun/scenarios" -v names="$T/planned" '
+{ sub(/(^|[[:space:]])#.*/, ""); }
+NF == 0 { next; }
+$1 !~ /^[0-9]+\.$/ || NF < 2 {
+	printf "%s:%d: expected a numbered batch with at least one scenario\n",
+	       plan, NR > "/dev/stderr";
+	exit 2;
+}
+{
+	for (i = 2; i <= NF; i++) {
+		if ($i !~ /^[A-Z0-9_+-]+(\.[0-9]+)?$/) {
+			printf "%s:%d: invalid scenario %s\n",
+			       plan, NR, $i > "/dev/stderr";
+			exit 2;
+		}
+		if (seen[$i]++) {
+			printf "%s:%d: duplicate scenario %s\n",
+			       plan, NR, $i > "/dev/stderr";
+			exit 2;
+		}
+		print $i > names;
+	}
+	$1 = ++batch ".";
+	print;
+}' "$oldrun/scenarios" > "$T/scenarios" || exit $?
+if ! test -s "$T/scenarios"
+then
+	echo "$scriptname: No scenarios to run in $oldrun/scenarios" >&2
+	exit 2
+fi
+
+# Recheck also sees results from any scenario omitted from the plan.
+(CDPATH= cd -- "$oldrun" && kvm_result_dirs . -mindepth 2) > "$T/results" || exit 1
+sort -u "$T/results" > "$T/dirs" || exit 1
+while IFS= read -r dir
+do
+	scenario=${dir#./}
+	if ! grep -Fxq -- "$scenario" "$T/planned"
+	then
+		echo "$scriptname: Scenario missing from plan: $scenario" >&2
+		exit 2
+	fi
+done < "$T/dirs"
+
+# Check every batch before rewriting any commands or starting a guest.
+while read -r scenario
+do
+	dir="$oldrun/$scenario"
+	if ! test -d "$dir"
+	then
+		echo "$scriptname: Missing scenario directory: $scenario" >&2
+		exit 2
+	fi
+	if ! test -f "$dir/qemu-cmd" ||
+	   ! grep -q '^[[:space:]]*[^#[:space:]]' "$dir/qemu-cmd"
+	then
+		echo "$scriptname: No QEMU command for scenario: $scenario" >&2
+		exit 3
+	fi
+done < "$T/planned"
+
 if test "$oldrun" != "$rundir"
 then
 	# Copy old run directory tree over and adjust.
@@ -192,6 +267,8 @@ then
 		echo "Cannot copy from $oldrun to $rundir."
 		usage
 	fi
+	rm -f "$rundir/scenarios" || exit 1
+	cp "$T/scenarios" "$rundir/scenarios" || exit 1
 	rm -f "$rundir"/*/{console.log,console.log.diags,qemu_pid,qemu-pid,qemu-retval,Warnings,kvm-test-1-run.sh.out,kvm-test-1-run-qemu.sh.out} "$rundir"/log
 	touch "$rundir/log"
 	echo $scriptname $args | tee -a "$rundir/log"
@@ -204,17 +281,6 @@ then
 	then
 		rm -f "$rundir"/*/vmlinux
 	fi
-else
-	# Check for a run having already happened.
-	find "$rundir" -name console.log -print > $T/oldrun-console.log
-	if test -s $T/oldrun-console.log
-	then
-		echo Run already took place in $rundir
-		if test "$arg_link" = inplace
-		then
-			usage
-		fi
-	fi
 fi
 
 # Find runs to be done based on their qemu-cmd files.
@@ -235,13 +301,13 @@ done
 grep '^#' $i | sed -e 's/^# //' > $T/qemu-cmd-settings
 . $T/qemu-cmd-settings
 
-grep -v '^#' $T/scenarios.oldrun | awk '
+awk '
 {
 	curbatch = "";
 	for (i = 2; i <= NF; i++)
 		curbatch = curbatch " " $i;
 	print "kvm-test-1-run-batch.sh" curbatch;
-}' > $T/runbatches.sh
+}' "$T/scenarios" > "$T/runbatches.sh" || exit $?
 
 if test -n "$dryrun"
 then
-- 
2.43.0

