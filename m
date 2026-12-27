Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391736;
	b=YBHL+MVLRBUg9SdlZzg0Xcpp+rpjLDfBY3t44BobjJCn3ScVb+uyDcVeTfPeMQftBmJ6
	 KqNPfw9SXA9mckwwscBpHQe8s1YgMT2vuy6S+26dmsdEDdSGf99F3DKWcGq1+5zLnxKKc
	 RI404/HE0m8niypqSjG/sfDu9YqxZ/voCNwNIcqG4Axtbvh/Xf6MVb8zgzVPEj8DYk0sS
	 eEDEXUD5HU+lIO95OK5aRXeG8W/aW8nqJAkEmlnGus1YJm6cGLCiLRhntgzGvy0h93cLc
	 nEFcwaEzwcDm9xuyUPoeLoMMsIFSDOF2AL3jqIL247VCDK8au+mGG/75u6p+c/jGlQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=osPUWj1+owthDmLWcJ7oFzqE00KwYIEomLn1xln7fNk=;
	b=KXvSYTe5fnhRQINVuKHHAR/LIdEXMjiwf3uCQYQRdF5bKQoDS1YYf81qeJrNlKFqa0Cp
	 NB5aOJwrulfmCZik9XfRMtnAZhrE0G43VUAetRTnmC/aWguDvHJymldP4sRMhQkmU7vWr
	 nW1F8nG2FI+PvCJH4ax3kJLB/WbU22nc8YkI4vxNcvN7DIBCIDJbg1povGN7Nzrj/H7zE
	 Fv7DyxljCQ1ePmbCOjG2jem2THFcId7MOhBu6wwDxMw0a/4M5LHr1N1MhqkymsGYsvKp4
	 FrWhy/MGAb3RoSD8qovlUpSxeqQEqp8maH3Ql9ZKMJynOdxvRB0MqpEHOCVD/WwzkoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0e073CC;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D519A606A320
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D519A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0e073CC
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so6172756eec.1
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391735; x=1798996535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=osPUWj1+owthDmLWcJ7oFzqE00KwYIEomLn1xln7fNk=;
        b=f0e073CC7MlthvfjCHho1CExDF9yLBXmKnFOQOs2kIa1PgUCoo1keiKBUotnEeaPKu
         CmKlEFt6b2ISAGJ3A7cKuRweCpHjleLqft+/86RZxvpX92Eyn7mKz6BEYdKck/b58Cxt
         CqGLMYVSXfqpRXwgrHRuka79MS1kbHuNtNKYPTNjneRgG5OBHBNqPE8ZTO/d2eTexkDf
         6JFAvqrnXwnMrJ2/0iN1x9QNrf4hlzGyWyuSoQjVCmJ+QcjyhXTeimnTeubJHzwF0AwN
         8Eg/xUqaltuLLYPP0jL1jXGubmG+tNJ9jHIUPPr9cUkHBetpWAF1k32hXfWXaCbvgPSS
         SQ6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391735; x=1798996535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=osPUWj1+owthDmLWcJ7oFzqE00KwYIEomLn1xln7fNk=;
        b=bSkM+h4aUCxiSt4+qbhdV0fhXoNG91Id3gmpn4zmFV4bc/8g+FaOG4q+HxYslwdAwo
         Njf3LRSFg1KztB1bpulGpqE//2NK3nN1mM3A+1wl+OhiT5Xn8nkXhrcP8AVIm68Bb9KL
         7/tgL3x0XLkC27eF5B8lAIRnhWUelig2gXltAXAqZxBKze7gn0Y6xX/sWm1my+TpcX04
         ogdrUS8aWi2ocYSK+FTpxg7p0MoDyV+XRFVTDUgNtSwyf9P4QKDRwn1vRsmRehMyWXAJ
         jfFnXRCRfPIyngHCh8YoJYUtJhpsh+yo53Pf3MMhZeL9O/eNqLCvJayn4/msuUmFIPd8
         9slQ==
X-Forwarded-Encrypted: i=1; AL+hErFGkvFwtKTKn/72zlZDzmY5ETKpXoGTirK9ZTfN7mRtCxVcyco9/POzIqvLjQJIyy6GsII=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUqyHiJztX2nk8zfoc8q7lBlcSKitNp7lmoqg/PRsqkVliewi2
	2NehtVdXecnYQELytJ66ivU2wkCxNR//cyk8hEVJi2/xo8ij9Eui7nXq
X-Gm-Gg: AZFdTZdeKoxsIqucdrLsjLaobMU9lFGU+AzqYJ7v8jDxKRHaWBUnLoTXZAINUnmJTXv
	Ds4R6TRTqx8MlzA6OP6FcuDU9tED4b36x3ZeYjg4FvCrKVglb+nwcEPTLFBZ7skN6/+A/6UBxb4
	UOsdVYdZekz7hHBdpF/m8ZbDPsIff40MtydFuTNVD6TDsPtl7JckL/YKRFmyQufXRZyflbhISo6
	mSkiq2s0IvnU7DRssVw4Ytq+EDLrTosj00lRO8EztcJurgTm9MZsupghcM2hcfg5DO5yomgN4EJ
	hUksoCwYpja0hOmIq2kqHfh2MXDg9aAcvL7dwb5qHgAO6SgqWoPxpSNw/zP22OeHGj92k8NPJ7W
	gbvn98OOZqAd9t4W2gxljbWXoDEsQ8kfB7JIbDXNFZCtt04Jif3gStJRdJVFLhYKBMMb5RNgGJo
	8R4kIv2SSVQFrNWFgN1lXcFth+hlmh49pWNgCfLnBENhJRPmBU1t2SeEzzs7ihSwlLSxvz+h+ae
	0lVeF9GAX8T5jYSoIOKYu7YbeFxqY3o+oiNNdcWTmdV5W6ovxtiAuNVIOhpr3y/sOF7l8lne9Zf
	KsT4bWBWAQkM4iwlVUS5ZsID6NceEx7ANBKFSGJvPQEb5nRsXDxZFPeA251RfoUBlvBw8NpXye+
	dsEFpKlA2UM0rq/cChI10HRSp5pyJkNetSCSNzGi1lIeEOW5gjtCBGuBIuGHHoikQwQ==
X-Received: by 2002:a05:7300:80d6:b0:389:d38e:935 with SMTP id 5a478bee46e88-38b24320f86mr23128835eec.29.1798391734674;
        Sun, 27 Dec 2026 09:15:34 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm16920703eec.19.2026.12.27.09.15.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:34 -0800 (PST)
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
Subject: [PATCH 11/14] rcutorture: Reject incomplete hazptr and rcuscale guest runs
Date: Mon, 28 Dec 2026 01:15:13 +0800
Message-ID: <8f32966eed6f6786db0c6ebe1ac25ecde79c4594.1798390398.git.kunwu.chan@gmail.com>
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

I removed the second of two PREEMPT directories during a simulated
build.  Both kvm.sh and a later kvm-recheck.sh returned 0.  Save the
plan before the first recheck and check it against the results.
Both commands now return 3.  Refuse to reuse a results directory
so an old scenario cannot contribute samples to a new run.

A copy can fail after copying a previous guest's samples.  With an
unreadable System.map, recheck printed the old 7 us 99th percentile
even though the new guest never started.

Mark a rerun pending before copying any files or reading an in-place
plan.  Ignore pending results even when checking a single scenario.
Clear old PIDs and exit statuses before each batch.  Stop if the plan
or suite cannot be read.

For hazptr and rcuscale, require a zero QEMU exit status and console
output beyond the launcher's initial note.  Allow build-only runs
and imported consoles.  Keep reporting samples from other guests
that finished successfully.

The percentile calculations need gawk.  Strip printk timestamps
and caller IDs before picking out the fields.  Fall back to printk
only when ftrace has no usable samples.  Report an analysis failure
if neither source has writer durations, except for a completed
kfree test or a run with no writers.

Fixes: 7dedfd4335f7 ("torture: Capture qemu output")
Fixes: f121fbbdafeb ("rcutorture: Permit kvm-again.sh to re-use the build directory")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
In patch 11/28 of my November series [1], hazptr.sh checked for
missing console logs.  This patch extends that check to rcuscale
and checks the QEMU exit status for both suites in kvm-recheck.sh.

[1] https://lore.kernel.org/r/20261104165504.2430480-12-kunwu.chan@gmail.com

 .../selftests/rcutorture/bin/functions.sh     |  26 ++++
 .../selftests/rcutorture/bin/kvm-again.sh     |  25 +++-
 .../bin/kvm-recheck-rcuscale-ftrace.sh        |  18 +--
 .../rcutorture/bin/kvm-recheck-rcuscale.sh    |  30 ++--
 .../selftests/rcutorture/bin/kvm-recheck.sh   | 134 +++++++++++++++++-
 .../rcutorture/bin/kvm-test-1-run-batch.sh    |   5 +-
 tools/testing/selftests/rcutorture/bin/kvm.sh |  15 +-
 7 files changed, 212 insertions(+), 41 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/functions.sh b/tools/testing/selftests/rcutorture/bin/functions.sh
index ad6d10428a0f..276226692877 100755
--- a/tools/testing/selftests/rcutorture/bin/functions.sh
+++ b/tools/testing/selftests/rcutorture/bin/functions.sh
@@ -399,3 +399,29 @@ kvm_result_dirs ()
 		-o -path '*/allmodconfig/Make.exitcode' \
 		-o -name kvm-test-1-run-qemu.sh.out \) -printf '%h\n'
 }
+
+# Should this scenario have a QEMU exit status?
+qemu_result_expected ()
+{
+	# Startup records take precedence over an inherited build-only marker.
+	if test -f "$1/qemu-pid" || test -f "$1/qemu-retval" ||
+	   test -f "$1/kvm-test-1-run-qemu.sh.out"
+	then
+		return 0
+	fi
+	# The initial build runner also leaves build.run on build failure.
+	if test -f "$1/build.run" &&
+	   { test -f "$1/builtkernel" || test -f "$1/qemu-cmd"; }
+	then
+		return 0
+	fi
+	# A build-only run also creates qemu-cmd; a replay can keep buildonly.
+	if test -f "$1/buildonly" && ! test -f "$1/../re-run"
+	then
+		return 1
+	fi
+	# Bare-metal imports can supply only a console. A built kernel with
+	# no console can be a run interrupted before writing qemu-cmd.
+	test -f "$1/qemu-cmd" ||
+		{ test -f "$1/builtkernel" && ! test -f "$1/console.log"; }
+}
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-again.sh b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
index 1dc5685c1ef4..4d704dfe6656 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-again.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
@@ -203,6 +203,11 @@ then
 			usage
 		fi
 	fi
+	# Even a missing plan must invalidate the previous result.
+	if test -z "$dryrun"
+	then
+		touch "$rundir/kvm-again.run" || exit 1
+	fi
 fi
 
 if ! test -f "$oldrun/scenarios"
@@ -284,7 +289,9 @@ then
 		;;
 	esac
 	kvm_create_run_dir "$rundir" || exit 1
-	if ! $arg_link "$oldrun/." "$rundir"
+	# Even an interrupted copy can contain a complete set of old results.
+	touch "$rundir/kvm-again.run" || exit 1
+	if ! $arg_link -n "$oldrun/." "$rundir"
 	then
 		echo "Cannot copy from $oldrun to $rundir."
 		usage
@@ -294,7 +301,7 @@ then
 	rm -f "$rundir"/*/{console.log,console.log.diags,console.log.ftrace,Warnings} \
 		"$rundir"/*/{qemu_pid,qemu-pid,qemu-retval,qemu-affinity,Make.out.diags} \
 		"$rundir"/*/{kvm-test-1-run.sh.out,kvm-test-1-run-qemu.sh.out} \
-		"$rundir"/{log,remote-log,kcsan.sum,STOP.1} || exit 1
+		"$rundir"/*/build.run "$rundir"/{log,remote-log,kcsan.sum,STOP.1} || exit 1
 	touch "$rundir/log"
 	echo $scriptname $args | tee -a "$rundir/log"
 	printf '%s\n' "$oldrun" > "$rundir/re-run" || exit 1
@@ -351,12 +358,20 @@ awk '
 	print "kvm-test-1-run-batch.sh" curbatch;
 }' "$T/scenarios" > "$T/runbatches.sh" || exit $?
 
-if test -n "$dryrun"
+if test -z "$dryrun"
 then
-	echo ---- Dryrun complete, directory: $rundir | tee -a "$rundir/log"
-else
 	# Preserve a failed batch's status across later batches and tee.
 	set -o pipefail
 	( cd "$rundir" && sh -e "$T/runbatches.sh" ) | tee -a "$rundir/log" || exit $?
+fi
+# An in-place preview must keep any existing pending marker.
+if test -z "$inplace" || test -z "$dryrun"
+then
+	rm -f "$rundir/kvm-again.run" || exit 1
+fi
+if test -n "$dryrun"
+then
+	echo ---- Dryrun complete, directory: $rundir | tee -a "$rundir/log"
+else
 	kvm-end-run-stats.sh "$rundir" "$starttime"
 fi
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcuscale-ftrace.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcuscale-ftrace.sh
index d4bec538086d..23d2518d3f9d 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcuscale-ftrace.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcuscale-ftrace.sh
@@ -15,16 +15,19 @@
 i="$1"
 . functions.sh
 
-if test "`grep -c 'rcu_exp_grace_period.*start' < $i/console.log`" -lt 100
+starts=$(grep -c 'rcu_exp_grace_period.*start' "$i/console.log") || test $? = 1 || exit 1
+if test "$starts" -lt 100
 then
 	exit 10
 fi
 
-sed -e 's/^\[[^]]*]//' < $i/console.log |
-grep 'us : rcu_exp_grace_period' |
-sed -e 's/us : / : /' |
-tr -d '\015' |
-awk '
+gawk '
+!/us : rcu_exp_grace_period/ { next }
+{
+	sub(/^(<[0-9]+>)?(\[[^]]*][[:space:]]*)*/, "");
+	sub(/us : /, " : ");
+	gsub(/\r/, "");
+}
 $8 == "start" {
 	if (startseq != "")
 		nlost++;
@@ -105,5 +108,4 @@ END {
 	print "Maximum grace-period duration: " gptimes[newNR];
 	print "Grace periods: " ngps + 0 " Batches: " nbatches + 0 " Ratio: " ngps / nbatches " Lost: " nlost + 0;
 	print "Computed from ftrace data.";
-}'
-exit 0
+}' "$i/console.log"
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcuscale.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcuscale.sh
index ce741310595a..4cbba2d861a8 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcuscale.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-rcuscale.sh
@@ -20,16 +20,21 @@ fi
 PATH=`pwd`/tools/testing/selftests/rcutorture/bin:$PATH; export PATH
 . functions.sh
 
-if kvm-recheck-rcuscale-ftrace.sh $i
-then
-	# ftrace data was successfully analyzed, call it good!
-	exit 0
-fi
+kvm-recheck-rcuscale-ftrace.sh "$i"
+status=$?
+# Only a lack of usable ftrace records calls for a printk fallback.
+test "$status" -eq 10 || exit "$status"
 
-configfile=`echo $i | sed -e 's/^.*\///'`
+gawk '
+{ sub(/^(<[0-9]+>)?(\[[^]]*][[:space:]]*)*/, "") }
+/-scale:--- Start of test:/ && / nwriters=0([[:space:]]|$)/ {
+	readers_only = 1;
+}
+
+/Total time taken by all kfree\047ers: [0-9]+ ns/ {
+	kfree_done = 1;
+}
 
-sed -e 's/^\[[^]]*]//' < $i/console.log |
-awk '
 /-scale: .* gps: .* batches:/ {
 	ngps = $9;
 	nbatches = $11;
@@ -47,8 +52,11 @@ awk '
 END {
 	newNR = asort(gptimes);
 	if (newNR <= 0) {
-		print "No rcuscale records found???"
-		exit;
+		# Neither test reports per-writer durations.
+		if (kfree_done || (readers_only && ngps != "" && ngps == 0))
+			exit 0;
+		print "No rcuscale writer durations";
+		exit 1;
 	}
 	pct50 = int(newNR * 50 / 100);
 	if (pct50 < 1)
@@ -88,4 +96,4 @@ END {
 		nbatches = 1;
 	print "Grace periods: " ngps + 0 " Batches: " nbatches + 0 " Ratio: " ngps / nbatches cpustr;
 	print "Computed from rcuscale printk output.";
-}'
+}' "$i/console.log"
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
index 1de1658dc855..10456ef54d7b 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
@@ -30,13 +30,22 @@ PATH=`pwd`/tools/testing/selftests/rcutorture/bin:$PATH; export PATH
 
 read_suite ()
 {
+	local suite
+
 	if test -f "$1/torture_suite"
 	then
-		cat "$1/torture_suite"
+		suite=$(cat "$1/torture_suite") || return 1
 	elif test -f "$1/TORTURE_SUITE"
 	then
-		cat "$1/TORTURE_SUITE"
+		suite=$(cat "$1/TORTURE_SUITE") || return 1
+	else
+		return 0
 	fi
+	# The suite file, when present, must name one test suite.
+	case "$suite" in
+	""|*[[:space:]]*) return 1 ;;
+	esac
+	echo "$suite"
 }
 
 for rd in "$@"
@@ -46,6 +55,8 @@ do
 	ret=0
 	configerrors=0
 	buildfailed=
+	parseerrors=0
+	qemuerrors=0
 	if ! test -d "$rd"
 	then
 		echo "$0: No results directory: $rd" >&2
@@ -55,16 +66,68 @@ do
 	# Find the parent run even when given a symlink or scenario/.
 	arg=$rd
 	rd=$(CDPATH= cd -P -- "$arg" && pwd -P) || { ret=1; continue; }
+	# A pending rerun can outlive all its scenario records.
+	declare -A planned=() pending=()
+	find -H "$rd" \( -name kvm-again.run -o -name scenarios \) -printf '%h\0' |
+		sort -zu > "$T" || { ret=1; continue; }
+	while IFS= read -r -d '' rundir
+	do
+		# A partial copy may not even have its suite file yet.
+		if test -f "$rundir/kvm-again.run"
+		then
+			pending[$rundir]=1
+			continue
+		fi
+		suite=$(read_suite "$rundir") || { ret=1; continue 2; }
+		case "$suite" in
+		hazptr|rcuscale) ;;
+		*) continue ;;
+		esac
+		if test -f "$rundir/scenarios"
+		then
+			# Check that every scheduled scenario has a result record.
+			scenarios=$(awk '!/^[[:space:]]*#/ {
+				for (i = 2; i <= NF && $i !~ /^#/; i++) print $i
+			}' "$rundir/scenarios") || { ret=1; continue 2; }
+			while read -r scenario
+			do
+				test -z "$scenario" || planned["$rundir/$scenario"]=1
+			done <<< "$scenarios"
+		fi
+	done < "$T"
+	# An interrupted copy can lack Make.defconfig.out but still have
+	# a guest exit code or a console that must be checked.
 	dirs=$(kvm_result_dirs "$rd" | sort -u) || { ret=1; continue; }
 	for i in $dirs
 	do
 		resdir=${i%/*}
+		# A scenario passed directly can have a pending parent run.
+		if test -f "$resdir/kvm-again.run"
+		then
+			pending[$resdir]=1
+			continue
+		fi
 		TORTURE_SUITE=$(read_suite "$resdir") || { ret=1; continue; }
 		export TORTURE_SUITE
-		if ! test -f "$i/Make.defconfig.out" && ! test -f "$i/kvm-test-1-run.sh.out"
+		case "$TORTURE_SUITE" in
+		hazptr|rcuscale) check_qemu=1 ;;
+		"")
+			# Never discard a recorded guest failure with a lost suite file.
+			check_qemu=
+			if test -f "$i/qemu-retval" && test "$(cat "$i/qemu-retval")" != 0
+			then
+				print_bug "Summary: $i has a failed guest and no suite"
+				qemuerrors=$((qemuerrors + 1))
+			fi
+			;;
+		*) check_qemu= ;;
+		esac
+		if test -z "$check_qemu" && ! test -f "$i/Make.defconfig.out" &&
+		   ! test -f "$i/kvm-test-1-run.sh.out"
 		then
 			# A failed build can leave only a log or its make status.
-			if test -f "$i/Make.out" || test -f "$i/Make.exitcode"
+			if test -f "$i/Make.out" || test -f "$i/Make.exitcode" ||
+			   test -f "$i/builtkernel"
 			then
 				runs[$resdir]=1
 			fi
@@ -75,15 +138,51 @@ do
 			runs[$resdir]=1
 			head -1 "$resdir/log"
 		fi
+		unset 'planned[$i]'
 		configfile=`echo $i | sed -e 's,^.*/,,'`
 		rm -f $i/console.log.*.diags $i/ConfigFragment.diags
+		qemu_guest=
+		qemu_incomplete=
+		if test -n "$check_qemu" && qemu_result_expected "$i"
+		then
+			qemu_guest=1
+			qemu_status=
+			if test -f "$i/build.run"
+			then
+				qemu_status=pending
+			elif test -f "$i/qemu-retval" && test -r "$i/qemu-retval"
+			then
+				# A FIFO in a results directory would block this read.
+				qemu_status="$(cat "$i/qemu-retval")"
+			fi
+			# The launcher writes this note before QEMU opens the log.
+			note='^NOTE: .* either did not run or was interactive[[:space:]]*$'
+			if test "$qemu_status" != 0 ||
+			   ! test -f "$i/console.log" || ! test -r "$i/console.log" ||
+			   ! grep -aqv -e "$note" -e '^[[:space:]]*$' "$i/console.log"
+			then
+				qemu_incomplete=1
+				print_bug "$configfile incomplete QEMU result" \
+					"(status ${qemu_status:-unrecorded})"
+				qemuerrors=$((qemuerrors + 1))
+			fi
+		fi
 		case "${TORTURE_SUITE}" in
+		rcuscale)
+			# Keep checking diagnostics, but do not report stale samples.
+			if test -z "$qemu_incomplete" && test -f "$i/console.log" &&
+			   ! kvm-recheck-rcuscale.sh "$i"
+			then
+				print_bug "Summary: $configfile failed to analyze rcuscale"
+				parseerrors=$((parseerrors + 1))
+			fi
+			;;
 		X*)
 			;;
 		*)
 			if test -f tools/testing/selftests/rcutorture/bin/kvm-recheck-${TORTURE_SUITE}.sh
 			then
-				kvm-recheck-${TORTURE_SUITE}.sh $i
+				kvm-recheck-${TORTURE_SUITE}.sh "$i"
 			else
 				echo No kvm-recheck-${TORTURE_SUITE}.sh, so no ${TORTURE_SUITE}-specific analysis.
 			fi
@@ -135,7 +234,7 @@ do
 		else
 			if test -f "$i/buildonly"
 			then
-				echo Build-only run, no boot/test
+				test -n "$qemu_guest" || echo Build-only run, no boot/test
 				configcheck.sh $i/.config $i/ConfigFragment > $i/ConfigFragment.diags 2>&1
 				if test -s $i/ConfigFragment.diags
 				then
@@ -155,7 +254,19 @@ do
 			fi
 		fi
 	done
-	if test "${#runs[@]}" -eq 0
+	for rundir in "${!pending[@]}"
+	do
+		print_bug "$rundir incomplete QEMU result (pending rerun)"
+		echo "If interrupted, wait for all guests to exit, then rerun all scenarios."
+		echo "Use --link inplace-force only if you want to overwrite existing results."
+		qemuerrors=$((qemuerrors + 1))
+	done
+	for missing in "${!planned[@]}"
+	do
+		print_bug "$missing missing scenario records"
+		qemuerrors=$((qemuerrors + 1))
+	done
+	if test "${#runs[@]}" -eq 0 && test "$qemuerrors" -eq 0
 	then
 		echo "$0: No results found in $arg" >&2
 		ret=1
@@ -206,9 +317,18 @@ then
 	ret=2
 fi
 runerrors="`tr ' ' '\012' < $T | grep -c '/console.log.diags'`"
+if test "$parseerrors" -gt 0
+then
+	ret=3
+fi
 if test "$runerrors" -gt 0
 then
 	echo $runerrors runs with runtime errors.
 	ret=3
 fi
+if test "$qemuerrors" -gt 0
+then
+	echo "Summary: $qemuerrors incomplete QEMU results."
+	ret=3
+fi
 exit $ret
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
index 08ff25699942..5faeb757da1e 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
@@ -36,8 +36,9 @@ do
 		echo Scenario lacks a command file: \"$i/qemu-cmd\" 1>&2
 		exit 3
 	fi
-	rm -f $i/build.*
-	touch $i/build.run
+	# In-place reruns can still have the previous QEMU's PID and status.
+	rm -f "$i/qemu-pid" "$i/qemu-retval" "$i"/build.* || exit 1
+	touch "$i/build.run" || exit 1
 	runfiles="$runfiles $i/build.run"
 done
 
diff --git a/tools/testing/selftests/rcutorture/bin/kvm.sh b/tools/testing/selftests/rcutorture/bin/kvm.sh
index 7ad6aa393665..bc7c95831c71 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm.sh
@@ -664,7 +664,7 @@ BEGIN {
 
 END {
 	print ++n ". " curbatch;
-}' > $T/scenarios
+}' > $T/scenarios || exit $?
 
 if test "$dryrun" = script
 then
@@ -691,13 +691,12 @@ then
 	cat $T/scenarios
 	exit 0
 else
-	# Not a dryrun.  Record the batches and the number of CPUs, then run the script.
-	bash $T/script
-	ret=$?
-	cp $T/batches $resdir/$ds/batches
-	cp $T/scenarios $resdir/$ds/scenarios
-	echo '#' cpus=$cpus >> $resdir/$ds/batches
-	exit $ret
+	# The generated script runs the first recheck. Save its inputs first.
+	kvm_create_run_dir "$resdir/$ds" || exit 1
+	cp "$T/batches" "$T/scenarios" "$resdir/$ds/" || exit 1
+	echo '#' cpus=$cpus >> "$resdir/$ds/batches" || exit 1
+	bash "$T/script"
+	exit $?
 fi
 
 # Tracing: trace_event=rcu:rcu_grace_period,rcu:rcu_future_grace_period,rcu:rcu_grace_period_init,rcu:rcu_nocb_wake,rcu:rcu_preempt_task,rcu:rcu_unlock_preempted_task,rcu:rcu_quiescent_state_report,rcu:rcu_fqs,rcu:rcu_callback,rcu:rcu_kfree_callback,rcu:rcu_batch_start,rcu:rcu_invoke_callback,rcu:rcu_invoke_kfree_callback,rcu:rcu_batch_end,rcu:rcu_torture_read,rcu:rcu_barrier
-- 
2.43.0

