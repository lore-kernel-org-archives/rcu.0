Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278533;
	b=Oi68EXMVjrz2yuPYtQvraetRdIcqqjcfXbqfnZ/YudiTQktGNhmbXbYFO6meMDYESfUl
	 F29+OZrohat3osMWgMMBICBGaYWDgj9l6aCgGZpaT07tI44HjVvTM7e/hwWizg03k3fAO
	 cbrHDmPCPtalBlWMp/JRaTQgyQx639i/68Eq4higLeTN/Oy8gIUWVcXxGsV/uii1bpG1n
	 Je/nYGYJdgkYzEhaWNqDECBi5qWDOt8HYmgSU0Ahej+6CRAxX0nq4FilBCsV3bdDzJnxI
	 li/pm358BYFxm2irD6l1Ic9Bm/LbMviDx+1rQ0y22s+yuU6VqyXDnbxIv9d1MO+l1CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4v1h57EbzY9moU5KkQcsl7DYbUrts67XqkXYxav+/po=;
	b=vtBR7yOzBzeb/03fEdhn+AvlST6JDtkzwuaJPfPWL691y1A7IZXG35AWl+jJQrlAHC1y
	 BJFeUesxvO16ChlXucxJPdNmgljjLQyqqgVSZxrMWBp4hbBuDbzwHfsJ8KqleU2mwNx10
	 7xVnNurWHWUj7WBNNRQimngbBcKzyBtQNMIk1/h4x9/s2Ej7kPI8HW5uxgeA7lc9eO79w
	 qUkPuLNK6lfF0p1u+G2VnBYdiHXugzvs6X+NQhejo/RHiOX1+F3+pVbbYwBkgt0ayrr2K
	 AYfoVkijGCVAhgsWWIGjwXwYkjZqcXiCF54r4RxvIrCErvk1uQGiJYlJI0CrZIZi4oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY1U1+6F;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966BA606A320
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 966BA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY1U1+6F
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f1d18fbb98so27020245ad.3
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278532; x=1798883332; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4v1h57EbzY9moU5KkQcsl7DYbUrts67XqkXYxav+/po=;
        b=eY1U1+6FKhtUJNrU1xgaO6gd26k9lziBsjm/RatwAaGem90CmH4R+fi6gBkCU+tnqc
         NUN7FaYnoXfmHsKBp/pjLhyp7/GE4i1w9Rm3LW1kgJrIHpMXIAMhrNOgsgx+B8JyatfC
         +dBl0zkWTKRVcnBiEtjglg/0wDcba6gmQaB/lEfbLYRKacC/7qblru45EuaBI435lSfd
         zN7c75Qha5Fokx0uspVGIgJiug0sz62NYvZ7JvqdhLWIsOJXjlx6/buMDZ66xH3JeC2B
         7RU72t/M5Y90wn9d3AneACxpeLYMr86itkQSO1QyumqOAMrj5Z877B6/EysW1UMLl0OO
         hgsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278532; x=1798883332;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4v1h57EbzY9moU5KkQcsl7DYbUrts67XqkXYxav+/po=;
        b=eXudEPFLgWa7QSvEc8f0ujRvCZuPl2PU0QzFnIJK6x/PhTGOk9+M3vKp5S217AZb2c
         Bi3dy1C6K8Iyxihz3KCtFrWP8ecZ0UlnkCZqQdBCC9XJpUXazr8jAwKNXfk8celD0XMO
         llAlLRxudjCHMlcGhMybJ1u8AD75Htj/mQSg0Irn0YSO5c5L++isPtuHpLiIPxChCdHY
         yancI7keRFZ72eRObY+oI0KUmTbMT/rwCjj9+BPMUB56rTLVSQ+O14AI2YqSwAj7pBds
         W6c2xTB4XbVmk61ICIzLvvpER8hle8/2ay1xKeSw8DIOO6mnYbB9RrR6xoGZgNfwJHq6
         iAVQ==
X-Forwarded-Encrypted: i=1; AL+hErFNmSYdN8/oZQNVPmGbjypfsTs91PK0BY6X0ivMkuwQR1Tm5Y9T+MouVJ80TOXxxS6CIdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqHwkkoPDN11Wy9ELUCxjjZrIB/0G8YtZyvQrEjo0qodrv0BDZ
	EEzZ7kv4jiLXbvWCJifUZ2E3o0vYxIlzU8ls/I18an0Lj+oI8VPNPlUo
X-Gm-Gg: AZFdTZdVcVvXi4qhOwGPn6smnc5vmUv1+4E/PIiX5ivFPj4qLKNemlHdAIXWguf+LXM
	GX37K3zV7JYf/iCzao0G/aWg5XqdmyNd8vLR+BHZ1B+HPM14Nzkk+USI+6sjVN8sbpGVNrN/ryj
	zmqCJxnJKboBrzdxX2UyGEttcmpzHHsyNDRASKOZjs2WPeeIZi/lMNngA36w5L75IuYsIFKucl+
	IC2Z9l338E6co2cx2P+GJ8pbGi3QcojsV7g8lkagVdez0Dp1IQlJzU4LLtOOGqI2Gceau94OsHL
	4voYqywtXhdSG8CFb/nqC5FcN9Yc1Ffpckn4OqWW0L9wiLtu3GtSIbIrThsri1CxoAHJn3aVEKe
	dBuz1OOPCpZNTHfYdQ8JkCHxrx+BtX7KNewdxftGzxtreTgoFrqJutXuXN1INGUmNpoViAqjmvl
	m6tSybq0RHaG8q93RLyruEY/nFTP3vzSbxI18ydDcKBlss7WHZ9d63IfjZhpy/xAoSnad7LFpBH
	X5igBtIl8dPjvf/9kz3qa4cRktwGd2v37iF45Pdc77OQbjJfG6JOghlZom0evmMcjd+4QIY7tUU
	TAmx+GoYCi5F7u3ock9hND8D7Z1MrkdZ6OaHPpmRvGSEnOvPMEbwIbDLHISzHBcKwWljLDT//Rv
	AxzVTTSdlugZcP4H/W6bZkjF6R/bVS8xcpPP9wsay6HXXqHAQEBRJftFvLHPS1ehk
X-Received: by 2002:a17:902:e944:b0:2f0:3b8b:9145 with SMTP id d9443c01a7336-2f7721618e0mr120923885ad.55.1798278531931;
        Sat, 26 Dec 2026 01:48:51 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:51 -0800 (PST)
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
Subject: [PATCH v3 07/17] rcutorture: Recognize completed writer waits in console logs
Date: Sat, 26 Dec 2026 17:47:55 +0800
Message-ID: <20261226094805.1081268-5-kunwu.chan@gmail.com>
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

A burst of expedited waits can span multiple statistics intervals.
The writer increments ver at the end of the iteration, while wgps
can advance as individual waits finish. Count a change in wgps as
progress when ver stays constant.

Use the first wgps sample as a baseline. The writer can publish its
first object while both counters are still zero, which must not be
compared with a synthetic zero sample. Keep the ver-only checks and
test startup progress, stalls, malformed fields and counter wrap.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2:
  - Use the first wgps sample as the baseline. Add startup progress and
    stall tests.
  - Drop Paul's v1 Tested-by and Reviewed-by tags because the startup
    progress check changed

 .../bin/parse-console-progress-test.sh        | 46 +++++++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 31 +++++++++++--
 2 files changed, 74 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index 0b500b2ae4bfc..09e1187933c19 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -81,6 +81,35 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
+# Constant version with wait progress.
+check burst-progress pass < <(stats 106 'wgps: 840' 73.381162; stats 106 'wgps: 845' 78.506285)
+check first-burst-progress pass < <(stats 0 'wgps: 1'; stats 0 'wgps: 2')
+check serial-crlf pass < <(
+	stats 106 'wgps: 840' | sed 's/$/\r/'
+	stats 106 'wgps: 845' | sed 's/$/\r/'
+)
+check burst-stall fail 'GP HANG' < <(stats 106 'wgps: 840'; stats 106 'wgps: 840')
+check burst-stall-then-recovery fail 'BAD SEQ' < <(
+	stats 106 'wgps: 840'
+	stats 106 'wgps: 840'
+	stats 106 'wgps: 845'
+)
+check burst-initial-progress pass < <(stats 0 'wgps: 0'; stats 1 'wgps: 0')
+check burst-initial-wait-progress pass < <(stats 0 'wgps: 0'; stats 0 'wgps: 1')
+check burst-initial-stall fail 'GP HANG at 0 torture stat 2' < <(
+	stats 0 'wgps: 0'
+	stats 0 'wgps: 0'
+)
+check burst-malformed-initial-version fail 'BAD SEQ' < <(stats broken 'wgps: 0'; stats 1 'wgps: 0')
+check burst-regression fail 'BAD SEQ' < <(stats 107 'wgps: 840'; stats 106 'wgps: 845')
+check burst-nonnumeric-version fail 'BAD SEQ' < <(stats 106 'wgps: 840'; stats broken 'wgps: 845')
+check other-flavor-progress pass < <(stats 106 'wgps: 0'; stats 107 'wgps: 0')
+check unsigned-wrap pass < <(stats 106 'wgps: 18446744073709551615'; stats 106 'wgps: 0')
+check unsigned-adjacent pass < <(
+	stats 106 'wgps: 18446744073709551614'
+	stats 106 'wgps: 18446744073709551615'
+)
+check counter-decrease pass < <(stats 106 'wgps: 845'; stats 106 'wgps: 5')
 # Adjacent integers across awk's double-precision boundary.
 check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
 check double-adjacent-regression fail 'BAD SEQ' < <(
@@ -96,6 +125,23 @@ check large-version-regression fail 'BAD SEQ' < <(
 	stats 18446744073709551615 'wgps: 1'
 	stats 18446744073709551614 'wgps: 2'
 )
+check padded-stall fail 'GP HANG' < <(stats 106 'wgps: 007'; stats 106 'wgps: 7')
+
+check missing-first-field fail 'BAD WGPS' < <(stats 106 ''; stats 107 'wgps: 845')
+check missing-later-field fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 '')
+check missing-first-value fail 'BAD WGPS' < <(stats 106 'wgps:'; stats 107 'wgps: 845')
+check missing-later-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps:')
+check malformed-first-value fail 'BAD WGPS' < <(stats 106 'wgps: broken'; stats 107 'wgps: 845')
+check malformed-later-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: broken')
+check negative-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: -1')
+check decimal-value fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: 845.5')
+check compact-field fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps:845')
+check duplicate-field fail 'BAD WGPS' < <(stats 106 'wgps: 840'; stats 107 'wgps: 845 wgps: 846')
+check writer-stall-diagnostic fail 'Writer stall state' < <(
+	stats 106 'wgps: 840'
+	stats 106 'wgps: 845'
+	printf '??? Writer stall state RTWS_EXP_SYNC(4)\n'
+)
 
 echo "1..$nchecks"
 test "$nfailed" -eq 0
diff --git a/tools/testing/selftests/rcutorture/bin/parse-console.sh b/tools/testing/selftests/rcutorture/bin/parse-console.sh
index 22e9a3cdef5cc..d7912c5319631 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -82,27 +82,52 @@ then
 
 	BEGIN	{
 		ver = 0;
+		wgps = 0;
 		badseq = 0;
 		}
 
 		{
 		sub(/\r$/, "");
+		nwgps = 0;
+		wgps_bad = 0;
+		for (i = 2; i <= NF; i++) {
+			if ($i ~ /^wgps:/) {
+				nwgps++;
+				newwgps = $(i + 1);
+				if ($i != "wgps:" || newwgps !~ /^[0-9]+$/)
+					wgps_bad = 1;
+			}
+		}
+		if (NR == 1)
+			has_wgps = nwgps != 0;
+		if (!badwgps && (wgps_bad || nwgps > 1 || has_wgps != (nwgps != 0)))
+			badwgps = NR;
+		# The first wgps sample establishes a baseline.
+		# A change in wgps also counts, even on wrap.
 		vcmp = countcmp($1, ver);
-		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp < 0 ||
+		    (vcmp == 0 && (!has_wgps ||
+		     (NR > 1 && countcmp(newwgps, wgps) == 0))))) {
 			badseqno1 = ver;
 			badseqno2 = $1;
 			badseqnr = NR;
+			badseq_wgps = newwgps;
+			badseq_has_wgps = has_wgps;
 			badseq_invalid = $1 !~ /^[0-9]+$/;
 			badseq = 1;
 		}
 		ver = $1;
+		wgps = newwgps;
 		}
 
 	END	{
-		if (badseq) {
+		if (badwgps) {
+			print "BAD WGPS torture stat " badwgps;
+		} else if (badseq) {
 			if (!badseq_invalid && ver ~ /^[0-9]+$/ &&
 			    countcmp(badseqno1, badseqno2) == 0 &&
-			    countcmp(badseqno2, ver) == 0)
+			    countcmp(badseqno2, ver) == 0 &&
+			    (!badseq_has_wgps || countcmp(badseq_wgps, wgps) == 0))
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0
