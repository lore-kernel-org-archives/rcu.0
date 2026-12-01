Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142010;
	b=3iGwEkA8eFUt7ASNuetPBzp6w/6bnqCyN/fLoQpl7+7eL21xfL+KTNg+SsUJy9alZXxi
	 NsI5LAFBX2no+cjXL/YL8YmVftL4WTpgDpPXAl61WD8c+8cv8DeSV/ZKs8Qx/Lg0i7MrU
	 ND2ui5Tpn/uQlsIEYHj3kR7VIpLPzSgC0AtuqXJZEmIsPYfkiZA341tFno+7MUgx1fM9a
	 d1lcXubW6cl6ZlfDJcNAIWo0lNWTG2JDkN7vZjQbSZerb11RqkbF/Warcyu2faTM5iMCV
	 SUspbl9LpukmDkoh7bVXY60pps0NPg0Jtkj7xA+ppPeMjm7ozs/NF0VJ6LAmmLnWTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rjf4EIQS3I1smBYbdD3d1MzeO+B6NmavzNqsovLlrDw=;
	b=Dz4z00xa/3y/hbE4JiUOc6812Q5sI0Ifz9UXW4cX/jS2IxqCVXG9zZMvbTZnyxu4PeDL
	 DnGo/TveeAbAAf67YJPdCDCl4JPGqwEIM0hfkEcJ7hDkEEVtJ2GRkfxqG2GIY+/oKr6jj
	 h8YPisDp9ISZktPm3aJtuHW5aoi49wYgWQ64qH53m5hJ9LNLhgpYvnLo5S9V6D5Sf739t
	 nhYn32UsZmPX+Ti/exYSI0BKmkRcZSoi9HYKpdR4X9N/EP93gM3IkjixAlVJoFt5js4jO
	 25dnpxZSd1pSAaZGMv0egXxraiROmLaVOzxUot5byspubPEtpi/GJh/0hSPmm/Zi/Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT4PYsMa;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDB3060A263B
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDB3060A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AT4PYsMa
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386cf1041cdso12062555eec.0
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142009; x=1796746809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rjf4EIQS3I1smBYbdD3d1MzeO+B6NmavzNqsovLlrDw=;
        b=AT4PYsMaDmB/m5U6nBrba7KDXzjPtPsgruX9buvh5YMKgvZWYi+Oqn4L4Xmjn9RIMP
         i4OPEb1LdFQ2MEi0iduL/RCA8dzcu9I2SrkXhfyuKrFm1ui5Fg5uxkKTp9QunbC36xmw
         afpmectaLYmvADa+KjKQmlyPXguRsYSv5mO8JgrWEuSB0GxGPGs8CALvsx90MpQwLXvR
         fl1USG/KkhSjQp1VxxFqbiCm3hrFkZI874X5Xx4U9m1/myazyxL6+29Az3fyoPY/hRqK
         6djfyNig+XqIIUhOryBzK1GDmxw45C8nIGpxuz3FNjZQavs0eYx6cz1O+ekQOLf2qxYS
         aQ8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142009; x=1796746809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rjf4EIQS3I1smBYbdD3d1MzeO+B6NmavzNqsovLlrDw=;
        b=12PA2K/e6z+cJZgsv7jBc/zCvhEWAWoSzTtw2lw9GPDUOjFBzYB+yqZ3csTS9rofv2
         8UMSU8/VDyTH41bQP+0jEpmJgUnwdMcErnkvPtzU+2C7ZJqyrdXCuhHSezj51NaKeMv6
         62PRBdg2xVkRf+7RmrA1ghKhQWtpDtwcZeNLFYCdj/mu9Jy8974WOciyI9xOToOT/DqN
         x2XrbPKRScx/lpVRtokTSA0kUwG68/S4vLNyxtgDTjVYVljyX5o3vGYBju4wCaEyVJfw
         PD2Fx4wso6ggOdeX8OyKZHCDrcb2MmF2zikj3rrziQxYycLNogQGsf8ae5BMLBbQJxRN
         BuJA==
X-Forwarded-Encrypted: i=1; AL+hErHzXN9jP3dzkiEvul/7s6z3MJlccI8MhLjMbeeknFPTnqKcf7lv54gFYl1C5YAjRWJIHZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0ZNgzOv6VT3lnbU/1l1pn3Fx78OIw0KPZCHWDgDPfa3CtEf2X
	PI87S4Hdz2Yuliv4JY1vp8FhkzaWv7cXdtuonoIPANT4vmxDFETxEbSF
X-Gm-Gg: AZFdTZddJL85+uS4MBRDNv2p6Z0WdDEHBzTv8TLfeOVV9BjOnKVObV3GA5+L/Et15r3
	4GIJcSzq/iIahpTdOaVAvjdaI5mwkPOCB0VcbEpzBtfJ0Wzc5eeIZJMSkcZ6fLhRQBn9zZHw1Lt
	2solJ7HpO7f+sUdDcoJkBXkGPqry/V4EkVJMpo40yM5xhspr9j+rg3T9hii89vAdT5ulZ4Vs6wI
	4OkhyRcBYtLBt7URQyoQsJPxb212mNmub06NWql4orcnWpllJoghEQpGyEHFluGogpHo24urFyY
	kQmcbJq9LyRV3QXWiTGQsjCeGB9Uu4nUl53n0DQkHDloDEimxinCONQxWnZYw3FATmy9FoBCxEz
	lef8AffylgFwFVkSLuljBLhfhptgRycAaqpA2hn3TQNWOxqmEEjl7ODH1/HUvhTTG+Df+DCtvFS
	WsbYtc45qETxSGfYC1DggmGi7zHhosd+pjugdLV7vO7KIxDyF9JuwlhZD34z1IFnB42GHmC0p/m
	tZ5ufWnuIcctRH6tX92DudhD3DpOwwQ1gUeXMuxYk1QBRqXF7HWu6TiqCidSA3kFuA9HFJiBTBa
	XwCHQQbIH7/JNIu3k8uHrM+YtYPWG2ndyyhujC41a6s+LomIludd/UbqBnWmRoy9XpUcSTSc1zE
	Cz/hpaWw=
X-Received: by 2002:a05:7301:619a:10b0:387:1743:6bb7 with SMTP id 5a478bee46e88-387174371d0mr4525207eec.41.1796142008509;
        Tue, 01 Dec 2026 08:20:08 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:08 -0800 (PST)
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
Subject: [PATCH 13/17] rcutorture: Test NMI coverage result classification
Date: Wed,  2 Dec 2026 00:18:11 +0800
Message-ID: <20261201161815.1637481-14-kunwu.chan@gmail.com>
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

Verify the NMI checker in readers, calls and both modes.  Cover
unexercised paths, readers that did not sample an object, too-old object
samples and callback counts that disagree after cleanup.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
new file mode 100755
index 000000000000..5a3acea8c60b
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -0,0 +1,80 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Exercise the NMI coverage checker, including untested and broken cases.
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+bindir="$(dirname "$0")"
+t="$(mktemp -d "${TMPDIR-/tmp}/kvm-recheck-nmi-test.XXXXXX")" || exit 1
+trap 'rm -rf "$t"' EXIT
+nfailed=0
+ntested=0
+
+check () {
+	local name="$1" expected="$2" mode="$3" actual
+	ntested=$((ntested + 1))
+	cat > "$t/console.log"
+	bash "$bindir/kvm-recheck-nmi.sh" "$t" "$mode" > "$t/output" 2>&1
+	actual=$?
+	if test "$actual" -ne "$expected"
+	then
+		echo "FAIL: $name returned $actual, expected $expected"
+		cat "$t/output"
+		nfailed=$((nfailed + 1))
+	fi
+}
+
+check covered 0 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-nmi 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only-not-readers 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only-not-callbacks 4 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check no-object-sample 4 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=0 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check readers-only 0 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=0
+srcud-torture:--- End of test: SUCCESS
+EOF
+check callbacks-only 0 calls <<'EOF'
+rcu-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=2
+rcu-torture:--- End of test: SUCCESS
+EOF
+check too-old 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check too-old-in-calls-mode 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=1 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check missing-callback-without-readers 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=2 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-callback 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+if test "$nfailed" -ne 0
+then
+	exit 1
+fi
+echo "PASS: $ntested NMI coverage checker cases"
-- 
2.43.0

