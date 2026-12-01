Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142023;
	b=zy2Ot//KZOJsktdi2xqLsj0B9clehDe4IPVoYjCuToGC8XU2nbwQrQferbmHJRv+c+NA
	 XEDDokz0Q/3J3Y4qSmCkrIQxz6QTnnvz9PjJAtwQHqgHq4PkSax2Yzo9s63vuR9qRmgpw
	 g2/DfNRGk/IFyES3KLkd7F9VUKpCDPgsgqugWtc0hIEvpiUZvDDVjEHDnjQuQIdCKt1Gi
	 u3l+SxZahbNahi8OzGHXijpc1T1tHzNXo+0rdxSijpQevJXkNvTiTdDjP0BiHnwxamhrS
	 UelaOmWs8Sg+Xumq/sF2Gf4AGmGL13+EduNXrTaZUVkL7a7ugA8s9Ra/UCo8s7cAgPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CzeOG8GiLKxECOjubtPnr8DGNCLNBbzWYMgsUScTYFI=;
	b=t/vn8au9y7t+GF++Cs497QHSRylEBc/Nmv7LBT6Z+mvHmGh/Bm0NnJsiYOYQJRxbTI5p
	 YZdIWrZNXSno6RRC9ZJRt2ZNVH/WWr/xKv7j/P/NmryCuhfW9BflqlUM466cgJn1XPD0b
	 3Cl1OoEcgPRUDTtr+v696z/RcTOr6w6vndI1N0uD+/khjAIeDbMH3O0U2gxQWyQquX4qe
	 bw1nfDvVzR6mqkZ3qHT5HE4mTu2z8nKhN0DRtYQGApzHC4iesp1PWSYJIL+7TmkPoMCKt
	 Empv6j8WTCIWM7xE9CEYtS/mJPogC26VUkRAOvwyUPjgOlEwa2gQyC48jqMxHAEhAKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp8Y4KLt;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89C760A5BDE
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89C760A5BDE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gp8Y4KLt
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so20686010eec.1
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142022; x=1796746822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CzeOG8GiLKxECOjubtPnr8DGNCLNBbzWYMgsUScTYFI=;
        b=Gp8Y4KLtOnxEV9Rh4MGATYcdE3zC73u8vNtIDPXiA4uam7IPz43jdZl1SOcIIIeVxH
         BiI48eBQ8n/NCv1mT1rIjj+bKK9IqppYjAy4R1ras46t1keUaTMpS1j90BQso11A5jh6
         bk/sv3zZRZZQh/n2r6QM2SDpoMV8F44fpVuviuoaL5CpLxvp5rxcf7MBGlJTfwYQBMIL
         ktNtBWQmFOWc5BPk4cjRbx8qE5ESbwIsoQ/TvguwU8Tz0Wkkj3yhUq8uY90e7Kv9Z2Dq
         Q4b+Ou7Djrd7BLJZ/1t9vpwHeRoV2iDv3a73nEwLoG9WqMZembW4XYoEcAaw8LiFidKI
         ocmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142022; x=1796746822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CzeOG8GiLKxECOjubtPnr8DGNCLNBbzWYMgsUScTYFI=;
        b=M29T1fOsuleIrg+Uqz+5TjKJTtdIMdzH4n0suXFcfmZgTxxTwgvbQL84T05U6gWoPZ
         kb6qfWtagUb+9dIWOWJIeXvo+ElUsTPqDbYFizjF6kIGHsoHjrW8jP66KbPrjGsYEU7h
         PrwVrw6D7ws1iN+bOFoGRY25vUoeCfuyTREtZr8uI4YdI5t4SX0bZycW5uV3iWwEyXRM
         Yn0cGUdi/iCJ8gOgbrQhLHgVcnODsalJ6d7mGmg4QiTGQkMdWNh7Btv3rDrUFdumGbaH
         6t/v+B8iHBzQyu/RyQTBIQEBFd0/2lJmPa0hNR0Cm+Kygg9otTKVOUqzoBZioG1DQ9Q2
         LkGQ==
X-Forwarded-Encrypted: i=1; AL+hErHL4AM8wBGbYQ5Dw59QO7HW9i5ElsCUZSj4eB6fN6UJJSfja3AY6MtwiTNRedQKJBqV+24=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O8Wq2/hw9LF3a3hMJ0+7opcBS5iDO2TRoGgEGrwWY04vV/JFO
	5HX0W6prnrymShqvrx+SF3NRxpbLQ0fUvliexkkmBz09iFa6kMA9PYau
X-Gm-Gg: AZFdTZdxC6/vxVenoEGO+cRfJgaaYIvZ0k4la+FZIwh77EToeKGmPf7PpjCW9uiQheC
	L+GK9dhCIKayBPx9iKwGHR6TsYJ3VpjjR331XxtryqcuoMu6AX513wBHpSIBAB7fgCDvtdIQGVA
	Kyr+NEgehjVtLPMIZkWccldKSQUm9nDiArVqceNvRpt3L7TsS6uGIvHoRZwsufTuZ7Hq/xk8nQD
	QiDQRFqA0jTHYmx8KJWiLhbYb56u2sY1hoBtr+qehX+tN8X17uA2SCpyTsVFAMcK1L750TCGJDg
	BjhwyVWkrIJDs/dAOHLHqzSUnQiWS4+75dECPnhv20j8zKHtCXBWUfL9yAvLpKxZ/ftt7kh0Zfq
	iQEM4Vxn+/SlJAMFPF9niOSo5oDafl78yhtOSMD2ZX+GP3b+ZK1Ho5C+WRjjCoUjiQ1FbmOlclZ
	DrAYs6wsgDJR9T+SsFEOWVQb++Z7UGsX85LKVFiBzGgNKpltqWYkImGk5KfQWhdFEKnqAobPP8A
	SiKIp2+FVcAB7CHgLMMIqgsCzdPhJHLzpIhFYCXSSAnLOg50AQCLY3BBIXWIU/ATMuV8KJwlCJC
	lm1NNq60NLFuMp6HZ/zEVz6/GkH0lcoQGsby4OT7H1n9tCf+btW6CQCnLTNSCETPuZvNTGIpDTt
	ZpRkLYLI=
X-Received: by 2002:a05:693c:62d4:b0:386:ad86:21a9 with SMTP id 5a478bee46e88-386ad862c8emr26373790eec.13.1796142021371;
        Tue, 01 Dec 2026 08:20:21 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:20 -0800 (PST)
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
Subject: [PATCH 15/17] rcutorture: Test NMI console-log boundaries
Date: Wed,  2 Dec 2026 00:18:13 +0800
Message-ID: <20261201161815.1637481-16-kunwu.chan@gmail.com>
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

Verify that the checker requires one complete NMI coverage summary
before the matching successful test result.  Reject logs that report
dropped printk records or duplicate test results.  Accept a split
periodic histogram when the final summary and result are intact.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 2a37d9a25747..c674ed2c4eaf 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -114,6 +114,57 @@ srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 ca
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check duplicate-test-result 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+srcud-torture:--- End of test: SUCCESS
+EOF
+check incomplete-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check failed-run 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: FAILURE
+EOF
+check missing-final-summary 1 both <<'EOF'
+srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 2 nmi-reads: 3
+srcud-torture: NMI Reader Pipe: 2 1 0 0 0 0 0 0 0 0 0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-final-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check valid-summary-after-malformed-summary 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check summary-after-success 1 both <<'EOF'
+srcud-torture:--- End of test: SUCCESS
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+EOF
+check different-flavor-success 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check printk-records-dropped 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+** 3 printk messages dropped **
+srcud-torture:--- End of test: SUCCESS
+EOF
+check split-periodic-pipe 0 both < <(printf '%s %s\r\n' \
+	'[    5.000000][    T1]' \
+	'srcud-torture: rtc: 1234 ver: 1 nmi-calls: 2 nmi-cbs: 1 nmi-reads: 3' \
+	'[    5.000001][    T1]' 'srcud-torture: NMI Reader Pipe: 2 1 0 0 0' \
+	'[    5.000002][    C1]' 'other kernel message' \
+	'[    5.000003][    T1]' '0 0 0 0 0 0' \
+	'[    6.000000][    T1]' 'rcu_torture_cleanup: Invoking srcu_barrier().' \
+	'[    6.000001][    T1]' \
+	'srcud-torture: NMI coverage: reads=6 samples=6 too-old=0 calls=2 callbacks=2' \
+	'[    6.000002][    T1]' 'srcud-torture:--- End of test: SUCCESS: nreaders=4')
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0

