Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390912;
	b=mVmLPZaSbLmSUP6wmbrPu0KPJVYupQG8ofUDiXK4LrGLgX/BObYwDS7ZOHkDp4uTJbJP
	 qOkikMWFEo8EPLnP2nsZNEoBcSxjsSsUEfWMf6ItrsB/OUcXnKfnQl534EPr6xqYrmbkg
	 P1Mq+6sZtP5OqhxFiYgGC7zMvGOLX0hmIZRWBAyZl8B9VLjKJQ8lw0W0yVKY7h7SLGjbh
	 Ib+OK/bHGBa3FR23DvWtDXL/p414/v47Sd/CsttJHycyNpbw7Wa0LjxOphjYE6AgnMF+v
	 OQpngrg3yM+yIUfYTxvmArVijD0c9Xo6iIBu4krcjV5k8EJpF0yjT5GAlRvSMBX7L3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mFmK6pCeTP7px8P50DCmXx0bnzoT/HYA7O2SxJ1B/8k=;
	b=gbOdIdKvuiFMSNkRZvF7lSxXKXMKjgXoa2SiIwW3xvyqMsfcCrxFv+ktBHaPAypnMyQQ
	 kUNqsvvzBq9UhybZDfWv3TB93O0Vs3yIVK29mq7ZKV+HvQK1Pd9+M8jR7L1OPdssJl0oY
	 ZyFgsolmot0p26dZPLRf4U2ZrBLMWfp1nWxNrYKC9v/RJXwX13uulHe5CVtSWgjaBXlY5
	 L1KYbN6bQNWkmX0aMrLsa5bbh3B0o8OYieHHkrL3EOd3HlN35T6aG0eGhgS98i0LeHDuL
	 cfJySWKEyd9Sg6LV2eSxkP3wCmkn6a5sSod3yt3/8iM+QS6D+VL82TOtD9TcmoF//ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcCqIBkp;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5ADD606A324
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:01:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5ADD606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcCqIBkp
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3f051738eso2688902a12.2
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:01:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390911; x=1798995711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mFmK6pCeTP7px8P50DCmXx0bnzoT/HYA7O2SxJ1B/8k=;
        b=VcCqIBkpV9MOnhSNSS2BdqmLtVECml/N/SoBCOYdLjol7O3TgATmNyYp0iDhrCQeYS
         3ZrHof2idC5CdEGvoAqaIZeHGVEWkOPrsrnmI9J3hKYLolal8FmzDNWcBTeCJ2PPSKr0
         jAzgYZVuMY5fcjsM7qy1Qwd2ADczfaJgq4fAUVju5teqXf+983ChU7TIprtRcx5ExNNM
         uT+rGAb/GfPyUkd/kwMWq0lSn6agV4x6+JGJp5/wlow704lBN35BpTuT/jGh0uad5KYq
         damLpTY4WOWftGUrLGAlcn2ON+9AZZf6v6brup3DRQ6+CZph83tjnozJwZ0sNQnRTiwS
         rhEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390911; x=1798995711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mFmK6pCeTP7px8P50DCmXx0bnzoT/HYA7O2SxJ1B/8k=;
        b=xthnE2QsUipks0sDFNgeGa2avovDrxk9Bo8gO7p925I3sIOB0rzgGqMeZZ3anHkh7G
         EtLnuDKrZdgmu3We0GYnxJLbqOtzsYrn4pkOWI/oVth6OVTxJEXnz/DTgm21r3UIb8/S
         DBRtbGv9RIuTEfuqIskN63M962aMw/E+7bGYt4G2ICMXPvLsReET2dfQidOQL0k6wNvG
         X/5ZBFGsRsZ6I2BXsbbzlUlQwSCnZGDMnXeP461BcTbZKqITMoghv3+mpPwrAISkHtSu
         gz7HyAksk59V+2wofN7qDRODT95/LDe6TlW77QFNlfepmJozJr8XSu22s2mg1A4maXqg
         rPSQ==
X-Forwarded-Encrypted: i=1; AL+hErGQrnxAgmWmbAjv7JrE6BtbScP1gL01vDeC5gANLAxrimj0p6h2Y3xsBn/z3KefGH92niU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwDdhOic4+YkyXT8mUz/I/RZr5DTwNVO2Xwuc+3gtLz5X2Sq6G
	IoLqmZaTowqFpGJlvwJ8czEyOxgujz7S4EaxMekoaPeD4dT/HuH+N5ZG
X-Gm-Gg: AZFdTZejmHXWMOV2XohFfA0jYv63stIRAn6q9taha914ljDnY4Tyrufy6PgwK+VtLMT
	6cnRm+zuKlLgePb6ym3aPLlo3x00UVXD3dxeESOCsE3/1uDjFotU9ojLqyZPmTraNlSy2wfYTaX
	sOeWlgnh2Mu84oWvsmas7JNTr2Mb0Et+38qnUkcZBcVYWjENAZMcEZnmkmJZYt5B7c79RZ7tOnq
	+HcfDmWqK1aVjlwYKdVkmDmxkmTrIYRbMxYaEdu6GTL1QEQq64TEndWCUrKNXGQ5WfwRO8kuFW/
	e/JwiQjb/kiggvhTnjumnfDIkJE3XfhKKk9SR7upYWKaRddr0q8oHS0hNKDENfchNHrizvj4ZGA
	m28rmJSYUXYNhJX85f/kYjqEYV+oSyQ8RUIBZcDEIvScdjzyamsVj7Qjv9DLh8gK652MA9aoZBZ
	51gY32RmnuKrCUGMm2J3v44Epig938B70hu3jU/gulZxmefVxUppAGq6LdxzYpFkyG10fteLj44
	emABqdOq1+k0WoNFEFUcEu1a+IvQXAUa3mF+D+Jh5LkZvyg3PF3iyrbtMDP6WYgjYr2C6ro63FW
	xwkZLpp1yRxcnLYo0hGEtZ+cWxUqFQCdrTNAqopLF+zojqc5XxN3/rPVCKQJh2/q1jvHrnIEPem
	bl5sYrUV5PVFuucpcSgsY6jU2uLnnbvFJN5FKouD/p8mkWdVAnilkALCWf1ozTlIwOXkH45ZZcw
	ggV8XvQRy3f8U=
X-Received: by 2002:a17:90b:5745:b0:3bc:2539:514f with SMTP id 98e67ed59e1d1-3bc253957afmr7226430a91.49.1798390910845;
        Sun, 27 Dec 2026 09:01:50 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:49 -0800 (PST)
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
Subject: [PATCH 06/14] rcutorture: Keep rerun boot arguments on the kernel side of --
Date: Mon, 28 Dec 2026 01:00:59 +0800
Message-ID: <c8995687870bc477021f9a3f4f5d8ea7f50b2e92.1798390398.git.kunwu.chan@gmail.com>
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

I ran hazptrtorture with four readers and put these arguments after
the reader count to check what init would get:

    -- initprobe hazptrtorture.shutdown_secs=91

On the rerun I passed nreaders=2 followed by nreaders=0.  Both went
to init.  The old setting was gone, so the guest defaulted to one
reader per online CPU and reported SUCCESS with four readers.

Split the saved QEMU command into words, then parse -append.  A
standalone "--" ends the kernel arguments, but the -- in key="a -- b"
is part of the value.  Insert overrides in order before the separator
and leave init's arguments alone.  Account for quotes around the
whole assignment when looking up or replacing a timeout.

Let --duration replace a saved timeout even if it was -1 or given in
hex.  An explicit --bootargs setting still wins.  Use the same parser
for the RCU, lock and SCF rates.  With 900 events in 15 seconds and
a 90-second timeout passed to init, the old code printed 10/s.
If the timeout is disabled, still report Reader Batch close
calls without computing a rate.

Fixes: 50527f7cd051 ("rcutorture: Add --bootargs parameter to kvm-again.sh")
Fixes: 018629e909ff ("torture: Make kvm-transform.sh update jitter commands")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-lock.sh        |   2 +-
 .../rcutorture/bin/kvm-recheck-rcu.sh         |   9 +-
 .../rcutorture/bin/kvm-recheck-scf.sh         |   2 +-
 .../selftests/rcutorture/bin/kvm-transform.sh | 234 +++++++++++-------
 4 files changed, 159 insertions(+), 88 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-lock.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-lock.sh
index db2c0e2c8e1d..af51b7460acf 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-lock.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-lock.sh
@@ -25,7 +25,7 @@ then
 	echo "$configfile -------"
 else
 	title="$configfile ------- $ncs acquisitions/releases"
-	dur=`grep -v '^#' $i/qemu-cmd | sed -e 's/^.* locktorture.shutdown_secs=//' -e 's/ .*$//' 2> /dev/null`
+	dur=$("$(dirname "$0")/kvm-transform.sh" --shutdown-secs locktorture < "$i/qemu-cmd")
 	if test -z "$dur"
 	then
 		:
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcu.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcu.sh
index 43e1387234d1..252cf8f0a9ef 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcu.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcu.sh
@@ -31,7 +31,7 @@ then
 	echo "$configfile ------- " $stopstate
 else
 	title="$configfile ------- $ngps GPs"
-	dur=`grep -v '^#' $i/qemu-cmd | sed -e 's/^.* rcutorture.shutdown_secs=//' -e 's/ .*$//'`
+	dur=$("$(dirname "$0")/kvm-transform.sh" --shutdown-secs rcutorture < "$i/qemu-cmd")
 	if test -z "$dur"
 	then
 		:
@@ -64,6 +64,13 @@ else
 	then
 		exit 0
 	fi
+	# Report close calls even when there is no duration for a rate.
+	if test -z "$dur"
+	then
+		print_warning "Summary: $nclosecalls Reader Batch close calls: $i"
+		echo "$nclosecalls Reader Batch close calls: $i" > "$i/console.log.rcu.diags"
+		exit 0
+	fi
 	# Compute number of close calls per tenth of an hour
 	nclosecalls10=`awk -v nclosecalls=$nclosecalls -v dur=$dur 'BEGIN { print int(nclosecalls * 36000 / dur) }' < /dev/null`
 	if test $nclosecalls10 -gt 5 -a $nclosecalls -gt 1
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-scf.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-scf.sh
index 3afa5c6eda4f..faa43a807749 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-scf.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-scf.sh
@@ -25,7 +25,7 @@ if test -z "$nscfs"
 then
 	echo "$configfile ------- "
 else
-	dur="`grep -v '^#' $i/qemu-cmd | sed -e 's/^.* scftorture.shutdown_secs=//' -e 's/ .*$//' 2> /dev/null`"
+	dur=$("$(dirname "$0")/kvm-transform.sh" --shutdown-secs scftorture < "$i/qemu-cmd")
 	if test -z "$dur"
 	then
 		rate=""
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-transform.sh b/tools/testing/selftests/rcutorture/bin/kvm-transform.sh
index 75a2610a27f3..0d98a423f6b7 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-transform.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-transform.sh
@@ -4,13 +4,15 @@
 # Transform a qemu-cmd file to allow reuse.
 #
 # Usage: kvm-transform.sh bzImage console.log jitter_dir seconds [ bootargs ] < qemu-cmd-in > qemu-cmd-out
+#        kvm-transform.sh --shutdown-secs module < qemu-cmd
 #
 #	bzImage: Kernel and initrd from the same prior kvm.sh run.
 #	console.log: File into which to place console output.
 #	jitter_dir: Jitter directory for TORTURE_JITTER_START and
 #		TORTURE_JITTER_STOP environment variables.
-#	seconds: Run duaration for *.shutdown_secs module parameter.
-#	bootargs: New kernel boot parameters.  Beware of Robert Tables.
+#	seconds: Run duration for *.shutdown_secs module parameter.
+#	bootargs: New kernel boot parameters.  These override seconds.
+#	--shutdown-secs: Print the effective positive timeout for recheck.
 #
 # The original qemu-cmd file is provided on standard input.
 # The transformed qemu-cmd file is on standard output.
@@ -21,42 +23,73 @@
 #
 # Authors: Paul E. McKenney <paulmck@kernel.org>
 
-T=`mktemp -d /tmp/kvm-transform.sh.XXXXXXXXXX`
-trap 'rm -rf $T' 0 2
+# Read qemu-cmd as data, including when rechecking an old run.
+parse_qemu_cmd ()
+{
+	awk "$@" '
+# A whole kernel argument can be quoted, including the name and "=".
+# Plain quotes are removed by Bash and escaped quotes by next_arg().
+function unquote(arg)
+{
+	if (arg ~ /^".*"$/)
+		return substr(arg, 2, length(arg) - 2);
+	if (arg ~ /^\\".*\\"$/)
+		return substr(arg, 3, length(arg) - 4);
+	return arg;
+}
 
-image="$1"
-if test -z "$image"
-then
-	echo Need kernel image file.
-	exit 1
-fi
-consolelog="$2"
-if test -z "$consolelog"
-then
-	echo "Need console log file name."
-	exit 1
-fi
-jitter_dir="$3"
-if test -z "$jitter_dir" || ! test -d "$jitter_dir"
-then
-	echo "Need valid jitter directory: '$jitter_dir'"
-	exit 1
-fi
-seconds="$4"
-if test -n "$seconds" && echo $seconds | grep -q '[^0-9]'
-then
-	echo "Invalid duration, should be numeric in seconds: '$seconds'"
-	exit 1
-fi
-bootargs="$5"
+# The kernel treats dashes and underscores alike in parameter names.
+function param(arg)
+{
+	sub(/=.*/, "", arg);
+	gsub(/-/, "_", arg);
+	return arg;
+}
 
-# Build awk program.
-echo "BEGIN {" > $T/bootarg.awk
-echo $bootargs | tr -s ' ' '\012' |
-	awk -v dq='"' '/./ { print "\tbootarg[" NR "] = " dq $1 dq ";" }' >> $T/bootarg.awk
-echo $bootargs | tr -s ' ' '\012' | sed -e 's/=.*$//' |
-	awk -v dq='"' '/./ { print "\tbootpar[" NR "] = " dq $1 dq ";" }' >> $T/bootarg.awk
-cat >> $T/bootarg.awk << '___EOF___'
+# Split the QEMU command at shell word boundaries.  Within -append,
+# \" quotes a kernel parameter value, possibly containing spaces or --.
+function words(s, a, shell,    i, start, n, quoted, c)
+{
+	for (i = 1; i <= length(s); i++) {
+		c = substr(s, i, 1);
+		if (!quoted && c ~ /[[:space:]]/) {
+			if (start)
+				a[++n] = substr(s, start, i - start);
+			start = 0;
+			continue;
+		}
+		if (!start)
+			start = i;
+		if (shell && c == "\\")
+			i++;
+		else if (c == "\"")
+			quoted = !quoted;
+	}
+	if (quoted) {
+		print "kvm-transform.sh: Unmatched double quote" > "/dev/stderr";
+		exit 1;
+	}
+	if (start)
+		a[++n] = substr(s, start);
+	return n;
+}
+
+BEGIN {
+	nboot = words(ENVIRON["KVM_BOOTARGS"], bootarg, 0);
+	# Keep multiword values inside the quoted -append argument.
+	for (j = 1; j <= nboot; j++)
+		if (bootarg[j] ~ /[[:space:]]/ && bootarg[j] !~ /\\"/)
+			gsub(/"/, "\\\"", bootarg[j]);
+	for (j = 1; j <= nboot && unquote(bootarg[j]) != "--"; j++) {
+		replace[param(unquote(bootarg[j]))] = 1;
+		extra = extra " " bootarg[j];
+	}
+	for (j = j + 1; j <= nboot; j++)
+		extra_init = extra_init " " bootarg[j];
+}
+
+query != "" && /^[[:space:]]*(#|$)/ {
+	next;
 }
 
 /^# seconds=/ {
@@ -68,7 +101,10 @@ cat >> $T/bootarg.awk << '___EOF___'
 }
 
 /^# TORTURE_JITTER_START=/ {
-	print "# TORTURE_JITTER_START=\". jitterstart.sh " $4 " " jitter_dir " " $6 " " $7;
+	$5 = jitter_dir;
+	if (seconds != "")
+		$6 = seconds;
+	print;
 	next;
 }
 
@@ -83,57 +119,85 @@ cat >> $T/bootarg.awk << '___EOF___'
 }
 
 {
-	line = "";
-	for (i = 1; i <= NF; i++) {
-		if (line == "") {
-			line = $i;
-		} else {
-			line = line " " $i;
-		}
-		if ($i == "-serial") {
-			i++;
-			line = line " file:" consolelog;
-		} else if ($i == "-kernel") {
-			i++;
-			line = line " " image;
-		} else if ($i == "-append") {
-			for (i++; i <= NF; i++) {
-				arg = $i;
-				lq = "";
-				rq = "";
-				if ("" seconds != "" && $i ~ /\.shutdown_secs=[0-9]*$/)
-					sub(/[0-9]*$/, seconds, arg);
-				if (arg ~ /^"/) {
-					lq = substr(arg, 1, 1);
-					arg  = substr(arg, 2);
-				}
-				if (arg ~ /"$/) {
-					rq = substr(arg, length($i), 1);
-					arg = substr(arg, 1, length($i) - 1);
+	n = words($0, cmd, 1);
+	for (i = 1; i <= n; i++) {
+		if (cmd[i] == "-serial") {
+			cmd[++i] = "file:" consolelog;
+		} else if (cmd[i] == "-kernel") {
+			cmd[++i] = image;
+		} else if (cmd[i] == "-append") {
+			args = initargs = "";
+			s = cmd[++i];
+			sub(/^"/, "", s);
+			sub(/"$/, "", s);
+			argc = words(s, argv, 0);
+			for (j = 1; j <= argc; j++) {
+				arg = argv[j];
+				word = unquote(arg);
+				if (word == "--" || initargs != "") {
+					initargs = initargs " " arg;
+					continue;
 				}
-				par = arg;
-				gsub(/=.*$/, "", par);
-				j = 1;
-				while (bootpar[j] != "") {
-					if (bootpar[j] == par) {
-						arg = "";
-						break;
-					}
-					j++;
-				}
-				if (line == "")
-					line = lq arg;
-				else
-					line = line " " lq arg;
+				par = param(word);
+				if (query != "" && par == query)
+					dur = word;
+				if (seconds != "" && par ~ /\.shutdown_secs$/ &&
+				    sub(/=.*/, "=" seconds, word))
+					arg = word;
+				if (!(par in replace))
+					args = args " " arg;
 			}
-			for (j in bootarg)
-				line = line " " bootarg[j];
-			line = line rq;
+			if (initargs == "" && extra_init != "")
+				initargs = " --";
+			cmd[i] = "\"" substr(args extra initargs extra_init, 2) "\"";
 		}
 	}
-	print line;
+	if (query != "") {
+		sub(/^[^=]*=/, "", dur);
+		gsub(/\\?"/, "", dur);
+		print dur;
+		exit;
+	}
+	for (i = 1; i <= n; i++)
+		printf "%s%s", cmd[i], i == n ? "\n" : " ";
+}'
 }
-___EOF___
 
-awk -v image="$image" -v consolelog="$consolelog" -v jitter_dir="$jitter_dir" \
-    -v seconds="$seconds" -f $T/bootarg.awk
+if test "$1" = --shutdown-secs
+then
+	dur=$(KVM_BOOTARGS= parse_qemu_cmd -v query="$2.shutdown_secs") || exit 1
+	# Integer module parameters also accept octal and hexadecimal.
+	if [[ $dur =~ ^[+]?(0[xX][[:xdigit:]]+|0[0-7]*|[1-9][0-9]*)$ ]] &&
+	   printf -v dur '%d' "$dur" && test "$dur" -gt 0
+	then
+		echo "$dur"
+	fi
+	exit 0
+fi
+
+image="$1"
+if test -z "$image"
+then
+	echo Need kernel image file.
+	exit 1
+fi
+consolelog="$2"
+if test -z "$consolelog"
+then
+	echo "Need console log file name."
+	exit 1
+fi
+jitter_dir="$3"
+if test -z "$jitter_dir" || ! test -d "$jitter_dir"
+then
+	echo "Need valid jitter directory: '$jitter_dir'"
+	exit 1
+fi
+seconds="$4"
+if test -n "$seconds" && echo $seconds | grep -q '[^0-9]'
+then
+	echo "Invalid duration, should be numeric in seconds: '$seconds'"
+	exit 1
+fi
+KVM_BOOTARGS="$5" parse_qemu_cmd -v image="$image" -v consolelog="$consolelog" \
+	-v jitter_dir="$jitter_dir" -v seconds="$seconds"
-- 
2.43.0

