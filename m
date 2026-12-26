Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278573;
	b=cCrUmw9VIdlpXGuzgMYSrSvQqI2is72+lqAUUmD4MFe8j6f11+KI6GCND66LzX26zCrd
	 OkcC1/mCu6DU6CrA5lx9X2N1GIvpE/A9OnNWGqhE4L5GVZ8lIiG17hvDh+jLZab462iPC
	 4TQvbLAW+IS4jgb5JknPyP9JBM7Z80y0K4fxVjho2FAYYTCe5/p0l9ywjLYtfNU3cByBb
	 yjgMUukXsJYZfvpAcZcngUXWY2mqBAUmdTH5Uw8c1ZMYkf3GbMlfjY4mTUgCLjbOWO4zX
	 2UzKPNCpURdTO9utNYOGivbIrMvkqr3Zag6frr3zPnYPeWl2gqXEPM80c4SCvOZeFdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
	b=XTmZDnB5UuOa/gEwuOCLnVtnTL+UGGRvXS3AilgfbpJE19rP7UzkQzwqdAZZbA1q0ReL
	 zjoRuMwTFQm7druHE0xjT95LaFfYN/A2vmFR2lRqcXeWzuCyfuwK6iG7iOkrP8VY/zsXV
	 JxtPAt8rzQQBjBqXyWEOcP8lPjF9JRUl+jtPGhTHkjo+MSDATsIuRirOAaznD2NgF6ItV
	 jK6atfVUH4fcQIcFVd5lPz+vscpdzN1uE+dABuzfTvZ0PXE05erSkxGlBUIVtzK0ZZcSr
	 WPIruTIVhheZTORD2rTjWIhMpnjJbQsgVFXso4613ee/5oRMMh8F9LYua96qesxZYgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Q9+hA/PQ";
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AD2E606A323
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AD2E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q9+hA/PQ
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso6955355ad.0
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:49:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278573; x=1798883373; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
        b=Q9+hA/PQ8EqtON77ootE4HWa1pbOYMlYC58WrStv1vTW4lW8/rzTxxLSw+6thZBT4p
         +Sms3BTfeZrJMYUtUiWOSLuNc/Q1dlJhwf+MtoF94N2eGQnb7wo/gaJMbC3rWH2nksG5
         mXV+NXxUQUwdIHzZAGjQxtlAlh+/KX8/Adnl/VWukb2gUHNCmmVcu6RFXV+d2piqVa0S
         d/+y/5vP3DgRq0bNV0M0SEEp3FQY1GQHe4T/nL/y+XmdxoAVJ1VptYKe/8zuoOF25M7K
         0vfD1ZezBVvIosz/NJVMyQkLe6SLJ2M2U8ul0a+OGf+NcoznNJQeGcblTouHUdlCm4QU
         E+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278573; x=1798883373;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VDfiDj6wi0jRUi7Cu18lSSexZNTTuyKAo1TKfn7OxL8=;
        b=MXCA3ronEl3UWtQEqR9IH3l/Rj/s+qFxPN+0stGmMuoN007uXfyCEVesDX0vwle+Rh
         CTtD+aYuJpHIR6DHn9ypL0lmfU5bnOpWjFD3Bv/dLHtoa95Lq69oXjpIR5wRnQalVqJG
         uzEuBbQVzkv5kAKZIWVVggiPETAD2qdcH8OrmGlcU8Z9Ef4RslMn+Z8GV0sITi+vpDOh
         xMwqqztHxSgnCfLEGfbrZbhqDe3pdoNWMo8vHUD05INbO6tUtTJfYVaFjOyf2CEFPNPQ
         VfqU13OF0bvhP7W7pmRH7X/r6rWn9OprRv+odsb0okKpMPSjRAuyircPos4xR3ClAIU8
         1WWA==
X-Forwarded-Encrypted: i=1; AL+hErG5lFOXjrQfLbKNXHcthHJydjDeX/aZbYImngJXzSOGTKin7M9Stj4h7UBM3VYhQgy/Iq0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/aoT3baqEfKHKTvJwjl9oCW+dgDegnSRhORYVXnFB7iKufmL3
	4nA8bkkwz6X32wZMwU7IxtJ2BxJfdY3xjgXLPGl+k8vu1KE4RwrmN8Wx
X-Gm-Gg: AZFdTZfG20l/ZQZBkYPwhP7twg5D8+yoiieX8t7KqtKL+i4z5xu9X1YAUM45AvBQKXf
	kZJ69LMKMbntJW4t1ho30yeMoaFxZnL0HxutwNdWWjjaXrxtSewTBurxmLUMjcurfsqE9jmV5wJ
	pyhoG313ARAhy12Ea6CrL/zIoKD96kg2D0phgIaEX/vNG1C2H+c7n0m/fQyrnUD/Vg7io6HRcZx
	e94ZI/Vt5+QUJloWlDrH631XBAK05M5Kf9NyMND/SE6YGhunkqJ9bS+3P/cCihvgLtASYgqdoDD
	CkT24ehilrWFz4yVUQzCnWZ0EgnNMbgeYAY+4AKR6300MjzzA4fPI+ivqZpMF7Xtk80YA99Qjlr
	lu7B2UNk6CKcuLkOw7G3iDGnaKS1crbu9fs6BKjasSLSfQU0I0pqNeOnHCwOpyOElVD3wWsvpl0
	nkp+VeIuSONziZUBOw0oEF4hBGodGwzUUcI/gZNuJEqg/ZWdWByvOG6kKEIuOsSfMX5hcowcnId
	bF+rtCFWlbB5H7BFr1tH/ysBWOl0ezTqXAbJ6eYtMNL+JH89dba99Duoyd257ye71pbuKynFJf5
	X0pw2j530Rcz9BKeoL5lcRgOG994doA5ZKB1U5nmIrwr788ctU5qIezlgfzwOeunP/uOA4TDtK3
	abznKWr7bcH8ANK8y7cO0u5DsLt2I43tdvOEA22GAW3+rigHVulvEnVfNN+CeuwnD
X-Received: by 2002:a17:902:f687:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f7720fd602mr121862705ad.8.1798278572669;
        Sat, 26 Dec 2026 01:49:32 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:32 -0800 (PST)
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
Subject: [PATCH v3 13/17] rcutorture: Test NMI coverage result classification
Date: Sat, 26 Dec 2026 17:48:01 +0800
Message-ID: <20261226094805.1081268-11-kunwu.chan@gmail.com>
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

Test the NMI checker against synthetic console logs in readers, calls
and both modes. Cover unexercised paths, readers that
did not sample an object, too-old object samples and callback counts
that disagree after cleanup.

Stop if the test cannot write a fixture or open its output file.
Either failure can otherwise look like an expected checker failure.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Handle an empty TMPDIR or one starting with a dash, matching the
    writer-progress selftest.

Changes in v2
  - Abort if writing a fixture or opening the checker output fails.

 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 83 +++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
new file mode 100755
index 0000000000000..6d170bd64e096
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
+t="$(mktemp -d -- "${TMPDIR:-/tmp}/kvm-recheck-nmi-test.XXXXXX")" || exit 1
+trap 'rm -rf -- "$t"' EXIT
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
