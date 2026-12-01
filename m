Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141961;
	b=2qkvop+/FrHhn7DwqRxIMTlmos+Y60rxIjdqfpgF5enIgQKd5bJ39vVjTrd0QYqtv+bC
	 EkgQtwhPjK+zFMkeDKlb0rSmCaWDAGB4hRRjCVyeTLPFiY6Lu9OFMb4hGuf7E5xllimCm
	 5rAMuCpG6kyjAktGnp0Z9EAHYE5p6QGUGMSzLRGQorEypekhw4ZFH80Gy//MhKP1X3n7W
	 xvJb+2lfBH3n0MWx14EkmF06aadFjEWEcWa1a/ifIl47+Ptu5sV88qK6wP2Zggm22M4md
	 2bxDVsttjfCvUnbVT1pFmv9XxoyRjHKVQiO3r+axaAaghbyoIhFOy5aYypytqCPHhPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gWsiQ1yhrvT2COBtR5fiTdAPJun6bTU0uqVrrRekva4=;
	b=ZSvNJyi8GGiFVvsBY6iiFeI6qbSH1hX5shtqsc4Rziz/k8Sm8VkZEJzYoSiahwwd9ROp
	 wO7Gq+OEu7J1IRVJBWGfrpaqO2RJRvt78cZl/kOxdzoSRmJR0dLOaVVLGMNbyEZGAmAi/
	 YnDIkO6svygCLvICGTZbZ/EqaoGE4Klsaitji2tlFH31/Qmv0Q/hDIk1gD9w42MTKObog
	 H9RYbw9gFdwWFADAZRY7mp8GrQFpgtuMZ9fbx7QvaTiw99fOZXW++kyHFQib7e1hYNbNa
	 I7R9maqH7Cz9pfIWtauCwhID6mTdPZHiTZC4EsB4YK+/AiJ3BSZeHeDmjwQ5PTU4Jbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaHxO0Fd;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 933CA606A322
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 933CA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CaHxO0Fd
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so1301977eec.0
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141960; x=1796746760; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gWsiQ1yhrvT2COBtR5fiTdAPJun6bTU0uqVrrRekva4=;
        b=CaHxO0Fd80Qpi0Yk22t5D1szOPtb5Bl2KW5gMuMqTuseMJ1No+CuTjzoOUW8Ypo+Cd
         gQHOAQwFXreLRVkEB8jqqC2+ODSwNSqRq/A6/iu4Lli3p/b7I4Um2E6mkOq3mBGQP2aj
         WQeV+k8ZxLodvikeDSYP72MNLGWQaZqqBblnhEjJ5/Qpzj4TC+hPCoQBeQNpVskFXNYy
         UVuTXlzYUfySZgQx33nl6rD2bEDdqPaEn48NYkGnWHJw5EsJ8BfMh+tzYqAL2/Sy33eR
         CtLMAijCjP611c7qvFr8WDXiVdaSqBkgEBKzafZy6RsGXobHGsDmg8aNVXikSeF0zjMV
         JhZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141960; x=1796746760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gWsiQ1yhrvT2COBtR5fiTdAPJun6bTU0uqVrrRekva4=;
        b=GpX4WMsVPOkg7SBE+h2EzMQC0XoEZCjtQpubT+rPtRzjRplAVEVo5figB1ZvwP/M/j
         XiMF0wS9j6/1dhZGpNZowKxLipvv65Vpp+BwRLcsMPkPPEyyI4ieL7VXGi9oPVwX8i61
         5UfyB5wXflo9odT4KnvNMOwfXOE+z4KJqFN6291czDDqAkItl7ZgR9p0wqBfILMM0Jyi
         xeu1hI38d8UahgSYUBDUxmV0lFMxO1g/qYt+H1XmO2aM5vaSDz2qqRQxvsoyoXkkqZ0m
         Cux1yVUI3bxiAvuSs/Xu8mkvEWdqZ9PMjuvIMhjTVNsZgoVVyhgiuf5cPvmw6ZkLf+nZ
         Jf8Q==
X-Forwarded-Encrypted: i=1; AL+hErEkJG4oi31j3NcNLt9vqPJ8Wnq2XqUqKfqVgULctIhKUkrMNBwGKxOX3g3jM/4klORT85w=@vger.kernel.org
X-Gm-Message-State: APuU4Z+b6Buin5hgaor3RgC+MSVJCWKYrYz28SFt2XoscX9psEPZcuXA
	B6lfxa6oHb+kzG4TXq1se5RXtmAZc74+FLbCiWAgYVbQNbJ7p2oA31dj
X-Gm-Gg: AZFdTZe7ThUm7ubN2oNq2ElQhVcneL/o3xS62WiF+ymMEgYIewgK5aOq3+G/qgzC9vK
	Ec6q7dhLyOoaWjYIpR3NQcEom1iWodZ+uF7ZWhTvOkxjOUQI57nmaVr327isehtecK4B/eCGTPN
	KOHPegbfNW7BABNYm9KIlYIAdWaJt1ReASwzwrB/DGgmy2f0NxSRW+CnAhDPKjguIvVZolzz8Uy
	tq6q/a+U4RWdhQZiUTVYTdPz1Z3Brcw1QlTujqVLdrqhThM8v59KyOjWyp1+xiHHxQIV8a+SxLU
	oaiMBojrVSXqTeVOiypqRut9myjpzmtxcP1uiNHZm/GSwxmjARuzUsAJfIDzSvRoy+4D6q9j1PZ
	d0wotzX+ocuBu5bOHWgOnu5bNyW4edjSFTs25dNAdqhGb+tzzPRLz/0L+9GUieej56HJ/OVwRh5
	gbwKaeeN3s76rzRbaRpcuksLcJ3Cmb6tLXu9uqzKyC2UwjE4z/+LVaeFE3zqFHfDaAUEHPmj7PL
	g5w+AdZHjCAPr74Upb6BfRJhQ06msU5WOfN9tTytCCGce7wPqZ1Ic2/RG/cEA5Hdf/7CjnBYCet
	TPvqu4CFHHtv51xXM/XQyupu8s16N6vHYdUCo79sQ9QooUZS/8NTjLjFFCzUoqPvv+pSeZcFnME
	PhOPBWh4=
X-Received: by 2002:a05:7301:618f:20b0:386:ad3b:a48a with SMTP id 5a478bee46e88-386ad3ba7cfmr29001079eec.5.1796141959197;
        Tue, 01 Dec 2026 08:19:19 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:18 -0800 (PST)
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
Subject: [PATCH 06/17] rcutorture: Compare console version counters exactly
Date: Wed,  2 Dec 2026 00:18:04 +0800
Message-ID: <20261201161815.1637481-7-kunwu.chan@gmail.com>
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

Compare unsigned decimal counters as strings so awk can distinguish
adjacent 64-bit version numbers. Test progress and regression at the
double-precision boundary, digit-count growth and a decreasing
counter.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../bin/parse-console-progress-test.sh        | 11 ++++++++++
 .../selftests/rcutorture/bin/parse-console.sh | 21 ++++++++++++++++---
 2 files changed, 29 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
index bc51b598291c..b9603ce04fce 100755
--- a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -68,5 +68,16 @@ check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
 check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
 check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
 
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
index be1e943ca4d5..d63fa43864ad 100755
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

