Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278519;
	b=eB5Nr4wiPLOf6kjlCZ7Ft3xDbDhOFuJgNLFmL1Y1Ya6sUbARC8WTW+4McKIkKOFhLesW
	 SHBC17NXS2WMkBRayeTBwoIq07pV/KW3OB7/vx0ZYCkgwn2cXkfrKe542ePz1ykxd1WYf
	 t1t+ocZRBx0A/ZK7mTMhMR7OYYSPtHfqsxje7sQdHgzXarkF3P2PDUEWqT3TpUBZ2kWzh
	 8xXymr5MzJPZ2b/3ayLFmv/igRJhmeeMKGgSGiY6/u8BzXHwNybJHY3OGGnhBcLszmaJH
	 a/oR36Y/Dl1HdP0JN6Gl1FgxB0O13dJrKqA6junyIe8Cx6KFDKa2oX1YtplMpM8pRjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EPOg7v1fzrOJQ5FqD7lynFAeNlaCVcDj6IAkJzq3KOs=;
	b=QMr85t0tXg+BCYuWd9C6wZQLMEl/qhfhlcaY0atH/FaQm40lkvjJs/wtlWZUHVWDVmcC
	 gSHRYqzlisp13h+eYDMl2gV0GV+RB29Ia+M8U2cIzQa9ai7UzuhjIwd4fsGLm4BFYUy/l
	 7LxHmZ5GyAzRKThDylr9qpwo5B4w9OkFsjpjsg4kkU99myibcxdpBz6Q91cr00qSrV39k
	 BypPyAwP8eoSIdGRAx7sDTjuM5hjPxy2E9WeHGVOtDJp/bJQRMapbCc1hJDgMIt/Ie3FS
	 PGplA9YZKCMIDi04zybnV5ustdxuChzv3WUGQpKoY3ZaD50uUnPYymEDKRhDof2dNuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wB0fqOUR;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14EAD606A322
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14EAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wB0fqOUR
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f5a104417eso33908945ad.0
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:48:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278518; x=1798883318; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EPOg7v1fzrOJQ5FqD7lynFAeNlaCVcDj6IAkJzq3KOs=;
        b=wB0fqOURYWXhswwt3dskHzzcsg63H89N/Zp3ucVZkZR6mYiByEYg8rS5RjEKmf5ZxI
         I04UzzO/TDfVdAuPLl/11f+mOxYXyI7ye/Rad2gSpgRb/7A+VTFLjdILqk9O2Qvp4Z/e
         BL98LD9Fspu9jXBxsPulxKXpVGNs+vSxhaErJQdqZjTFTv4SFvGUrCRPxGS73iYfC478
         rEXmvrsZG5gtlr/l8lGQRAG44Uh0CbOdNgBW3ZIfPjyC0+PbEIpx7ktnh7vS/2LC4MAz
         8mKC6Er2g9/Xhe1MOTwxbSvXvXD8Z13x8neT1+hgHGpfVJZBZ9LhdMaWZU3XSH1kmYlN
         6dIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278518; x=1798883318;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EPOg7v1fzrOJQ5FqD7lynFAeNlaCVcDj6IAkJzq3KOs=;
        b=zlIMA1YfQneKN3aRWldP9KSWk7WoR8dOhrZj0qPfZoVtcALOCSvjybb10jYGWyLmdY
         iIBpGgPz4IuZYutQEjVmacYHKlew4o+fB8QCHVvHhWSjHXjv1IBqscEkO/iSIiYGw5Ay
         EcL75RNxg7FBr4dv022fjyEdtePawfSh+dNqNwWs10LMM7jK6wB3ORDTkVYhhcwivHFX
         JqIrNYlQXb31QDoPosahgQAJcH4+cZTrfiDMjbFjDu+6bWnMagxlnBXKxEWWSKB3n5Tu
         uZfy0q9VRxrDPbhuqxjM0r1WSHNfIvsrD4INHZgXNu3F5tJf5+Z8NcBB9VO3zBp+LFfv
         9fYw==
X-Forwarded-Encrypted: i=1; AL+hErFzU8Oc2a3ItlFxHgWLfdFuKf6nNk3ptSdhn7ZyhQ1lH/GL01/fFJLCCh26vHLIuG+WfmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwVqeB9kv5yEifBEIqBJH16jg+KRmVFJMYjDqNb52uXyxpAy9r
	zTNv2L5OG0ChEdA0Kg897TfZJ+rpJW87FJHM3YuvtVn7deGxCXmnbHIi
X-Gm-Gg: AZFdTZd5XsB/eWC6KdaPmKMEL3XGIkoEcCqLdvAs9TmiBrNkxkqVmop+jk1k16hPyTK
	cQ3E1qg4TTEBIBpBlN0fff/hoeGwO+iQTvBOZ6dOS0I6IfaYz5US9IfGZ/AnW44TaeMDQqkky6p
	jxFqeyy91cEAFailWCgS0piFqwRZlF/2rqet4e1i52OOMWYTNGUWwkH3eV0w+ciJY1h7+mfkFjl
	AoohTJFQwUjgesL/Ok5z6s4WyBVUYxnnhcw/yjGFk38uDfJEfQYz/6z9OK9vKWN5967dpBz3vpy
	m0PVf0YfEhRRLA3ME5wJ9gOwEv/agZDHqUwBOrU6uOGVwYjdELFnCQGX+3fKT50A6YG8tD045fV
	Epirm6tPUGvRqUU6W7n0rlzDjRtUL5QLOXz6XzPIWt9L+RfTgieImmAisXX0MUNccUN3VMAWX5r
	IokAqXcQlo+Vo6kQLMwa/dez1+NJB1Ne+hfw2vW4Uz25foiV1AHcS6oYqSZsbU9uLFwPWCh4PIM
	QFN2SQNGnPftikVtLwYt+J6W59TzjGy9aql9GLhFwHidAfg93MIsGCeuhjj4RzPRpXX/4TDW/zi
	z7ql2RWn1G5anmQLjURR1h5edRYbWbEF8tG2RKXSatVD0HfpKXUpS3K16AkAVrE1ywfCFulxUj3
	CdgOgoAtC55btpw8+k0Vxc0AYuAudQX/kO8MzomE+nbimwWwCmuwpz8IpMxax85cZl7XQX6rcVt
	Pg7IS3e5t+gg==
X-Received: by 2002:a17:903:4584:b0:2f7:27b3:2c27 with SMTP id d9443c01a7336-2f772280507mr96565315ad.35.1798278518405;
        Sat, 26 Dec 2026 01:48:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.48.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:48:38 -0800 (PST)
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
Subject: [PATCH v3 05/17] rcutorture: Add selftests for console writer progress
Date: Sat, 26 Dec 2026 17:47:53 +0800
Message-ID: <20261226094805.1081268-3-kunwu.chan@gmail.com>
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

Generate synthetic writer statistics and run parse-console.sh on them
to cover its legacy progress checks before changing how it interprets
the counters.

Resolve the requested parser before changing directories or adding
the test scripts to PATH. Run each test in a fresh directory to avoid
stale diagnostics. Pass relative paths to parse-console.sh so result
directories with spaces work.

Require successful parser execution before checking its diagnostics.
Stop if the test cannot create a required directory or input file.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
Changes in v3
  - Resolve the selected parser before changing PATH or directories.
  - Handle an empty TMPDIR or one starting with a dash. Clean up the
    temporary directory even if cd fails.

Changes in v2
  - Use a fresh directory for each run to isolate its diagnostics.
  - Pass relative paths to the parser so result directories with
    spaces work. Stop if setup or fixture writes fail.

 .../bin/parse-console-progress-test.sh        | 85 +++++++++++++++++++
 1 file changed, 85 insertions(+)
 create mode 100755 tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh

diff --git a/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
new file mode 100755
index 0000000000000..d230410764525
--- /dev/null
+++ b/tools/testing/selftests/rcutorture/bin/parse-console-progress-test.sh
@@ -0,0 +1,85 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0-only
+#
+# Generate synthetic console logs and run parse-console.sh on each one.
+# Usage: parse-console-progress-test.sh [parse-console.sh [result-directory]]
+# If a result directory is given, keep each run in a new subdirectory.
+#
+# Author: Kunwu Chan <kunwu.chan@gmail.com>
+
+set -u
+
+bindir="$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)" || exit 1
+parser="${1:-$bindir/parse-console.sh}"
+if ! test -f "$parser"
+then
+	parser="$(type -P -- "$parser" || PATH="$bindir" type -P -- "$parser")" || exit 1
+fi
+case "$parser" in
+/*) ;;
+*) parser="$PWD/$parser" ;;
+esac
+if test "$#" -gt 1
+then
+	mkdir -p -- "$2" || exit 1
+	t="$(mktemp -d -- "$2/parse-console-progress-test.XXXXXX")" || exit 1
+else
+	t="$(mktemp -d -- "${TMPDIR:-/tmp}/parse-console-progress-test.XXXXXX")" || exit 1
+	trap 'rm -rf -- "$t"' EXIT
+fi
+CDPATH= cd -- "$t" || exit 1
+t=$PWD
+mkdir -- tmp || exit 1
+if test "$#" -gt 1
+then
+	printf '# Results: %s\n' "$t"
+fi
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
+	local dir="$name"
+
+	mkdir -- "$dir" || exit 1
+	cat > "$dir/console.log" || exit 1
+	printf 'srcud-torture: End of test: SUCCESS\n' >> "$dir/console.log" || exit 1
+	# The parser reports these console failures through its diagnostics.
+	TORTURE_SUITE=rcu LC_ALL=C TMPDIR=tmp PATH="$bindir:$PATH" \
+		bash -- "$parser" "$dir/console.log" "$name" > "$dir/output" 2>&1
+	status=$?
+	printf '%s\n' "$status" > "$dir/exit-status" || exit 1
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
