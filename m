Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141968;
	b=jFgiwaqq20AzWEyVzWb9LzEBJ0X2pCI88yhRpDr9KXSQH8w9kytT5JT7oqxKcc+j11Ky
	 QX43Q+/DDy4oIzr8LHGZsl863xRUihU6clvN8rxRi/W675JuYvAsn0J+UmmxUThKRYRBD
	 pUbcVitARpe7v0c7Ijp0FBKjPcBbVX90ypmNIsVyoXq1V6IpSZNtn1tvHCPNMFZepLxTu
	 93qOxnPZBchHdecEk96t5vyi6djpqph8HMXWnrtB55maRg8chENXVJCcoVqRhYKrs10QT
	 fiJ7eIAqQm4C6WueLOUrBk/PYEp1vK2rbnnOqvSVxuUzmR6ZqBaSipTdP1sNcqexLPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OzIpUZn4cyLlFSKnX4ccJHsDerwMA+iGH6e8GIKjVDU=;
	b=V9K17oOFlNx1koBCEABe8B1SKrskzNxFSL5Z4UfhS6lqxcnJBKT2lRihM01VbkPZ5Wja
	 GtmSq1w1l9rI1mAgTDpNmPmdHfjPna/W/LzxSAGQTAhtd3bZ+/5ZGxDoxw4iAs+lMRRW0
	 1ndQOIYdHEXk1LH7+jT2HJFG9NbFwaI/a8DH0/F5Prm3smppGF1+7ORDHgHFr6gFXa/jO
	 5Da1Q0O1uVvLbtnX3rPSLGqDmBgf3oB1ouQjc2ctP+56HkFK++tjqiAAvnt4CxnfYwZeB
	 HaVdPMJDwqy7Lmn7w4bYMxfBWU9snUt9der4jV7IBmAZuUZV6Mi9ui8hoxjfZ00gN+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRf0dbrf;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854AE606B96F
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 854AE606B96F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FRf0dbrf
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38692f62b22so782122eec.0
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141967; x=1796746767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzIpUZn4cyLlFSKnX4ccJHsDerwMA+iGH6e8GIKjVDU=;
        b=FRf0dbrfFQtN8Ln6m5zrUGQTSv6JwSqXRiQIGXopfFyoybd9/lFKxIVdMbZ5QIyGtn
         8o4ki1y/FEmghI9U+OhRoiPjGSIb7cDuwOYJeAsy417a+tBfRVNbVqLaLHxXss8ajBpJ
         f4isHX8iwxwEXFMg0Zsu4f1XPouHkaByx5UxZvYeSt36nXZFnEPpi7TKlneb1OO524Bz
         2ved1lH0SimE9TRCK7JXoPV4dZ2SiWsUeKGiWj2rqZqHoUtnIQJRjviqfaJD3wGbrx30
         U7V8eyOCz91WafanGYPvRatLKBLMPLXCMbi6L1DYjIVX1elUYUWzkM2sf8MyHGJTolNl
         5axg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141967; x=1796746767;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzIpUZn4cyLlFSKnX4ccJHsDerwMA+iGH6e8GIKjVDU=;
        b=b1zV2uNoT/0bknv13AsB4CZyBuraCU7+EmzDJhTesz/6ZTsYV+yHQJboL9q5YMOZzc
         j67k3LgH8nCKDekWS5zeqa9V5odlNVArbJRLkMHP07bOPVMqa54mtfY5/mcILDv8+Ggq
         9LUm2hjaDHZPtB/pLrNDlZIMr63uK8F4GZT1hg3Glj1Ed+xdle3+eCIKGQ9+kTGnCDk3
         VsIN36IKOu6FsdDnLIlEzI/qOqPRBo6AeF/GlDzUwNbwwgEajQJfYJy7keuVDYo1oKed
         sSbmC33hFFJnL2Juda0fNPuSFscgJ6TxCOBJvckTHtXc51DQ11Ze2G61SFdWX8MRPacm
         Sh1w==
X-Forwarded-Encrypted: i=1; AL+hErE8cAnETKBHRwAgqxcNEHP/FuslfWebrAZSSv+PZtdpSi7xmNoYbQGtdi+T67CjPhKqer0=@vger.kernel.org
X-Gm-Message-State: APuU4Z98fXPY9oSd4G+Dhna0OLi3VDjv9wov9g6cptD5rh7EL9+T2Izn
	aun/DXwsMQMkHN9iXz0yYNMBtwG80SG3iOc6ZhthUrQ1CcBD3XLKTQRx
X-Gm-Gg: AZFdTZcvL7q/JLxnL2pTOPiot877ArHVaWg5O+wdzeBtuIf4abZ02b8h/ay7CQz8qLY
	tVHbTGbG0O/R1DRq/2JBXzjQfyrVzD4pVH2CX4nQg4vQuArbSsdClhveymKjbIVmnSy3rzcexc4
	iuulm55jG5MDjeqElbbA0RGsMCGhsrf2KM9aeXOdxXlZb3aUtlBqxjUkZbJN9ROOCknkLJo+QjY
	G9dxD0GvjueVbbDjmN9/V1ef9el65uld9yDm4gc0gTVMt5X5WM9duBKxJZaHeuUfJHV8jhEv2An
	Avm7gyJ48MQt/Bkd4iwLHmBdiQOH7fxrMPzRvYk4Gedj1TO7OsnivZU8krscoxEFsk5IiP3L44l
	0VMt1ZmBEgSPH64jvWAwn5Ad12txIfy4FB3q04jkJHEMHpSs/dcB9NeNSTcbzJlWAGuOOhUyqGu
	Pd7jV1TnBcexkNBJYbRBUdwKVhM2jN4NNd8kVxoasSeYyVJKxgMmRaTjf94zGN8Al5cACPz2eg1
	j+vjdyMZchMjqAlF6eGsgRcDHqIymgvSb5tP8UiMpGq34olp2+gNz0/HoLL6Mfq+0zlmh17vG9g
	pLFQ1l619k1nsVmoDw5jIdVZBpk3P9YeVb+xf6wMHPdjYY2OhiybD/Z2Yie70V/IBqNwQvknDhN
	3iJ2Vxjo=
X-Received: by 2002:a05:7300:d0af:b0:386:a3fe:4503 with SMTP id 5a478bee46e88-386a3fe46b5mr29147200eec.41.1796141965956;
        Tue, 01 Dec 2026 08:19:25 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:25 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	rcu@vger.kernel.org
Cc: dwmw2@infradead.org,
	jiangshanlai@gmail.com,
	josh@joshtriplett.org,
	work@onurozkan.dev,
	rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	dave@stgolabs.net,
	jfern@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	boqun@kernel.org,
	urezki@gmail.com,
	qiang.zhang@linux.dev,
	puranjay@kernel.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH 07/17] rcutorture: Recognize completed writer waits in console logs
Date: Wed,  2 Dec 2026 00:18:05 +0800
Message-ID: <20261201161815.1637481-8-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201161815.1637481-1-kunwu.chan@gmail.com>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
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

A slow expedited wait can span multiple statistics intervals
without advancing ver. Treat changes in wgps as writer progress
when ver stays constant.

Keep support for ver-only logs and test malformed wgps fields and
counter wrap.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../bin/parse-console-progress-test.sh        | 40 +++++++++++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 29 ++++++++++++--
 2 files changed, 66 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index b9603ce04fce..a01d9e6ad94b 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -68,6 +68,29 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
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
+check burst-initial-stall fail 'BAD SEQ|GP HANG' < <(stats 0 'wgps: 0'; stats 1 'wgps: 1')
+check burst-regression fail 'BAD SEQ' < <(stats 107 'wgps: 840'; stats 106 'wgps: 845')
+check burst-nonnumeric-version fail 'BAD SEQ' < <(stats 106 'wgps: 840'; stats broken 'wgps: 845')
+check other-flavor-progress pass < <(stats 106 'wgps: 0'; stats 107 'wgps: 0')
+check unsigned-wrap pass < <(stats 106 'wgps: 18446744073709551615'; stats 106 'wgps: 0')
+check unsigned-adjacent pass < <(
+	stats 106 'wgps: 18446744073709551614'
+	stats 106 'wgps: 18446744073709551615'
+)
+check counter-decrease pass < <(stats 106 'wgps: 845'; stats 106 'wgps: 5')
 check double-adjacent-progress pass < <(stats 9007199254740992 ''; stats 9007199254740993 '')
 check double-adjacent-regression fail 'BAD SEQ' < <(
 	stats 9007199254740993 ''
@@ -78,6 +101,23 @@ check large-version-regression fail 'BAD SEQ' < <(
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
index d63fa43864ad..9b08a56a4977 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -82,26 +82,49 @@ then
 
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
+		# A change in wgps also counts, even on wrap.
 		vcmp = countcmp($1, ver);
-		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp <= 0)) {
+		if (!badseq && ($1 !~ /^[0-9]+$/ || vcmp < 0 ||
+		    (vcmp == 0 && (!has_wgps || countcmp(newwgps, wgps) == 0)))) {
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
 			if (!badseq_invalid && countcmp(badseqno1, badseqno2) == 0 &&
-			    countcmp(badseqno2, ver) == 0)
+			    countcmp(badseqno2, ver) == 0 &&
+			    (!badseq_has_wgps || countcmp(badseq_wgps, wgps) == 0))
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0

