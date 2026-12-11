Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997443;
	b=Nq/DehP/lOkGzwGxKuE3MOGn9Ghi5egzn5uQF6b8PtyqSyIzPDJwVgbnKwhHMa2xEzA2
	 tCRgarWAYL78mOYRKYVTP0+GXRS8i6KXi48s/tNDv/asmwX+Rrab6mrljMaW5EPohpsB6
	 IbOswW4uJvCp64jVVbP/6ABKFZGNn6zxJOnfshYfNfKStglk2PYVZ/md9p8064LqbT9qX
	 3gE1Hq9BLA2LhV+9s+zwh2LL8TQmsHyKQdVoGwM4VIk+fjl5vrXuj8tw2xx0ixOND75bu
	 hi+K9c/Yx/0o/z+rWhenouZ2Kyq+E4ijCGxoU/fgNMXqN1AgwWivtUETKV/pqXDHMqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pI0O1mIICrGwtJYtKoqWZPQWvOcaFrNdlox1PIW5StU=;
	b=QaYRAoYaUOrtDTBWpdLF+WPnIqTutyyv+fAo4r0/oK7rTv2Jvf4JS4i8wHTiaiEurUGl
	 Sn1MOtWtjd5BCrRqCpRIUkzisn+vHhAvVRgOCsJfwcWH0nQ4luAOiVTbAUBz9JKpuh/Lx
	 ImaZpBAFwETA4bJkoVksLak09fZycsmalX/BRifSQYzZPbuNOJeWiLJDLUeIXg0Rcx2XJ
	 U1PgcnWmCVJvoPaKKvLAwYyC4vLEvuW1BXlbL20gXV7q3IdzkNtjwJk7xl9XC0TzYBQ5l
	 z13aGqimr/al7Jsqoi/0Q/IgVikVLHpaOtOwLViCcAstv1QA/bKLgFo/BoSXawaC0eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YuvEwb9m;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEE6606A325
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:57:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CEE6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YuvEwb9m
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38190551625so1371225eec.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:57:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997442; x=1797602242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pI0O1mIICrGwtJYtKoqWZPQWvOcaFrNdlox1PIW5StU=;
        b=YuvEwb9mEpITpqBWbLSfL+oHRpIRC9W8fnj4ACqt2Lj8i2KyaqWmT2jd+5fto43ZK4
         h6OCqmjMpU8xIXPh9Q4PemgCVEGoyZLLyIQ1XrC6fKGkHqFnC5WFq3eHs2TP1/NRnL5F
         bCEma39fyzpbirpijye9Rjt3whcv3Az+oMJWbaBqfBql7niPfC3caWxTlyUjqnTzfvqj
         RtKGacTx3z1E5H3GDHdqxCzyQXFupGqtxXlZuIY5ya8Dkv9ain5BChPsgtWDR8s7RzrE
         x0z95msccE0aRZmddkeJoqTtAFjWeDL44zycWk4guHNDFEQrb3SvSW6v2FhCUySo/Etk
         bRxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997442; x=1797602242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pI0O1mIICrGwtJYtKoqWZPQWvOcaFrNdlox1PIW5StU=;
        b=Ulr00WbtVe+POL7YjJK5rrKvUP20P/et2svjvX12XMokjWOo1Qq3l4JLUIalT5wfYQ
         DYwPU1Pmt3GJN6BuxMY2H6ClLcCYbGXLmPZLxFv4J1G2Ei6Os8JjCZdORAln6Ovck5c6
         d0RFksfpcp4RCIVRLb5KKKfWSfr7c0KHZkUAxQ0jZ8GC4L3XORmX9WNdHlidGQPhZNSz
         OpsTl47LJqsOvv1cGQRK9NHk5Kmqz3/ZZLodINi76GmCQ0DtHTnpFEW7UmbVaPjFQR/2
         6Vr9i0quDldtnrz/8K7V/SRsnXOwtZCnbQMFkxGJiQQ/tm/swE66nCx+vdCiwvrLFazm
         0hMg==
X-Forwarded-Encrypted: i=1; AL+hErHXYlCZH11eWdyuXxSO2DxezDMbiko7SYiVJxs7ZZPeJ7Iu2xQlqgpyIrEfnK8eAZXa0U4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcVg3G8A1wnBuU8RRkK5EdB1aUK5BAnQUL/4eVBQ8QYZyrgKYj
	vGHHiDKC09X79cOYMnDhc8wNzvcNU+a7uWHSaTs/TzLehUG1mkgzrPrQ
X-Gm-Gg: AZFdTZcDxZFQ1CtVmLL30DoaLLh28BJXYYFogovGTbYAVc/LgO8YyR61141R+XbeoCN
	PLxzG8mIN6I3t9jhmBXEcF9OKiMvIZx+KKXRxkBan2NO+MBGUQwUV9dFQAyvmYjaCEh3Pbs5kqJ
	zhrZ1lPD4AwTa00PwABlAkyPHv0MmWEKO4ADk+bnhxgB81cGTkuBj6ATnkPQOBhR68zgiQxSbwq
	X/94zAMr4SNSxAoe2NMfnKwv7ioabJxIrYshdksw3IbLMHDh43OBHK/uyD2OGYJtUxgsGLPRgZe
	j2oELxE0CNZsdOZ0ule19cu3SUfYakKW/UNq+vBqOLKaDJM9gm8/NCP8zkuvVL8Zqj0YrFOoyMi
	Pl7JK6zt1qxlQ0fkBqbAvIY2pyQ/rq2Zw5tSLw/hO7j6II/NP5L05AZfcBDF66wZfHZRCWrH6Yu
	Ynz1uZEFLSF7sbnPDSEnxinJLkV8rV4mETWJfIZQFYbnMVkcIbXHcOv1CW/IcSU2PYXMZdJJuOU
	HIOq3X/fnmtxdaq2ZbosPHPa6kL766FP0LNUMhAMWXBC31gIJny+HHR8KvFbyOA+SCPW0YW3wzQ
	+CQD9AW8g4jam7sMgYF1R4iNTYhco2Jxy6V5MUMedRgRco20+mkpMHW4ZOcjEHWQQdxDeLoCo16
	xW1x6TZSYe8p6d78hRuVdRYZsCLw3lAw+Xh2Yt0BKpcQ=
X-Received: by 2002:a05:7300:54d:b0:387:2fe5:907b with SMTP id 5a478bee46e88-389e365cc43mr3186898eec.21.1796997441525;
        Fri, 11 Dec 2026 05:57:21 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:21 -0800 (PST)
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
Subject: [PATCH v2 06/17] rcutorture: Compare console version counters exactly
Date: Fri, 11 Dec 2026 21:56:19 +0800
Message-ID: <20261211135630.1294602-7-kunwu.chan@gmail.com>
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

Compare unsigned decimal counters as strings so awk can distinguish
adjacent 64-bit version numbers. Test progress and regression at the
double-precision boundary, digit-count growth and a decreasing
counter.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../bin/parse-console-progress-test.sh        | 12 +++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 21 ++++++++++++++++---
 2 files changed, 30 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index b91299b55455b..cd429bb47b5b4 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -78,5 +78,17 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+# Adjacent integers across awk's double-precision boundary.
+check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
+check double-adjacent-regression fail 'BAD SEQ' < <(
+	stats 9007199254740993 ''
+	stats 9007199254740992 ''
+)
+check digit-growth-progress pass < <(stats 9 ''; stats 10 '')
+check large-version-regression fail 'BAD SEQ' < <(
+	stats 18446744073709551615 'wgps: 1'
+	stats 18446744073709551614 'wgps: 2'
+)
+
 echo "1..$nchecks"
 test "$nfailed" -eq 0
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index be1e943ca4d51..d63fa43864ad4 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -69,24 +69,39 @@ then
 	sed -e 's/^(initramfs)[^]]*] //' -e 's/^\[[^]]*] //' |
 	sed -e 's/^.*ver: //' |
 	awk '
+	# Compare decimal counters exactly.
+	function countcmp(a, b) {
+		sub(/^0+/, "", a);
+		sub(/^0+/, "", b);
+		if (length(a) != length(b))
+			return length(a) > length(b) ? 1 : -1;
+		if ("x" a == "x" b)
+			return 0;
+		return "x" a > "x" b ? 1 : -1;
+	}
+
 	BEGIN	{
 		ver = 0;
 		badseq = 0;
 		}
 
 		{
-		if (!badseq && ($1 + 0 != $1 || $1 <= ver)) {
+		sub(/\r$/, "");
+		vcmp = countcmp($1, ver);
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
 			badseqno1 = ver;
 			badseqno2 = $1;
 			badseqnr = NR;
+			badseq_invalid = $1 !~ /^[0-9]+$/;
 			badseq = 1;
 		}
-		ver = $1
+		ver = $1;
 		}
 
 	END	{
 		if (badseq) {
-			if (badseqno1 == badseqno2 && badseqno2 == ver)
+			if (!badseq_invalid && countcmp(badseqno1, badseqno2) == 0 &&
+			    countcmp(badseqno2, ver) == 0)
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0

