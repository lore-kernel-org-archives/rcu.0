Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391732;
	b=CvxGhXDgNbM2KALcog/ghUbUTAQcE6XJy9ICYGpyFsT29GU+kQDY5ebDw/z8ikevIy/q
	 yNMwg3s9LN/5qCF4L5chUROyZGF4+eFOLEg3dogNMKFsSbVV2Dux3NuOH1IMC7d9nx7nH
	 +k2wwXBRPUvdsGGiYTY3M5kffBL6PwsHZBuQMm2VnP3DyGPHK9THo24ej7Mv/BifPh+4P
	 YGBfyvqNR4t6UbzZwY8fcZYgnzevROrfqf9L5MGePbxxiG9PytAIqNRqEC8E/AeqA6q5h
	 w9t6QwHGw53aMz4fyb8C5IAJB4fzQeWOJYstuWJTM3PewB+U8rTETCBT8PHEv1tMg1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rhh/JoIJ7DcqYGlrcsnhudtAiiHp/wycXLXMI6jES4A=;
	b=xec6BMug8KQSc2HRX0PAT+xN6XS6hg0EX7m9G3UMohofRmKbOJqZBivaKqDeXci7+QIK
	 CYZtBSo9vTx7tGMvaZVuk0msAbkmRu1qOhAja3ZypqHJPXtfWt0jDtQDWR7z8BwFq2dQU
	 ut0cVu1JdwyImH08XlaOql0pVK6biHG/robsH6cEE3WAshZBeyr5IvOuvccIlg88JI0qF
	 g+UHrKaW805fS0x6wAF7NmJEB6OJES8BqKVdqDW6cSFwQJU+l1aQjZD7btepQC4Udl0Lf
	 LvXvlwZRD7iBuBlnZ2ANQLyKIbldywPPKbLZlAjiXYmF2bqGu1axjk5EklrKqt81SJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBcLSUAI;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE522606A31A
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:15:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE522606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qBcLSUAI
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38d387cb0a3so1180958eec.1
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391731; x=1798996531; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rhh/JoIJ7DcqYGlrcsnhudtAiiHp/wycXLXMI6jES4A=;
        b=qBcLSUAI3YpSFtyhCq8WK3ByuUdp6B3DqeOagEDRiToUZl9bw9H4T6WIlh3+pVMPls
         wJGis8n1G6uB3TohMx7WPRoEmqJifXxvhRx7emUO2a3k1GEf+oCOvPc5Od1CoXVm9+L6
         k4V7jGW8OLeXij5Hf9M7bwnQWDTsUArqeeynX7OZbE+AB2A4C5nVBtmWAlc3krbSOb+D
         cWhKeH/FRW4LXgZ9ODhzfMgHfsNbfZySZGtpBR5tdIC6zGU2/VPd0QKgo0SqIS4PAnK1
         2YkPdXwz+2ScmIHaRPNS7ptMH6Ud8wWkh64apB3NQ5Gr4ks33PzMlElPfUscyVbk0pUB
         6jGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391731; x=1798996531;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rhh/JoIJ7DcqYGlrcsnhudtAiiHp/wycXLXMI6jES4A=;
        b=08MKpYDLQkQD2X3yS1CaaL1Z3WY21rGRcgvL6rG38RCoUx7gF3CE4Wrb9ELCK3VTMK
         +ARX1/xBlW81rsnRD99P7/LZkNgqPUm5QWxtCytG4uGv38pftrR8HX5dVBfso9uSM5NF
         7ZzMv6hYXP2xzKirpPLmW8w+G8ArKNfddVfTv9evuC/EOPWxEUQhD7pSUy0Zf+a1nY0S
         Oka3zP57mOTtccIgFZosxOFEP7VSNwR9LWbXgtKWIubQ5OhydcuNLgklRcDp/AaC3lUp
         p0ag954pO5pni6QW+vbu3X7pEkSZVpU3X29uAtpy9n4GJjdKj0/PpKbP2VJARxE01FRT
         H3Jg==
X-Forwarded-Encrypted: i=1; AL+hErHa7EL/Vad/jMfvG81WwwLYBJw0DdesOVquJJaqCQdUeHfEU5waPs4uTnuVBjupb8ivlGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGa3JEZBA/zqkHiUMo40tIR1k5cv0n8kYSJDg6qFBjxt2I0lnOI
	lKwT18z1UY137B0J10EHEbfBvziVBc3jVZyYDT/HjLe5RJQ9Qp6zpros
X-Gm-Gg: AZFdTZdWb18q5Tw6SsXqTN51aLc0UmeTjjncEy3n3AEcbvsojjTNCzT2sTV29DF4JTV
	bmuAx7IQGbnMwEe9x0CATomCoIuCwx+KVv4Tf+It1mZyEGM1HxvUPDfq2g/hngFutJVMHjit/YU
	25lpFUObGSjUh5chdWJTrXI1BppyOR0vgm7lMXRNbVOzSLo0xmffDzMMQIMMJ0q7djs4cGD6c/L
	QrWGfqGbpehQVIFmi2yWsmLXk3LaBw0YO63nlCNvxvkYEYYygh6Oq8lF18z6WQwOBxol8/bJWkk
	YSQOA+XWHNABob4WVPZG0/btVS22j8S9bKR425YkVylZunr9taS3fYgtj6iGLUWrkAwogeuhHti
	3PQub0cvjmLOlLKeTjBCgjdhTD4FpnaCF/XLkqgxJdu07LTHxeWw8dlXxTcYu111qcSj3pXg1y+
	s1U7YXwaK3DHr/v3BTbDXpg8z4AhhAmb+AlmReuy4wpqjQhbU7QMsNfHoEoM2XX4ihpfflm55V0
	j4b3KaGJz/9PgUcnLlLX51mR9JixPM1ku5MNkt5LxvUpiwVYkTmzTDzDE/pImIIq5OaFwraCmWM
	EM7ARmY4mWB35TLwiILOn5CAkzcyPKEVxyoN4PQFvPeGV2P/zI3YyCH/lG5qrQNrtck0b5CZXvE
	rcnq7y0vckFVm2p7gBsS98+8QJDDmK5as0zOJQ//7CF+GYWbc9QwFPgzFsnJ/Brwx1w==
X-Received: by 2002:a05:7300:b597:b0:38a:adc5:4053 with SMTP id 5a478bee46e88-38b27a7cd2dmr28427262eec.12.1798391730849;
        Sun, 27 Dec 2026 09:15:30 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm16920703eec.19.2026.12.27.09.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:30 -0800 (PST)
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
Subject: [PATCH 10/14] rcutorture: Collect build and console errors from each nested run
Date: Mon, 28 Dec 2026 01:15:12 +0800
Message-ID: <c29a78db22d3af5fa6d3259d9f3f40c1c3924f52.1798390398.git.kunwu.chan@gmail.com>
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

kvm-recheck.sh walks a tree of runs, but kvm-find-errors.sh looks
only one level down.  A failed child can disappear from the summary.
Conversely, checking one scenario can pick up an old diagnostic
from its sibling.

Collect diagnostics once per run and limit them to the requested
scenario when given one.  Ignore stale diagnostics without a console.
Reset the configuration error count for each argument so that only
the last argument determines the exit status, as documented.

A local build needs a readable Make.out even if the guest passed or the
run was build-only.  Check for build records before requiring that
log so imported consoles still work.  Propagate parse-build.sh errors
and honor --trust-make on copied runs.

Both make -sj2 and make -s -j2 can leave Make.out empty.  Record
silent builds in the scenario log.  Older builds saved -s only in
the top-level log, so carry that setting over when copying a run.

For allmodconfig, require a nonempty log and a single successful
make status because torture.sh does not copy vmlinux.  Check for
read errors from grep and for failed directory searches.

Fixes: 63b29eaed6f5 ("torture: Make kvm-find-errors.sh and kvm-recheck.sh provide exit status")
Fixes: cd1955d050f8 ("torture: Make kvm-recheck.sh report .config errors")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/functions.sh     |  23 ++++
 .../selftests/rcutorture/bin/kvm-again.sh     |   5 +
 .../rcutorture/bin/kvm-find-errors.sh         |  66 +++++++++--
 .../selftests/rcutorture/bin/kvm-recheck.sh   | 103 +++++++++++++++---
 .../rcutorture/bin/kvm-test-1-run.sh          |   5 +
 .../selftests/rcutorture/bin/parse-build.sh   |   8 +-
 6 files changed, 182 insertions(+), 28 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/functions.sh b/tools/testing/selftests/rcutorture/bin/functions.sh
index 0f75df10f696..ad6d10428a0f 100755
--- a/tools/testing/selftests/rcutorture/bin/functions.sh
+++ b/tools/testing/selftests/rcutorture/bin/functions.sh
@@ -361,6 +361,28 @@ extract_ftrace_from_console() {
 	capture == 2'
 }
 
+# Read make options from stdin or the kvm.sh command in a saved log.
+# Only short options without arguments can precede s in a group like -ksj2.
+kvm_silent_make ()
+{
+	awk '
+	/^Silent kernel build$/ { silent = 1; exit }
+	NR == 1 {
+		kmake = (FILENAME == "-");
+		for (i = 1; i <= NF; i++) {
+			if ($i ~ /^--kmake-args?$/)
+				kmake = 1;
+			else if (kmake && $i ~ /^(-[bBdehikLmnpqrRsStvw]*s|--silent$|--quiet$)/)
+				silent = 1;
+			else if (kmake && $i == "--no-silent")
+				silent = 0;
+			else if (FILENAME != "-" && $i ~ /^--/)
+				kmake = 0;
+		}
+	}
+	END { exit !silent }' "$@"
+}
+
 # Create parents as needed, but never reuse an existing run.
 kvm_create_run_dir ()
 {
@@ -374,5 +396,6 @@ kvm_result_dirs ()
 	find -H "$@" \( -name Make.defconfig.out -o -name Make.out -o -name qemu-cmd \
 		-o -name qemu-pid -o -name qemu-retval -o -name console.log \
 		-o -name kvm-test-1-run.sh.out -o -name builtkernel \
+		-o -path '*/allmodconfig/Make.exitcode' \
 		-o -name kvm-test-1-run-qemu.sh.out \) -printf '%h\n'
 }
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-again.sh b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
index 16918714e98c..1dc5685c1ef4 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-again.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-again.sh
@@ -298,6 +298,11 @@ then
 	touch "$rundir/log"
 	echo $scriptname $args | tee -a "$rundir/log"
 	printf '%s\n' "$oldrun" > "$rundir/re-run" || exit 1
+	# Older builds recorded -s only in the original top-level log.
+	if test -f "$oldrun/log" && kvm_silent_make "$oldrun/log"
+	then
+		echo "Silent kernel build" >> "$rundir/log" || exit 1
+	fi
 	# An old run can be several levels below res/.
 	if test -n "$arg_remote" && ! test -d "$rundir/../../bin"
 	then
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh b/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
index 3c87c1974ff5..8551354eac6c 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-find-errors.sh
@@ -7,10 +7,11 @@
 # editor (currently defaulting to "vi"), allowing the user to get an
 # idea of what to search for in the console.log file.
 #
-# Usage: kvm-find-errors.sh directory
+# Usage: kvm-find-errors.sh directory [scenario]
 #
 # The "directory" above should end with the date/time directory, for example,
 # "tools/testing/selftests/rcutorture/res/2018.02.25-14:27:27".
+# Specify a scenario name to check only that directory within the run.
 # Returns error status reflecting the success (or not) of the specified run.
 #
 # Copyright (C) IBM Corporation, 2018
@@ -21,20 +22,64 @@ rundir="${1}"
 if test -z "$rundir" -o ! -d "$rundir"
 then
 	echo Directory "$rundir" not found.
-	echo Usage: $0 directory
+	echo "Usage: $0 directory [scenario]"
 	exit 1
 fi
 editor=${EDITOR-vi}
 
+if test -n "$2"
+then
+	set -- "$rundir/$2"
+else
+	set -- "$rundir"/*
+fi
+
 # Find builds with errors
 files=
-for i in ${rundir}/*/Make.out
+for scenariodir
 do
-	scenariodir="`dirname $i`"
+	i="$scenariodir/Make.out"
+	if ! test -f "$i"
+	then
+		# A missing build log must not hide the saved make status.
+		if test "${scenariodir##*/}" = allmodconfig && test -f "$scenariodir/Make.exitcode"
+		then
+			echo "Missing allmodconfig build log" > "$i.diags"
+			files="$files $i.diags $scenariodir/Make.exitcode"
+		elif test -f "$scenariodir/Make.defconfig.out" ||
+		     test -f "$scenariodir/builtkernel" ||
+		     test -f "$scenariodir/kvm-test-1-run.sh.out"
+		then
+			# A console imported without build records needs no build log.
+			echo "Missing build log" > "$i.diags"
+			files="$files $i.diags"
+		fi
+		continue
+	fi
 	scenariobasedir="`echo ${scenariodir} | sed -e 's/\.[0-9]*$//'`"
-	if grep -E -q "error:|warning:|^ld: .*undefined reference to" < $i
+	pattern='error:|warning:|^ld: .*undefined reference to'
+	if test "${scenariodir##*/}" = allmodconfig
 	then
-		grep -E "error:|warning:|^ld: .*undefined reference to" < $i > $i.diags
+		pattern="$pattern|Stop|ERROR|Error"
+	fi
+	# Only grep status 1 means that the whole log was clean.
+	if grep -E "$pattern" "$i" > /dev/null
+	then
+		grep -E "$pattern" "$i" > "$i.diags"
+		files="$files $i.diags $i"
+	elif test "$?" -ne 1
+	then
+		echo "Cannot read build log" > "$i.diags"
+		files="$files $i.diags"
+	elif test "${scenariodir##*/}" = allmodconfig
+	then
+		# torture.sh records the make status without copying vmlinux.
+		if test -s "$i" && test -f "$scenariodir/Make.exitcode" &&
+		   awk 'END { exit (NR != 1 || $0 != "0") }' "$scenariodir/Make.exitcode"
+		then
+			continue
+		fi
+		echo "allmodconfig build failed or incomplete" > "$i.diags"
 		files="$files $i.diags $i"
 	elif ! test -f ${scenariobasedir}/vmlinux && ! test -f ${scenariobasedir}/vmlinux.xz && ! test -f "${rundir}/re-run"
 	then
@@ -52,12 +97,11 @@ fi
 # In-place reruns can leave new console logs under an old --buildonly log.
 files=
 have_console=
-for i in "$rundir"/*/console.log
+for scenariodir
 do
-	if test -f "$i"
-	then
-		have_console=1
-	fi
+	i="$scenariodir/console.log"
+	test -f "$i" || continue
+	have_console=1
 	if test -r "$i.diags"
 	then
 		files="$files $i.diags $i"
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
index 63bbbdd5f4ef..1de1658dc855 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
@@ -13,26 +13,68 @@
 #
 # Authors: Paul E. McKenney <paulmck@linux.ibm.com>
 
-T="`mktemp ${TMPDIR-/tmp}/kvm-recheck.sh.XXXXXX`"
-trap 'rm -f $T' 0 2
+if test "$#" -eq 0
+then
+	echo "Usage: $0 resdir ..." >&2
+	exit 1
+fi
 
-configerrors=0
+T=$(mktemp "${TMPDIR-/tmp}/kvm-recheck.sh.XXXXXX") || exit 1
+trap 'rm -f "$T"' 0 2
+
+set -o pipefail
+declare -A runs
 
 PATH=`pwd`/tools/testing/selftests/rcutorture/bin:$PATH; export PATH
 . functions.sh
+
+read_suite ()
+{
+	if test -f "$1/torture_suite"
+	then
+		cat "$1/torture_suite"
+	elif test -f "$1/TORTURE_SUITE"
+	then
+		cat "$1/TORTURE_SUITE"
+	fi
+}
+
 for rd in "$@"
 do
-	firsttime=1
-	dirs=`find $rd -name Make.defconfig.out -print | sort | sed -e 's,/[^/]*$,,' | sort -u`
+	# Only the last argument determines the exit status.
+	runs=()
+	ret=0
+	configerrors=0
+	buildfailed=
+	if ! test -d "$rd"
+	then
+		echo "$0: No results directory: $rd" >&2
+		ret=1
+		continue
+	fi
+	# Find the parent run even when given a symlink or scenario/.
+	arg=$rd
+	rd=$(CDPATH= cd -P -- "$arg" && pwd -P) || { ret=1; continue; }
+	dirs=$(kvm_result_dirs "$rd" | sort -u) || { ret=1; continue; }
 	for i in $dirs
 	do
-		if test -n "$firsttime"
+		resdir=${i%/*}
+		TORTURE_SUITE=$(read_suite "$resdir") || { ret=1; continue; }
+		export TORTURE_SUITE
+		if ! test -f "$i/Make.defconfig.out" && ! test -f "$i/kvm-test-1-run.sh.out"
 		then
-			firsttime=""
-			resdir=`echo $i | sed -e 's,/$,,' -e 's,/[^/]*$,,'`
-			head -1 $resdir/log
+			# A failed build can leave only a log or its make status.
+			if test -f "$i/Make.out" || test -f "$i/Make.exitcode"
+			then
+				runs[$resdir]=1
+			fi
+			continue
+		fi
+		if test -z "${runs[$resdir]}"
+		then
+			runs[$resdir]=1
+			head -1 "$resdir/log"
 		fi
-		TORTURE_SUITE="`cat $i/../torture_suite`" ; export TORTURE_SUITE
 		configfile=`echo $i | sed -e 's,^.*/,,'`
 		rm -f $i/console.log.*.diags $i/ConfigFragment.diags
 		case "${TORTURE_SUITE}" in
@@ -46,6 +88,11 @@ do
 				echo No kvm-recheck-${TORTURE_SUITE}.sh, so no ${TORTURE_SUITE}-specific analysis.
 			fi
 		esac
+		# kvm-find-errors.sh checks for missing local build logs.
+		if test -f "$i/Make.out"
+		then
+			parse-build.sh "$i/Make.out" "$configfile" || buildfailed=1
+		fi
 		if test -f "$i/qemu-retval" && test "`cat $i/qemu-retval`" -ne 0 && test "`cat $i/qemu-retval`" -ne 137
 		then
 			echo QEMU error, output:
@@ -56,8 +103,13 @@ do
 			then
 				echo "Summary: Potential hang (QEMU killed)"
 			fi
-			configcheck.sh $i/.config $i/ConfigFragment > $i/ConfigFragment.diags 2>&1
-			if grep -q '^CONFIG_KCSAN=y$' $i/ConfigFragment.input
+			if test -f "$i/ConfigFragment" || test -f "$i/Make.defconfig.out" ||
+			   test -f "$i/Make.out" || test -f "$i/kvm-test-1-run.sh.out"
+			then
+				configcheck.sh "$i/.config" "$i/ConfigFragment" \
+					> "$i/ConfigFragment.diags" 2>&1
+			fi
+			if grep -qs '^CONFIG_KCSAN=y$' "$i/ConfigFragment.input"
 			then
 				# KCSAN forces a number of Kconfig options, so remove
 				# complaints about those Kconfig options in KCSAN runs.
@@ -69,13 +121,12 @@ do
 				cat $i/ConfigFragment.diags
 				configerrors=$((configerrors+1))
 			else
-				rm $i/ConfigFragment.diags
+				rm -f "$i/ConfigFragment.diags"
 			fi
 			if test -r $i/Make.oldconfig.err
 			then
 				cat $i/Make.oldconfig.err
 			fi
-			parse-build.sh $i/Make.out $configfile
 			parse-console.sh $i/console.log $configfile
 			if test -r $i/Warnings
 			then
@@ -93,17 +144,23 @@ do
 				else
 					rm $i/ConfigFragment.diags
 				fi
-				parse-build.sh $i/Make.out $configfile
 			elif test -f "$i/qemu-cmd"
 			then
 				print_bug qemu failed
 				echo "   $i"
 			else
 				print_bug Build failed
+				buildfailed=1
 				echo "   $i"
 			fi
 		fi
 	done
+	if test "${#runs[@]}" -eq 0
+	then
+		echo "$0: No results found in $arg" >&2
+		ret=1
+		continue
+	fi
 	if test -f "$rd/kcsan.sum"
 	then
 		if ! test -f $i/ConfigFragment.diags
@@ -127,11 +184,25 @@ then
 	echo $configerrors runs with .config errors.
 	ret=1
 fi
-EDITOR=echo kvm-find-errors.sh "${@: -1}" > $T 2>&1
+# kvm-find-errors.sh takes one run directory, not a tree of runs.
+for resdir in "${!runs[@]}"
+do
+	# A single scenario must not pick up its siblings' diagnostics.
+	if test "${rd%/*}" = "$resdir"
+	then
+		EDITOR=echo kvm-find-errors.sh "$resdir" "${rd##*/}"
+	else
+		EDITOR=echo kvm-find-errors.sh "$resdir"
+	fi
+done > "$T" 2>&1
 builderrors="`tr ' ' '\012' < $T | grep -c '/Make.out.diags'`"
 if test "$builderrors" -gt 0
 then
 	echo $builderrors runs with build errors.
+	buildfailed=1
+fi
+if test -n "$buildfailed"
+then
 	ret=2
 fi
 runerrors="`tr ' ' '\012' < $T | grep -c '/console.log.diags'`"
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
index 1a223f221e7f..a68335cf34ab 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
@@ -43,6 +43,11 @@ then
 fi
 echo ' ---' `date`: Starting build, PID $$
 echo ' ---' Kconfig fragment at: $config_template >> $resdir/log
+# A rerun replaces the top-level log, so record silent make here too.
+if test -n "$TORTURE_KMAKE_ARG" && kvm_silent_make <<< "$TORTURE_KMAKE_ARG"
+then
+	echo "Silent kernel build" >> "$resdir/log"
+fi
 touch $resdir/ConfigFragment.input
 
 # Combine additional Kconfig options into an existing set such that
diff --git a/tools/testing/selftests/rcutorture/bin/parse-build.sh b/tools/testing/selftests/rcutorture/bin/parse-build.sh
index 5a0b7ffcf047..9e5e79967d0f 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-build.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-build.sh
@@ -20,7 +20,13 @@ trap 'rm -rf $T' 0
 
 . functions.sh
 
-if grep -q CC < $F || test -n "$TORTURE_TRUST_MAKE" || grep -qe --trust-make < `dirname $F`/../log
+# A copied rerun has a new log, but keeps the original build settings.
+dir=$(dirname "$F")
+if grep -q CC "$F" || test -n "$TORTURE_TRUST_MAKE" ||
+   grep -qs -e --trust-make "$dir/../log" ||
+   grep -qsx 'Silent kernel build' "$dir/log" ||
+   { test -f "$dir/../log" && kvm_silent_make "$dir/../log"; } ||
+   { test -f "$dir/qemu-cmd" && grep -q '^# TORTURE_TRUST_MAKE="y";' "$dir/qemu-cmd"; }
 then
 	:
 else
-- 
2.43.0

