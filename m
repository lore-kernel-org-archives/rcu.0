Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278526;
	b=xvmSIkLrHu0sc/zV8AaQdZsyJTqPRvF2tbtKOHCd915ZbvGW0PsgreqaXcCDQF6nLqop
	 CTRFV2BDdH5utPmTyAYab7ulyEYzYJW4lHJZi2uBVxMeTGyasMAJfHXMervDhapJ1/k7d
	 rA0R9JSKmOGKEVAjM/14PqAU7Lyhg6tgvRp6lOdoFAxWOI6z0aX2HIzoplMTZPJeAclfZ
	 XJB5ji1AB0wcNAO2qTKlcBJiaCiwgw0kmUd/JGdyJy14Tnd8W84DdyeuuRgp5vIetesBR
	 dnXeCqyVfDkCmrVZ1yobvZQ9LBsTek8p4d2MFcPW6vSbTYO6QulQF7/XejpBQ3A1+hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
	b=jchNRnVtBFZ4zsnv8HaMT4jmz1gT96K8PCPugl/edhiS7NgWOIZSq3S1SfDnOMxO0mNz
	 OcwcFYA7iDwaQ1weA7txkPTS4dJpiX/iL6mGyhDPSv24/vsU0IJiTqExL+VJctGLtI5f7
	 T28N3VK0BZi1EEIgDsBOZlumx6Ct9MDLvF1Y1hk4gk5HPnIwBtQrahFQkWPOxEUbmkPRj
	 gDNk1l/cjTGldIqIQx8Twul3vHTkiE1saEeuKaTB5btq3dDRsGZKzd2XrVyU2W6Smz+b7
	 DbT1jrXFDxlf69XgB8suy8z2bCl70BP7sgtK9LLBwrcHIsbskpG0WUwvpC8nxe4q1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lV2nUAYV;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BE6606A320
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:48:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BE6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lV2nUAYV
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f554371927so22730725ad.1
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278525; x=1798883325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
        b=lV2nUAYVHVgGl8yq1k+KdgXJFX8I12wmojAVESMv9ccRmZOWrclEYVjsMCOZw3R1Vx
         mh05qXj8MXAEyLfO7RwaE23kF7ShvxJk71UiexK27dlQWp1Kk96pbte5VhtyMysCvfRM
         l1ZMQGHN+t/1V8UVtRC6EaxxCPPlNGagkN/Q5TmU/XLdlzc7uYsMRNOx0pomabn6yoju
         OOCbUConKWdHD3Hl2Dz6XxlwF55gJoyB7S27ef+z1XrlhhK23YFy3fCVONVCnUrn109v
         +dW7EduVGu7K073yiHrBF6hOcHqocNoukXUlnnbrJKWYSlfKkzGG3RE5EmHlJ1XRidun
         wrfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278525; x=1798883325;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lFhdZ9MemrLhZtBETOqJU0jgo0N4O+SxyS69uewm+go=;
        b=G3YmAkKkoEu6aPvlZly+/yRDem+SIA0M32yYAljcse2rCY+C5U+NShpZQqJlhxtd4W
         mZ3GgkFAUIWtxqAsbEfnJuR0xMk19prexe+4eX4JbZVBEENYIB5jmCX6mIwhQMwczz23
         7+Y+KT62CsO9w33z0O5RCmpFPRa0LY4HkeALFxeZlhaX03mpw5uze3mrBw2reJOLRlqp
         zq43yb92Hr8Qu3sB6ihKhpRr+Nb0NGX9paRG8ebnZ22RtJpijp0w1RyuIoqrdzhlT4uY
         0TqL1kHKIHM1Rgp0YLtaeqsBh+GrimWs9JUUNsKN8kBFe6MTFM8vrz4aGdx8RFT9YBdd
         kzBg==
X-Forwarded-Encrypted: i=1; AL+hErGBsafPpGhj3J63di+0cvO/vveDAxBvfgCrXkYiFCjTP7iNR0LWb9Yf9sn6wUiI3XONKVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8urFiF0mH5nyVGMe7a9lHXWLs+SsXYMS07xGc/AWlYdlgqHE7
	tglLFkMxzDFFBEbbnjnVMKV6fZHDRtC48Wk5FbzpWtWBo73bWMnyQLZO
X-Gm-Gg: AZFdTZdVfyi8NOlHvn2jXM3VdDlhkKHDP5P9ZgLS+6iEhhKaFmyzsnqnE7tDaATlUIs
	u0Qu0UV7MugpT9FLcgEiV5jxk+wwz40KoYMaT2YefXYgNTwmTsnviDE41MeCebaCindsHHwS7OR
	BSKqo0YSxTp3VGkVdhKnaTsa2wKc6OUDPSXHsn6nJ/QL40kQ98dTaEW1e1JhA4EqWPOZkYUSiMP
	c31YOFMo6hUs8u/PQ1Um0udveBfi//OdbBj5520MXbjbWzYysBDgRggWjpAdXeAlY3zw71vNkoE
	D/RRiu5YEwk65Flf7KG4Dti4EH6FyYp+8SwFENwUu1hWVZxQMh0OxwFJoB3ev3fqTCevCNAw0q7
	yMLYvwaSEzSdwQhvnREwDfJE/CrQrigRyXrEmQqvad14DcO13DAst20WCeAPhNizltrh0ZTV106
	XW+2yP3qNY2GL2Rk0I1u4euOEU1LMkSrw/hQ4rMihIYfkQhb0g04jINliOZicKq2K9ely9KEhDO
	/i/IoG4Kn2iUV0MZQ/uX5td9q/ITrcqxAaJjxDsweVzpnWTjEUQWskqSMoGTKpcgI551OmG1n8w
	+4leBcUJYRW6lUeF5d7dwdRY1Qg52p983fyN/W4zmHssuZ4h/VCgbXrL71P4ulFSdy5UHnKnIN1
	wl0p9JQ7opFK14PuJ2r7w4kmUXKavrUBco3FfN0MPq/fOB6N2qvepMThiy2QTtl6U7w==
X-Received: by 2002:a17:902:ec8e:b0:2e9:57bb:72df with SMTP id d9443c01a7336-2f7659c80fbmr96443185ad.28.1798278525553;
        Sat, 26 Dec 2026 01:48:45 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:44 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: "Paul E . McKenney" <paulmck@kernel.org>
Cc: Davidlohr Bueso <dave@stgolabs.net>,
	Josh Triplett <josh@joshtriplett.org>,
	Joel Fernandes <jfern@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>,
	Puranjay Mohan <puranjay@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	rcu@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v3 06/17] rcutorture: Compare console version counters exactly
Date: Sat, 26 Dec 2026 17:47:54 +0800
Message-ID: <20261226094805.1081268-4-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226091355.1070781-1-kunwu.chan@gmail.com>
References: <20261226091355.1070781-1-kunwu.chan@gmail.com>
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
counter. Reject a missing final version before comparing it with
zero, so a truncated line cannot look like a stall.

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Report BAD SEQ instead of GP HANG when a zero version is followed
    by a truncated version field. Add a regression test.

 .../bin/parse-console-progress-test.sh        | 16 ++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 22 ++++++++++++++++---
 2 files changed, 35 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index d230410764525..0b500b2ae4bfc 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -81,5 +81,21 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+# Adjacent integers across awk's double-precision boundary.
+check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
+check double-adjacent-regression fail 'BAD SEQ' < <(
+	stats 9007199254740993 ''
+	stats 9007199254740992 ''
+)
+check legacy-truncated-version fail 'BAD SEQ' < <(
+	stats 0 ''
+	printf 'srcud-torture: rtc: ffff888012345678 ver: \n'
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
index be1e943ca4d51..22e9a3cdef5cc 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -69,24 +69,40 @@ then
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
+			if (!badseq_invalid && ver ~ /^[0-9]+$/ &&
+			    countcmp(badseqno1, badseqno2) == 0 &&
+			    countcmp(badseqno2, ver) == 0)
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0
