Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141954;
	b=lp8XHFYLMWlopEznboRDz1X08rbS7W9IUQh2d/rneIkA3EJuCOklG6zEdNuJJx1l4lLu
	 fEPyin+/zKFOQVSMzmxJ98rNqNpOQbMcjuMd6FrY8ddJuIjY1dPw9MJhvBnsXpQaTiFeI
	 fheZaA6msVFF1nWI8q/535Z0DP1pXJUAyNYeYokyL13kBrsB4WTlPeJpPjgXnuQA20H7p
	 zDsTddjV1PSBVeCz3PBOJlQ1p1tg7yp/jdp3J2PnQBUpwQIp3r2C3N3R+lr3CnC1vK3Gq
	 dsXKi+tfyULeaZCMgCG93nAiAd8hl5V25ywzXLmUgn1GDXS/oSamuIYk5DuM3fKWxIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QotMga/74Dui0IqxP8zRpV0+J2FOWgg7ARHmF8nRGTk=;
	b=lX+zZEWfQ5njen5Dxke/SiteYcznlfiVbh2NIIgYqoG55wNCAm/stuo+LPH/9+eXW/Eo
	 3hcjOprzXbPkcNqDebcbeVxgXw55ZHNjmnV8fKXf1KQg9HhxusL4BLJIh6mL/VkM32T6j
	 Ocd9FWgNNjsND5y33pHcoUzUA2OsX+vdev2+U/Bv+D3D7KggquS4uOe4t+y5dfl1aHOxR
	 tEY8eJt1JmBdrKHQV+KUZ6GLIdhC7h7uim/cAhxj1WFXt8Qbgk8JkLWQqux1aLY2sFuIN
	 XjpVWWnsV1cIx+acQ1200vU+ka3trZhDvnZDCgoAaoypBNn1TU9UZap13C+X5lkt0+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOqTrhJJ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E955260A2634
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E955260A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOqTrhJJ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so22415122eec.1
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141953; x=1796746753; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QotMga/74Dui0IqxP8zRpV0+J2FOWgg7ARHmF8nRGTk=;
        b=EOqTrhJJUyaZVeZSarZXjrf50sSvgQrybSUDdKqKbCfB9Amw9WFMxbAQ96cGcedw1I
         RqgMJYpTr60bd3CHYS3KarWCTbZjOefz202xtQZBiOcTV9w/5u+SXIPh0fddJn3Yk/mZ
         cAN8hwvQ7sOylXpKyjNoTBB6YWKteK+heWcwdMnSn+xNIS8OcmTVx6qAmI9eTV4iqU2T
         51cahnrL3jERKyiQaAcLZQSy8NRr2zlEwF7K3+n0kbsxqyR/Yrz92owRU0NDLy1H26PQ
         gJm+IiZHUzpkeeweTpzuIu7B8SfUxlLZHdLDrcANzr44OSnjB1lQSvI6DmS0USvHurqJ
         T/yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141953; x=1796746753;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QotMga/74Dui0IqxP8zRpV0+J2FOWgg7ARHmF8nRGTk=;
        b=jI9OuqlbqfirabFEPqBu31poVp64CoVR+zJ29VsR05dH82/XooG4FlQtD7nA/qHy6U
         SftKCCuAlfSO/JPRQ3eL9QVNf5FyRGDK5huXnRzmShNU8QRTylLH7q0rUwh+zY0osWsH
         2YJRocAtYiuYLU17r/vnyyZpWiMCCzu4BK734JwV3bfhNHqmfW+4BC+1hexwDI9pzxS5
         /xh9t6TCAE4EE9iDM25JH8HGIAEeYA/JOIr8LzofN8tXF6tb9jzprWW2IIgDkFURs5Rb
         KZ+gZ0agQEjeiHmqCSi2HFWHYcGMZz4TGJ/3SG/YRgcc46I2g0Hw8tDTSXxb6+vABm05
         hCwg==
X-Forwarded-Encrypted: i=1; AL+hErEVjskAGlR7+Pb+MeBhlECWOQ3b+gt2S1Fsl7Ei2X97sCNDKwdIx8yNMrPsk73JNdlJsL8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aOlEuZZsYjIr6NlSEnnUcPyoByal1DUqFrSpbupX06Jkl3xXf
	jSYtU2zaFC4EBWzkuZnV6z83QFmfoYZf98bErymJXCJE8NKPA9vPWljG
X-Gm-Gg: AZFdTZeNTjvCy6Ei/h3Fg8X2Bp31KXYtmWvJWAH+glJ+TelVhpe3hwiUK7g/D3nh3G2
	AtY8wZxtNL4HEw1j3MQMZZgRevyre3hL3HNKKaSZDOSwPZBJH4LmoFECi7AP2kpARXyPOK/89EO
	lI5zIz74m1qMD/c/oo1KunhqXqxw3I7fuEIkUXnN4rXVYq9POLHRbMQ66ChDLXP4uKXW3E2lxim
	FZSabJDsZ0cEHHFT1UqHh2Xi9Wa+rk6NZXAQ3AJ355IhuGJKqwqeEOi74wgRWo/R1HaWdTWdT67
	DVr4OU4V0YQlRGQu5PGfTcVbGhyXz87C2ONbncPYO4whgI6lKLFfVMZaAixMS0g5J0tb3hbIj4s
	cpcR6uXRcyXB16qxqEf8+tNkPu2K93Pqbf1wK0soUMRJpBiHBSnjKkmruNg85Qk/PG/ckTPwVsP
	Wdul6uYwjD/PKzLI0uNy2EoRyWFp9vZQ+QvuB66x0iqKdATz9P94ScWSBdhHuYkm7PBhTDTRdE3
	KdYiSxAEFBIulrdSd+YkfX0fuX2E5yWfa5VrJYA5skQJt3jrSylhOsFT103LUrdNCIUx7Tv2OBd
	6gmgIX8nFOJJI3xZqFUeEVw6fAQb1E6JK6blo8/96jg+OPOH5d3ip/qOgSjKOs/fpAugHvLX85X
	eiJcGyBU=
X-Received: by 2002:a05:7300:2301:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-3856c0c9403mr53237292eec.1.1796141952505;
        Tue, 01 Dec 2026 08:19:12 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:12 -0800 (PST)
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
Subject: [PATCH 05/17] rcutorture: Add selftests for console writer progress
Date: Wed,  2 Dec 2026 00:18:03 +0800
Message-ID: <20261201161815.1637481-6-kunwu.chan@gmail.com>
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

Cover legacy writer-progress detection in parse-console.sh before
changing how it compares or interprets counters.

Require each parser invocation to exit successfully, then check the
diagnostic generated for that case.  Clear any previous diagnostic so a
reused result directory cannot supply a stale expected failure.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../bin/parse-console-progress-test.sh        | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
new file mode 100755
index 000000000000..bc51b598291c
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -0,0 +1,72 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Check writer progress through parse-console.sh and its diagnostic files.
+# Usage: parse-console-progress-test.sh [parse-console.sh [result-directory]]
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+set -u
+
+bindir="$(cd -- "$(dirname -- "$0")" && pwd)"
+parser="${1:-$bindir/parse-console.sh}"
+if test "$#" -gt 1
+then
+	t="$2"
+	mkdir -p "$t"
+else
+	t="$(mktemp -d "${TMPDIR-/tmp}/parse-console-progress-test.XXXXXX")" || exit 1
+	trap 'rm -rf "$t"' EXIT
+fi
+mkdir -p "$t/tmp"
+t="$(cd -- "$t" && pwd)"
+nchecks=0
+nfailed=0
+
+stats () {
+	printf '[   %s] srcud-torture: rtc: ffff888012345678 ver: %s tfle: 0 %s\n' \
+		"${3:-5.000000}" "$1" "$2"
+}
+
+check () {
+	local name="$1" expected="$2" pattern="${3:-.}" actual status
+	local dir="$t/$name"
+
+	mkdir -p "$dir"
+	cat > "$dir/console.log"
+	printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.log"
+	rm -f -- "$dir/console.log.diags" || exit 1
+	# The parser reports these console failures through its diagnostics.
+	TORTURE_SUITE=rcu LC_ALL=C TMPDIR="$t/tmp" PATH="$bindir:$PATH" \
+		bash "$parser" "$dir/console.log" "$name" > "$dir/output" 2>&1
+	status=$?
+	printf '%s\n' "$status" > "$dir/exit-status"
+	actual=pass
+	if test -s "$dir/console.log.diags"
+	then
+		actual=fail
+	fi
+	nchecks=$((nchecks + 1))
+	if test "$status" -eq 0 && test "$actual" = "$expected" &&
+	   { test "$expected" = pass || grep -Eq "$pattern" "$dir/console.log.diags"; }
+	then
+		echo "ok $nchecks - $name"
+	else
+		echo "not ok $nchecks - $name (parser exit $status, $actual, expected $expected)"
+		cat "$dir/output"
+		if test -f "$dir/console.log.diags"
+		then
+			cat "$dir/console.log.diags"
+		fi
+		nfailed=$((nfailed + 1))
+	fi
+}
+
+check legacy-progress pass < <(stats 106 ''; stats 107 '')
+check legacy-stall fail 'GP HANG' < <(stats 106 ''; stats 106 '')
+check legacy-regression fail 'BAD SEQ' < <(stats 107 ''; stats 106 '')
+check legacy-nonnumeric fail 'BAD SEQ' < <(stats 106 ''; stats broken '')
+check legacy-initial-zero fail 'BAD SEQ|GP HANG' < <(stats 0 ''; stats 1 '')
+
+echo "1..$nchecks"
+test "$nfailed" -eq 0
-- 
2.43.0

