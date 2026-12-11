Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997481;
	b=E1Db9c589EP6FWeVtwXVQIlzRMY7z/RF4nKyGyNSB20K1JbKm4jOXUNAGuz1LsSvubZ/
	 PI4qkg4f+rvmqIHloPUSiwpcaQCXTkLOYv1gqMCDY7BMf9zlCYRtfhCBGKNdZ2EzrhYRo
	 TKfZDRoBKTpsInuSr3J9qwLS7dMyxPvjGlBOPjPbO9ASSEkWhNBPioY6EzybNMkhAbGOo
	 +EzsqwywdMMuI4i2owBVznPqET8LgP7FNiOcM9OFiBgUAKdL73UIe5ak7VWHzNnqUM2Ns
	 QsrRv/A2v3QWv+9h+QHP6E6ngxRBwYBwi716Y7p9BMiUDtkAlfKup9BIdLeisNS+DqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B6IsB26nhsNtpeLlgU42KmhxPfOEIF/oI0jO1K0MW0Q=;
	b=y4CDChSWfTi9xb+2sL/ylC+G2kpOlpjdAZWtE8yBqfoxCdtFjWHNEvPsYoR10JG8BijH
	 ym8l8qKxhoG3gGVpw6ilgcoWZL2hflDU4+97KbHlEX5arD7brqMaS0QkDCx1MmzPf+EsZ
	 o5YKUOZT9ErdXmh5TMxCx+M+aRwf5ffKdOmgUff8o6XB7VGMZpAD1+OmvEuOauSfBe8WD
	 l60jqJRCPeQZFo6lANBjbrkX1x3Ix+o/FjUfy7hAgNx7vhH12i3EilK9t2whq5q3OgBNA
	 ptsWD6fG3pJpQV3ZheQbbBf9ttssH9XzXeNWj6CjHYmBCZwLkLstxEBZt6DPFV+xu6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0y+lXZp;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD5F606A331
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 13:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD5F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n0y+lXZp
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-389b2887035so967774eec.1
        for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 05:58:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997480; x=1797602280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6IsB26nhsNtpeLlgU42KmhxPfOEIF/oI0jO1K0MW0Q=;
        b=n0y+lXZpoGl4LBYDTDdtLMcHlM7mKCWjI2LQCuxI0IouZe/XWFcAC0/ef4Ksh56BYf
         8zP/V49aCct6QJA0tMvIvWZNGMBKj3gZdujZqTo/3dwM2KH6GsR4yy0rHvZlgjUIMNCu
         UK143fuGaQdBqcOkDaz8tVv3oKsdG73uEdWL7BkpjULVKvXmpjossdeOnnjTi3MVF7rL
         ZPAn4h6prv8IH95uf5hb7DykDOxIPm9Uy7H8gtUJhikgclx+YG03ttmWm+4POuMmK7O3
         PvT8WXNZYbtXQxkyPher7TQnLsw/D4td6RYevv9KmQKNUZqO43Ny1s0IIxnuYgMBlRTw
         +jzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997480; x=1797602280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B6IsB26nhsNtpeLlgU42KmhxPfOEIF/oI0jO1K0MW0Q=;
        b=wEiVgdofyIvZ092yOSLeBygTEmDTwbwSq/4Gs3+XL4VPLC53aUYXY31lr45K/hCSzx
         WWmnXIrMr1qD2SGzLDazr39YWc7qMT+wF/FqTOYL7aqYJYf5NwJIRre/qoJooSeQtBlx
         LvMDp8PmYtxaRehmiRfJeGwQFk94zbKL5ppUcO27Wk+DqIAvH2vRZqjKu8przbMJzZjd
         Nb5Pyszuw11ec+eH4uryy+PG4GnwVzmBjahPCuFjtxiKvoy59yHLZFSO8K6XHN7KEZal
         OuLP5QY5F0BrR8G2X1Ls0a/zS9r1q2Vb6WsssQll8d9ZfLUCH/TU538h7uB06uJM9IH2
         N4Rw==
X-Forwarded-Encrypted: i=1; AL+hErFWeSvLgObUIW803/w+4EgdzIRTsaSGJQV5r1SwndwUcR71qxh4VUiSkfgllJvn2MXW/20=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1LyUX1LQVSq7Kt+unftcBQjz3k6ZOn3XvhwTVMCXNEyH8pURf
	Juk+GcEon9ap2YrdEhibVX3m52P0PDaTdTnSVEqm5WLul/7brkq3MPlj
X-Gm-Gg: AZFdTZcbBmPbW0uoBfwHRzsEPwwuV1GbbJC2W03WoKA2nLkIR68xBEEYqAtJqOgBNty
	Bl/s70q8PXfTz4VGCgbYg/5t6ztN/F5WhMfYInnPfYSQmUadgEXSSOXMl3eSygW2rowxSZRuQZT
	SaEoPvnUq1NYBEdg+aUqKnW29/fy8fJMMG117A6b6MNig9I1hH3JbieBJRNwDFTVE4OTx01VSZb
	PNKJGH0YhZ4w3Kjd//V7bZdPEx1xWwvDBtJQZpKll+ammfnS3DdgW1Yi/wx39VS5rZnH+bw7kaw
	FtECTL3jNHkz2p2uYpfyqfCHA5LB3tKwN4DOCqhAkiGd97Ahtm7mwds5exrpZ5gxXw0e6jmKv1k
	ZIc2HC1J0XqSiKifK5mDXVChspVM74AfYkOht4ojbfXGZXZs2apZDj/n80Uu29YSeZlCA5EMYlh
	VjgOjmUydkEYacjmk/oB8BbHCw8PTrS55FZqX1g/XHoonYDp/bhvNClsl7+81kukJCXoL9riWZO
	ubEWKtJuZwvcmh8PM3tJAZLaK82RpPAUuvR3nPclsZ+HT16vB3c3zELSJN1q1jdAZlLi/OMYOBV
	KYgPKfwGWs6uwtG3VMG9krkUcdzYI0koKKvLcncvGUNLiLqEUKvH0ce5NLQjWevErs0TJPjwpDg
	t0c6xuDkegllt/qYJ9JLGFLOv55ZSFjP6decL64J/Z6g=
X-Received: by 2002:a05:7300:ca1:b0:386:acf5:b4b5 with SMTP id 5a478bee46e88-389e3639548mr2717816eec.23.1796997479516;
        Fri, 11 Dec 2026 05:57:59 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77970a9sm5841665eec.18.2026.12.11.05.57.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:59 -0800 (PST)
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
Subject: [PATCH v2 13/17] rcutorture: Test NMI coverage result classification
Date: Fri, 11 Dec 2026 21:56:26 +0800
Message-ID: <20261211135630.1294602-14-kunwu.chan@gmail.com>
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

Test the NMI checker against synthetic console logs in readers, calls
and both modes. Cover unexercised paths, readers that
did not sample an object, too-old object samples and callback counts
that disagree after cleanup.

Stop if the test cannot write a fixture or open its output file.
Either failure can otherwise look like an expected checker failure.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v2
  - Abort if writing a fixture or opening the checker output fails.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
new file mode 100755
index 0000000000000..aff3765ab25c7
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -0,0 +1,83 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+# Run the NMI coverage checker against synthetic console logs.
+# Usage: kvm-recheck-nmi-test.sh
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
+	local name="$1" expected="$2" mode="$3" actual output_fd
+	ntested=$((ntested + 1))
+	cat > "$t/console.log" || exit 1
+	exec {output_fd}> "$t/output" || exit 1
+	bash "$bindir/kvm-recheck-nmi.sh" "$t" "$mode" >&"$output_fd" 2>&1
+	actual=$?
+	exec {output_fd}>&-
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

