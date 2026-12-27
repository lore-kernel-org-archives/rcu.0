Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391739;
	b=2yaDpV1zIvfQl+fz0RcAFi79LFxaxmDVTCKC0k8R9A6izX2YeB2GxsObCJ/lqWLtVb9A
	 iqMxfzvoz4r3GwUFoOSN1+qw/s/VbLQydXjHK9ZiLgAE4qHCowNwYzofRQ9V9ztqXsx+J
	 BZ8mfx9b6JLmrwbmG7c/YeookGyZ/gU1CiduyWQ0UaJ0ghwgcX8PZr8/Wt9ktXfvNGNGl
	 BmKrf6dVU3r1mA2gJTY4/gxE37vK8FdJg7qr5A1fqMaT1RMTp16pFuJTrM7z8kmT6Tdxd
	 stXTm/2v02QZD7OOd5ZQwY7ZKZPelFLT2EbmZXAPKGHHinEBzixM5olyEn4EId0S5Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pAjjsmt1bZ2ap7Y2kSx6aLaO5Gx3/XTiWW+U1zKQgDs=;
	b=5WqMDztxtMkuUwkLwlanq2dU/X4iKbgQm7BdM8ZihaDB1oBKps0pHcsV8jU9fOaD8lgM
	 BXb0imzIfcYDY6PObuBXYrDM8HtJpRCnFpclf63cWyzywUDkgyHXZtBeO0VqdWRSsxgPl
	 NNtNyW3xb0mdnv47oy2kiru8NhIn2hFp6aSpcABmbXRqeNiBGL3uDMfp+KNJCt5b8IsB/
	 hYCfxWYCU92mxD+H0z601FI/EfNKYqRIPXp0Uso/3wDwgbqanTqIFZBC1SdBmE89wAXYF
	 Noiki8+0EKHYhTzUsXW5BDy6eKx3MSHQf5kEfMUJeVpgc+Do8GeOLp2I8UpNNOABugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bupBw50l;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E843606A339
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 17:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E843606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bupBw50l
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso636914eec.0
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 09:15:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391738; x=1798996538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pAjjsmt1bZ2ap7Y2kSx6aLaO5Gx3/XTiWW+U1zKQgDs=;
        b=bupBw50lRiaZV4lXu5HuFIJZNjavLFVvA9tD+PbNYmLECXQQu96kz0KpmE0/Uf22Hi
         h7z5UocqFR4IB+RKkI7ijfAylBCADOy2mw5oNcczUwJfx5zbI1daJatsmkTFQfs7OOzu
         ZEn+z7vFp4i7mzv7TVFr5L2o2xrRFVOba+ofJ53qp7dALGTTfFfr9yN9ikeEs9jteMd8
         3fHaHjlLNAKkHU165AQOoZyPBL5hO3NaABwV/KElLw8OlrA0koNheDFgE6X+z15rNZg0
         rr524xnadwte+vJ16L6AL61GAPGsoWHxcaflWmuVS5c/gpEYjaj5rTObf3bpkGIRfoNT
         YnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391738; x=1798996538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pAjjsmt1bZ2ap7Y2kSx6aLaO5Gx3/XTiWW+U1zKQgDs=;
        b=g16Q1mtrWzOUghrxwNoBH9rnbDZjgFPNZozCzX4ZkdYFz0VCxos/Rmm0zaIzV/l+6A
         IO6geMVL4abWA2l0RX0gq34ho8KUa1Kv23q45JHjYHu5s6rUVPXylpVX7qf3e451dYII
         hMKYiVQIG0dBYinGvwqjYcXnLP4Ze+2aadUdOFko99p+qLH7IFh7StyuQRG7Pt3A88WP
         uBBI3aOst4x9B4rAQo/PdXB0fBcwekyJ8X8SxVpq7dfDnltSwVfZgReq1wWzrMpPJxz2
         Rxyps/wzEQiY51NhVrRO77bH4RCv++w0cMYQpN3ygmVdzHulfssM+XKhAeQdrGh3pxkx
         VmIQ==
X-Forwarded-Encrypted: i=1; AL+hErHwEvEjv/dLwjirCioBK8SVsQiWsvfL3vP4IFX+EIuoKGSQiiyXbtCt4F/ISkFkoryuDX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOmCB6YrWPEuBhwT62m0vqN+CfPPziYe7XlAjYROvuqBzB0VUI
	K09o4wr/7neJIIK05UDh7XlmNXEgqwq0XrNDILLG6LjYPzkuJWjErN8X
X-Gm-Gg: AZFdTZcaG7c3sD7TezTNeKzDqGuqUYVWFlypj0osY3mqmE9oLdYV5Be9ZuxV2YbXPq6
	eZJe3n7oPk2GIZi1PfsESS3INr9bI2Ft2FXle4I9/iZd5gn80RwNih4zTolghbF8Ron61y+9hkC
	5yyGcpXbkSi8V2gljq/JldiPgOXpEZaSf68U7wr2X29aczUfnAZrftpkmDXcaXKwKcq6OE9ZVmZ
	YGsHkHDShJPMk4EarWdQMLAPeUSUsJ1TWCLrkQO1lpMJu5rPYz/j92sDQzb90YGBRANImocqhJp
	zpcK65gvgTsz8uQI9VoxbjNvLzQhIeeB8o7N3a6123RnIXIM/d2of8+frNUJnbB2gRbaLfFZ8GL
	c0SToE2LAiWhHcHDBCrwtZXp/CoBXuL8Tbq8eNIKeHJhyMPpDVF8zRAhbfbWZrSJFG4w5AlANr+
	0NKeo6CCDJzJjJ/WKAhzCA9ri655KPewdajCcKtI8WZrbCuuULHeRElkzYRkQvBOx5T9Mx7BLcJ
	3kIRu6JMjhtl9fImBASDBynY0kZ9RIaOnw2zHDLFaJAp7nFDdk2JdPTbyfDuOwiOZUcoSYKi1W8
	kizogHupJh5pIsqH7uDqKTL8OQwJt+0Koe4ctSM0hITm1vO4RPn44bgBU0TC0DyGjJ/ik/hqLXn
	Ic0UcKEPcecUyw/ian/EunIvw2P+EJjLUTjLirK9YU/nmIXiDDwr/FSSUK8kbeWfCOw==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr28156549eec.27.1798391738359;
        Sun, 27 Dec 2026 09:15:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3ca39f9asm16920703eec.19.2026.12.27.09.15.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:15:38 -0800 (PST)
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
Subject: [PATCH 12/14] rcutorture: Report failures to write console diagnostics
Date: Mon, 28 Dec 2026 01:15:14 +0800
Message-ID: <c50b585625c28165d7c49d16e0bdbb69bddef614.1798390398.git.kunwu.chan@gmail.com>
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

When the filesystem fills up, parse-console.sh can lose a warning
before it reaches console.log.diags.  Recheck then reports success.

Check writes to the scratch files and the final diagnostics.  Count
a parser failure even if there is no diagnostics file to read.

Fixes: 63b29eaed6f5 ("torture: Make kvm-find-errors.sh and kvm-recheck.sh provide exit status")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../selftests/rcutorture/bin/kvm-recheck.sh   |  6 +++++-
 .../selftests/rcutorture/bin/parse-console.sh | 19 +++++++++++--------
 2 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
index 10456ef54d7b..645194bfbff1 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck.sh
@@ -226,7 +226,11 @@ do
 			then
 				cat $i/Make.oldconfig.err
 			fi
-			parse-console.sh $i/console.log $configfile
+			if ! parse-console.sh "$i/console.log" "$configfile"
+			then
+				print_bug "Summary: $configfile failed to check console"
+				parseerrors=$((parseerrors + 1))
+			fi
 			if test -r $i/Warnings
 			then
 				cat $i/Warnings
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index 063b3a00f18c..0f0b17f97b72 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -31,7 +31,7 @@ if grep -Pq '\x00' < $file
 then
 	print_warning Console output contains nul bytes, old qemu still running?
 fi
-cat /dev/null > $file.diags
+: > "$file.diags" || exit 1
 
 test_succeeded ()
 {
@@ -160,7 +160,7 @@ then
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
 		}
-		}' > "$T/seq"
+		}' > "$T/seq" || exit 1
 
 	if test_succeeded "$file"
 	then
@@ -168,14 +168,14 @@ then
 		then
 			print_warning "$summary_prefix$title" `cat "$T/seq"`
 			echo "   " $file
-			exit 2
+			exit 0
 		fi
 	else
 		if grep -q "_HOTPLUG:" $file
 		then
 			print_warning "${summary_prefix}HOTPLUG FAILURES" $title `cat "$T/seq"`
 			echo "   " $file
-			exit 3
+			exit 0
 		elif test "$TORTURE_SUITE" = hazptr
 		then
 			echo "Summary: $title expected exactly one successful hazptr verdict"
@@ -189,9 +189,12 @@ then
 			print_warning "$summary_prefix$title" `cat "$T/seq"`
 		fi
 	fi
-fi | tee -a $file.diags
+fi | tee -a "$file.diags" || exit 1
+# Check the writer-progress pipeline as well as tee.
+test "${PIPESTATUS[0]}" -eq 0 || exit 1
 
-console-badness.sh < $file > "$T/diags"
+# grep returns 1 for no matches.  Check the redirections separately.
+{ console-badness.sh || test $? = 1; } < "$file" > "$T/diags" || exit 1
 if test -s "$T/diags"
 then
 	print_warning "Assertion failure in $file $title"
@@ -243,13 +246,13 @@ then
 		summary="$summary  Starves: $n_starves"
 	fi
 	print_warning Summary: $summary
-	cat "$T/diags" >> $file.diags
+	cat "$T/diags" >> $file.diags || exit 1
 fi
 for i in $file.*.diags
 do
 	if test -f "$i"
 	then
-		cat $i >> $file.diags
+		cat $i >> $file.diags || exit 1
 	fi
 done
 if ! test -s $file.diags
-- 
2.43.0

