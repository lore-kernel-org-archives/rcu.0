Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997448;
	b=lK6zJF+caAEA7+ReI/EpSAsZyyqdCQpWkVyMogwODWpSMDxpt/tAZ853OBbLKOTmSHrt
	 NdGCzy4kD3VQpzCTnhS9T34popbHAm0vjAN6dSW4exZ5SaYI+M9n0O5j3VDcURFh04NRw
	 x+mzcIZ9MeyCJJyzy77UUvj4PoacALw8jkKUUmzy6WvkL7VHy8cgbPLRqYRIp1yXmvnpG
	 ENgNywos6sa+0urtbqmqub9BsSdsq2msztXoKimJgWY6jcBeKUHUQuKCZeiMY6sE5LO+S
	 DKAoDJJKnmNyKAeNKwjsrkdKuK416oUk17dL7sMU578U2u3MJkFz4+zKU1G824ifGNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pmm5yt9Hclp737jCucdX/Td6iLcVTcAjr1GUxrVVPbs=;
	b=1nDGkPfgqYSbXZ8isCBKyl56/2yiby58GaFyKRWsmQRqHrmNXoILADijsfO+nwoDaEeL
	 3wCQLUDeWKrEya9T/MVJMcHKXJSkgHD8OHWqeP8r1ze+9SObuEeZdkho5Bpj1TxYK1eao
	 oTkfEmgxiCWsSi6UM0JMJjCbh0m2QLyn0I1/6mSFMXPqSxM1Aql0Bq9xX7GWcUklxsQ5J
	 UxlkJ5o9d29iv6nnm2WaHsAnQgo1U7ndOAOeAAp3uqpJcaUbbQ0DXDvUxmwwlLFKZaPwz
	 sb4IoAtgzTMlg9cnl9gnXmVHJsfeKNjLeIP2mmoT/hbJY4CKpxMIwIzXrP2fLWN/yuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfPZWaVF;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BDE606A31D
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28BDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cfPZWaVF
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3874cf7625cso943913eec.0
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997447; x=1797602247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pmm5yt9Hclp737jCucdX/Td6iLcVTcAjr1GUxrVVPbs=;
        b=cfPZWaVFzKVTMXRE521hgvWi94X5qlTcALfnip4T2Fs6NebTJFxhudzK4oZDOf6xKr
         Jn7EwVvS4hNGMHM5t7MIaOao/SEKPX4hQVil4xKDtk776YqzhN3BV87y5rma52toA3M6
         6teMXQlfCE7cZpHCR641+ezy7LUIBxjx3PC1BkVbBfDKCM6wASL4diOoP7B2wGVOfV/S
         26S4eJavGLW0XjPQH/k6rJR3iw9V2RnL/AoA5LJ3+EI1bSHwV+T6ttZKsHnyI+rXL87S
         JDdLV6Vubgif8hqW6jWdHfbmx6fqjeCKGb4dr0JOj/J7A3qnMqOA7fZVzLBppQqt296v
         inqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997447; x=1797602247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Pmm5yt9Hclp737jCucdX/Td6iLcVTcAjr1GUxrVVPbs=;
        b=timJchZb2WOd4uonNAKYM/CWY1wXUVaEQxaxKOKIrta2YZSSFjYOckt2iVCElzpIVt
         5vkcMVx7gRG2hKxdfIbjRUc9R9KOqW1GZTw88xWB15AlNoeS+UB8x9k3PjzkMgu+dEet
         Va24+0EK1pSm/d76XtsEUwkqkY17j7f4cNBKY3Wncy5+huYBftilFYQlheC2uUMJuuM4
         NneSL9FtR1d9jIPv8vbJ7BGQ54qoLslxxFBqkfOE8U6jrAGZK2I+wcPoQWuLapIEQjME
         enhkKWqx3V2FRnItLJ/1ZP/i6kqaaBdIFH4IMRKZpZv+d5nQgUz9TwMf15NGqJHk4FpF
         pNFQ==
X-Forwarded-Encrypted: i=1; AL+hErHVie+o1fNOqTxvcI/6oHtN3YQfdlP2Jr5Cj8Gk6DBCvFgU8TWKeMK/Mp/6mwZ19+zm6OY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdk371CQyZzsZ8MpJ99YpFP4jc0ZDoz1USSDgGO7UmT5kLiFa8
	V9BC2g6tZFIRlpeuKiKV3qnUpdN7oZ+VbJDJW7PerwBf+PKTfA0DfmdE
X-Gm-Gg: AZFdTZcd2Y6BJCFl4HdnDpwuBB4DNnI4DcsKre1oCSNUiVYkpa3giN3RkX3wvPO/6VU
	QY8o8Q0NNYhZswwgvzq9e0N5rH/dF28QPytjKoeD3RFiIEUyW+Y18a0NxRecwNqrh19Bg1pg33i
	BlBOa7PYOfM9uVNPiOtK5e5iLrlWvaJaXIGoTBNipCjEIpcxeW6oMis9qNcrFjTG2D3UUuBnvVn
	hSLObcQUZGAfmENM1uRlsLGwRKIqq9fwqFLVwEaSxAim0lPF8jxFV88djp79+qOKveAHINO6Ka5
	y8/JS4YGV61ZtnRrewQjSqov3maApmCom++aLvpew0qJYk+2JFJjjhPsfKS1jTAn2MN2Rekz6b8
	9YjoFbjcuT2i/jSNZEke4jRhBgzTuwoZifMndBDikSUwUa61zyUUkES5d6sT0C1wZOOWvF3Taf4
	SATklxuu9IZDKceqCsolDOs5Y11Xeab21RJaJDpzTFvHOWwIIed7Y+xRQFBmig/EL0Z5/xVkwQE
	7d5n8WVtgEsWgGZKKJ3vDzEpoUPN1GPLcilkjIru84vQwY3ZP2Ha9Ssu8hvIZtbbXRLl3JK26ey
	B4CIf1aRyUzAdK6s4bOh25tj4GOZaZRN9mp9cLKNJZcnCPzF9bw4VddX7YwKf3R3xXzcUV783cz
	dB5iMKuZbpPe4es0D8WDG0HK7K77LgcymQOU4N1eEop0=
X-Received: by 2002:a05:7300:6c2b:b0:387:4c40:b799 with SMTP id 5a478bee46e88-389e369a156mr2416092eec.39.1796997447127;
        Fri, 11 Dec 2026 05:57:27 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:26 -0800 (PST)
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
Subject: [PATCH v2 07/17] rcutorture: Recognize completed writer waits in console logs
Date: Fri, 11 Dec 2026 21:56:20 +0800
Message-ID: <20261211135630.1294602-8-kunwu.chan@gmail.com>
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
index cd429bb47b5b4..a776c826ec5aa 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -78,6 +78,35 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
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
@@ -89,6 +118,23 @@ check large-version-regression fail 'BAD SEQ' < <(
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
index d63fa43864ad4..a6f1625a59961 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console.sh
@@ -82,26 +82,51 @@ then
 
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
 			if (!badseq_invalid && countcmp(badseqno1, badseqno2) == 0 &&
-			    countcmp(badseqno2, ver) == 0)
+			    countcmp(badseqno2, ver) == 0 &&
+			    (!badseq_has_wgps || countcmp(badseq_wgps, wgps) == 0))
 				print "GP HANG at " ver " torture stat " badseqnr;
 			else
 				print "BAD SEQ " badseqno1 ":" badseqno2 " last:" ver " version " badseqnr;
-- 
2.43.0

