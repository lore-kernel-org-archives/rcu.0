Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798390917;
	b=iI/qPH6wm1lSiaasRBWBUR9PP3Qn456SXuTXxCY7Ac7s6L5LIJ8DyhfWKgsqXiXut0IP
	 x3sn1EADieSH5j37aiK87FNLOOehwkra1sTartyEmPVHBMZqiPy7yoD1xPF6LUVPXBgUz
	 FbiBBUY46yux8LpDDLF3J4KBPnyVfRrpgPKcOGDaF3tma2levm8sKycYUJLIVeXajYjfB
	 qKpZ2PsFLEZS0QrScZOXhvbWaE1slFonOJS5+7LAf/7M28EfjqZb4hraaKqxLXRsW8p6o
	 SNTKmTkcS0WD4U0vv+SF3O2KRxtVofJ/czR3LJyJA228TlL8qKlgC8BNcqY8cO2l/fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798390917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xBy1iqiCCvj/m0XHRPX/yIFpYZqR9PwOtHklYNoYTAw=;
	b=lkmjrlFJVUjDvlWFV8h8RUKuwLltNdjPQfq3Amope6xbCkTLZ0ETFqYjxqPAJQw3Ut9m
	 d3/iWd/AnaXFHyasFfkR5vWRe63yMTK0RalXRMXdn2L9RbJe8i4GokDi7c2BiWirWyUKk
	 Wm9bZCxLwbFYJQ5F/zZyevR1QzIgFLrLHpB2mgv0AoNVonl8xLU872CImUht9NmABatwW
	 7Ea5BC4KfT7AnGutITxwvPo8WB9m3qDjhfb7oAhaREwIy9pmBsgR7lUP8x0A+kTCwNBDx
	 eaJAgHolLTb4xbDTlTn2T3Sd4P3ojqHZIhN4Ylj3GMltx9PkNSRsiE35qYGPpL1MMvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geiqh61a;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A0F606A321
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A0F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geiqh61a
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so4653544b3a.0
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798390916; x=1798995716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xBy1iqiCCvj/m0XHRPX/yIFpYZqR9PwOtHklYNoYTAw=;
        b=geiqh61axuIJWZTvrXO/7tWZ3xzvGG5G0SLKARf5ktYUsvo8uwQWiE8GZltZZxzZlH
         EciARMGrr90oYMuJgdk+2FEtzpAnxKKiSWSxOmZorN58S8PKCkOwQwkeoYPbELQ9K0NA
         1K8h1EntnP1YWwoEJj4/23A2MOHQlijo5zPXyutnwU871xN2CsenOp9m708Cx/mkUHXy
         5o8EY7mFS9qlw9OuQvgGq05Vo5eizWX/UDUyC/FIn35btLvUlQuCY+0u77Z6ETniqvLq
         Npm1QVmxLrSFzfhrw1xfW+4KyCYOdLr8VIpRMdsw/PxtgoQHF+bg1RKhPyfaAktJv8sH
         RJHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798390916; x=1798995716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xBy1iqiCCvj/m0XHRPX/yIFpYZqR9PwOtHklYNoYTAw=;
        b=zL40Avu8FP6FTret2TSEtLC21maxaNlYiVMZkwkXFewJepwzxwQKDRdP5tSnlUEnfJ
         X1YVU+ojQi0+hfaTCB1pyfMdvViXi8IZNAvR60zMJRownK5gjigElm7jbt8H5ayanV0O
         SHGJwAUrAQCuAiquN35s8LY4nBtXVl0vYi1T8adzYU1G4fjXi8XkF/Gy/uv/oHuExlcy
         VRdZ/gPpNC/vnKgPFKVjge+DcqzcF8yaRjFy8vebe62UlXX7L2D54Xf+wHDnTg+Bwhhd
         QDEbuNxeTHlmtix4Zj5npn2Bjidb/CQnh44sI5z2zptp49BO+FYLEXSgEHAEkRx+a1Lx
         eU5g==
X-Forwarded-Encrypted: i=1; AL+hErGJMYPnnXu/Poabr/wThZ4UUBv4DbFa2OP6oBQBBe8hwkZh8mZvyLEASAE+yQDuLNp9BKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1uZBTu5JhyT3TRpeEF3nCWLDgMeqwvhndni4LqTOjoWUxTEm1
	mSw/MBtFZjO5val4Rln0Yqf16QfVAJK5TsAER6X3yf+GEmbvSyF82S5C
X-Gm-Gg: AZFdTZdBsi+0bHMzAEqKT/y6EzllWsLPQjuKLzScxUOlwE6eS4ZZuwNDCmPi3G5+I06
	O7o/gB7ttb2snKmzZYxENfrhZ2TmfxXcIO3xPbYCiCzAh2otp+lIYbrq95IcBuNNZfQY2qFMyBb
	fwwJhtWsPygaBrpIUem9XcA0XCuL8CyxwiNDQ6NCDX9gcN9/DLJ9JL6uGC3KySV7EupGxXqOf9A
	eFmqrkhMsNgttpvVfeSQIFIkTCm/Cg7A60BFcery3QSk3uqAgWJFURrBocWN8Mwvt+xmZsPvuCW
	/JQXM3goNgFFYtcAcCpaDTu3pgfOuX9NhJe5+iRimyKmj2/usk4JhRb7kUIFiLSCtfotW1ZyLF7
	Zbtdpx1G0TS46b8j/hSdzAWVbkQEyUy/8LRC01HWccgkUOdDhVwm2XZ8Z4QRPruu10sFO3UYOJW
	03WxSMWphSEZFd0j0H36lyFVCxMMI3NPuLCLKtV7nGcfaAe1r2K2bnYrTllFPp4HDNXnkqezl4s
	QlHCNQeHZf7U6sSKw4R/OGrl48nnDCQoPuKLN1c3K+St65itSb4FjBgsR6e9W8bxEaOm1SB7T2y
	4u5cfo+CWpFK82roWRYOS3CYYMJWT9IQukfm2Vv0qvB8dG+HetFboTr4qv8Y+e71VlDb7Ntv15P
	uGCTyIj/2ZsjZde3EHT0WTY7ms+9TB6B8CnwP0yAj2yZ/JdDzzoTvqv9fWhyYbu1Oc1SOWuKYOf
	8r98Al6reV9Ew=
X-Received: by 2002:a17:90b:3c91:b0:3bb:66f0:4aae with SMTP id 98e67ed59e1d1-3bbbb7e0d40mr13214250a91.66.1798390916034;
        Sun, 27 Dec 2026 09:01:56 -0800 (PST)
Received: from kernel.. ([116.128.244.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc23208203sm15479669a91.15.2026.12.27.09.01.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:01:54 -0800 (PST)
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
Subject: [PATCH 07/14] rcutorture: Plan CPU affinity with gawk before starting a batch
Date: Mon, 28 Dec 2026 01:01:00 +0800
Message-ID: <1091314be5bbbe3301ca5484870a891bc24050a1.1798390398.git.kunwu.chan@gmail.com>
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

The CPU allocator uses arrays of arrays.  With mawk as the default
awk, kvm.sh can report success with an empty batch and a rerun can
lose its CPU assignments.

Use gawk in both paths.  Compute all assignments before starting
jitter or any guest so that a failure on the second scenario leaves
the first one unstarted.  Honor --no-affinity on the initial run
and save it in qemu-cmd for reruns.

Fixes: cdeef67d8fed ("torture: Make kvm.sh select per-scenario affinity masks")
Fixes: a5202e173d3b ("torture: Make kvm-test-1-run-batch.sh select per-scenario affinity masks")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-test-1-run-batch.sh    | 29 ++++++++++++-------
 .../rcutorture/bin/kvm-test-1-run.sh          |  4 +++
 tools/testing/selftests/rcutorture/bin/kvm.sh | 12 ++++----
 3 files changed, 29 insertions(+), 16 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
index f87046b702d8..08ff25699942 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run-batch.sh
@@ -45,19 +45,14 @@ done
 grep '^#' $1/qemu-cmd | sed -e 's/^# //' > $T/qemu-cmd-settings
 . $T/qemu-cmd-settings
 
-# Start up jitter, start each scenario, wait, end jitter.
-echo ---- System running test: `uname -a`
-echo ---- Starting kernels. `date` | tee -a log
-$TORTURE_JITTER_START
-kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk
+# Plan the whole batch before starting jitter or launching any guests.
+declare -A affinity_export
+kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk || exit $?
 for i in "$@"
 do
-	echo ---- System running test: `uname -a` > $i/kvm-test-1-run-qemu.sh.out
-	echo > $i/kvm-test-1-run-qemu.sh.out
-	export TORTURE_AFFINITY=
-	kvm-get-cpus-script.sh $T/cpuarray.awk $T/cpubatches.awk $T/cpustate
 	if test -z "${TORTURE_NO_AFFINITY}"
 	then
+		kvm-get-cpus-script.sh $T/cpuarray.awk $T/cpubatches.awk $T/cpustate || exit $?
 		cat << '		___EOF___' >> $T/cpubatches.awk
 		END {
 			affinitylist = "";
@@ -77,9 +72,21 @@ do
 		}
 		___EOF___
 		cpu_count="`grep '# TORTURE_CPU_COUNT=' $i/qemu-cmd | sed -e 's/^.*=//'`"
-		affinity_export="`awk -f $T/cpubatches.awk -v cpu_count="$cpu_count" -v scenario=$i < /dev/null`"
-		$affinity_export
+		affinity_export[$i]=$(gawk -f "$T/cpubatches.awk" -v cpu_count="$cpu_count" \
+			-v scenario="$i" < /dev/null) || exit $?
 	fi
+done
+
+# Start up jitter, start each scenario, wait, end jitter.
+echo ---- System running test: `uname -a`
+echo ---- Starting kernels. `date` | tee -a log
+$TORTURE_JITTER_START
+for i in "$@"
+do
+	echo ---- System running test: `uname -a` > $i/kvm-test-1-run-qemu.sh.out
+	echo > $i/kvm-test-1-run-qemu.sh.out
+	export TORTURE_AFFINITY=
+	${affinity_export[$i]}
 	kvm-test-1-run-qemu.sh $i >> $i/kvm-test-1-run-qemu.sh.out 2>&1 &
 done
 for i in $runfiles
diff --git a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
index 957800c9ffba..1a223f221e7f 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-test-1-run.sh
@@ -207,6 +207,10 @@ echo "# TORTURE_JITTER_START=\"$TORTURE_JITTER_START\"" >> $resdir/qemu-cmd
 echo "# TORTURE_JITTER_STOP=\"$TORTURE_JITTER_STOP\"" >> $resdir/qemu-cmd
 echo "# TORTURE_TRUST_MAKE=\"$TORTURE_TRUST_MAKE\"; export TORTURE_TRUST_MAKE" >> $resdir/qemu-cmd
 echo "# TORTURE_CPU_COUNT=$cpu_count" >> $resdir/qemu-cmd
+if test -n "$TORTURE_NO_AFFINITY"
+then
+	echo "# TORTURE_NO_AFFINITY=$TORTURE_NO_AFFINITY" >> $resdir/qemu-cmd
+fi
 
 if test -n "$TORTURE_BUILDONLY"
 then
diff --git a/tools/testing/selftests/rcutorture/bin/kvm.sh b/tools/testing/selftests/rcutorture/bin/kvm.sh
index 86dd5c131d22..7ad6aa393665 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm.sh
@@ -487,8 +487,8 @@ echo $scriptname $args >> $resdir/$ds/log
 echo ${TORTURE_SUITE} > $resdir/$ds/torture_suite
 mktestid.sh $resdir/$ds
 ___EOF___
-kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk
-kvm-get-cpus-script.sh $T/cpuarray.awk $T/dumpbatches.awk
+kvm-assign-cpus.sh /sys/devices/system/node > $T/cpuarray.awk || exit $?
+kvm-get-cpus-script.sh $T/cpuarray.awk $T/dumpbatches.awk || exit $?
 cat << '___EOF___' >> $T/dumpbatches.awk
 BEGIN {
 	i = 0;
@@ -534,7 +534,7 @@ function dump(first, pastlast, batchnum,  affinitylist)
 		print "mkdir " rd cfr[jn] " || :";
 		print "touch " builddir ".wait";
 		affinitylist = "";
-		if (gotcpus()) {
+		if (no_affinity == "" && gotcpus()) {
 			affinitylist = nextcpus(cpusr[jn]);
 		}
 		if (affinitylist ~ /^[0-9,-][0-9,-]*$/)
@@ -620,17 +620,19 @@ END {
 		dump(first, i, batchnum);
 }
 ___EOF___
-awk < $T/cfgcpu.pack \
+# The CPU selection helper uses GNU awk arrays of arrays.
+gawk < $T/cfgcpu.pack \
 	-v TORTURE_BUILDONLY="$TORTURE_BUILDONLY" \
 	-v CONFIGDIR="$CONFIGFRAG/" \
 	-v RCUTORTURE="$RCUTORTURE" \
 	-v ncpus=$cpus \
+	-v no_affinity="$TORTURE_NO_AFFINITY" \
 	-v jitter="$jitter" \
 	-v rd=$resdir/$ds/ \
 	-v dur=$dur \
 	-v TORTURE_QEMU_ARG="$TORTURE_QEMU_ARG" \
 	-v TORTURE_BOOTARGS="$TORTURE_BOOTARGS" \
-	-f $T/dumpbatches.awk >> $T/script
+	-f $T/dumpbatches.awk >> $T/script || exit $?
 echo kvm-end-run-stats.sh "$resdir/$ds" "$starttime" >> $T/script
 
 # Extract the tests and their batches from the script.
-- 
2.43.0

