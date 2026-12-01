Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796142017;
	b=TX3OJBS8cZKfY0z4la8V7es8DIh3UT/AgzsgjZvt0GczqYN6Rh1om9OOCTcesdb4HHey
	 vMI1mohVe+FkNrhHRnTiGKvgEGtZttWA9M8en/OPmMZLGjAodDhCsyOjfkCkqz9b5UJ7z
	 xhaT0FuotuXu+CXZfELvrGUn3ZkEK/UdJ4WveFj0C2gerxhkg3b2cGWj6KP8uWpXQLjYV
	 5vT1mSggqCpXrwLyYSTu5SmtDh+uGLuEMacySUrbCgzww3iaS5IMM/RD2Xbu4CKMo22fP
	 fNOa43mJBuxqW3cHcs/OHKGSEEhExhFgZ1AmxrtrgHX7YoOaULOOUmmQp7iegeFvbgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796142017;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h+u9nSUlVU52AVYkagtTlvjwvzBauOctKP6q6Xa4t68=;
	b=d/+UQar+glK7Wm7mNtmSN01dRbG+ui7LXFqO2pLZhw82finuzRPy0XBwarHpRgJ0rRZE
	 Y2mq5WbzQNvUJQM5RRFE7GxScXygkW+YfjsgNa4yRbWm0+6+AizeJsYPhzwYBdKgsX2Jt
	 2V8XoVxcKcTqUx3rfiiJHnbRlwlgbK6x6gkbDg87dAN93hkUb6mCJQGlM3rHRKGQEpUMj
	 tMSFPE5CDtV+jVdjlWjJ5Ic3fyJ9NNWNjC09SDYWBELyNpIViBlVG4EQJk/jRcwBB7FSU
	 RsP27xd9M5eJSdirrpyf7m/n0lJ/nWdD+SEXeVyqNoumS9CoaWRvjpn4ss6mYLJqoyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4dt2v+y;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E4D606A6B7
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E4D606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4dt2v+y
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386cf1041cdso12062871eec.0
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796142016; x=1796746816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h+u9nSUlVU52AVYkagtTlvjwvzBauOctKP6q6Xa4t68=;
        b=F4dt2v+yvzMdd4DEX/1tGPGulsAmQC3t2jYKZT6mD5w6kRNZnaIVzOUT/WAjTncMvW
         u9eu7UYagFe/6XN9fzEef3o5a1H/0WiNgp1xCrVeSJrtSswuYQywCD/6dgcziSKepWpG
         yGim6L5U65jLgvUSp4TO904yEc1gF5CbCruPPGwRV7z9P+Crszo2UAF5TiFqB91Isfuy
         LOteT3VSmh7shdoc1n47Auw+g51Fef5TIle96/3VU0eCyu5xXRJXrlJmc3iRkLFiJrKz
         tzZ5cvUUszzMQsQXR4K0WCS4HLj2wzc6MfZcFhfaelV7evSNYGSt82WPXlJBjxF5rYkI
         3mGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796142016; x=1796746816;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h+u9nSUlVU52AVYkagtTlvjwvzBauOctKP6q6Xa4t68=;
        b=jziMG2sE9RrAe0AgKM7DF1NaF+5RntfVKQO6Y1tZo5h+Vub4gcDtnX/Q0rj45Ea7d/
         8D2u6LfOI0LttLvoStXxu4t9prNdikhllTNDDsM566mAD+KeDOeJw/1KVmh4sosexPdU
         5WEha06sA5cF9bboxkSd9JAZXCSdSGM63Vv2nYUiJFfhdmKGCtkKF1TDwfHovmukUH1F
         WlKTWmIlHo41lK+fjXzIUJPXiGEFUStEBvTPqSjRK0h+fFSpL1QkaauBgQR8MAZsvJbE
         qfnZQHzClXJOMjWE54q2SOGA8T//93oJg7G6wegbCz7IY5C/aZanLsWVjyumHycd4jHf
         caIA==
X-Forwarded-Encrypted: i=1; AL+hErHaQpRtG7S9T9mnWDRf8EADzFLdDOiGRtZwiYX+jl4tnAw5JDtqR1Im07PhokWTRtdUPXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RVpT3faH4DWFcJ0jfS8w9/wVNkY3YYh2xXYXeY8j1zcsO+R0g
	7WHPnMEfVwZ0hgHVHHfcTC8A9Z27Z1/YJGG9MegYPvkltUN4bfkD+isG
X-Gm-Gg: AZFdTZewlYakmQ6fzOS2AaxBuhEhFx5v8c2WUeN/aGwDV2hrBSDzv1fzicLG0jVDxX8
	DoXXEmldVwkwgeO2ohcMRDjW3ll0FIdspmKMt8CVoiN0f8uXasWHvponR/+j26RSx0BJFM9C4Wg
	fQSwyWc0I70uRLqfXu8IsFKi3uEzl8vCvf2ZzTRvHffvvfD7uCbv0QZ/jGk4YAF6Ihs0KU9jj4u
	WgV9A6L2wZrIs3H63Wq8NmAqonyBexWaMqz1Zm8B6nNTeHJ7sS542PhwMYrARCKjQEGoGqz8xxt
	ClJsOohzgZmGx9U7NVAIA4s3Xx4VYhrtw6v7M/n4G7IZ4kUN/7tFyVuoW5Kw3PSIgT2ViZ9e9Ff
	3y2gpP0jJbGLpByu1jvbbTOM0nI0G7/g1kuHEdWtWBgb80+14MyiYJxObpR6rE0JaAuqlYU7npk
	naaAs9JAKAeGQiovOreGmsYen8bchmmgGjadrUY9padkQoz5vF63vVrz0+7zSZtIIcawlfHXQk4
	R0yc8CPHhAwcQAVjD0Y/VL9fKv+b4/2M9rSM99iR/+H6Z+MUf6s5O/0Jk4S9OE553Wjbk7RFw3W
	JSk5js64Q2J37S/esLYy37JoPqIQHitpM+NY5iJsI84yV+beMTR1m6K5qlJCng1pR0V6zpqXqj2
	0IcYCDRc=
X-Received: by 2002:a05:693c:880e:20b0:386:b26b:d67a with SMTP id 5a478bee46e88-386b26be80fmr27040379eec.12.1796142015213;
        Tue, 01 Dec 2026 08:20:15 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:20:14 -0800 (PST)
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
Subject: [PATCH 14/17] rcutorture: Test NMI summary field validation
Date: Wed,  2 Dec 2026 00:18:12 +0800
Message-ID: <20261201161815.1637481-15-kunwu.chan@gmail.com>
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

Check summary field syntax, sample totals and callback counts,
including decimal values beyond awk's exact numeric range.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 5a3acea8c60b..2a37d9a25747 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -73,6 +73,47 @@ srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
 srcud-torture:--- End of test: SUCCESS
 EOF
 
+check missing-callback-count 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check duplicate-field 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=2 callbacks=2 calls=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check malformed-counter 1 calls <<'EOF'
+srcud-torture: NMI coverage: reads=broken samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check negative-counter 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=100 samples=-1 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check invalid-too-old-flag 1 both <<'EOF'
+srcud-torture: NMI coverage: reads=3 samples=3 too-old=2 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+check excess-object-samples 1 readers <<'EOF'
+srcud-torture: NMI coverage: reads=1 samples=3 too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
+# Adjacent integers across awk's double-precision boundary.
+exact_count=9007199254740992
+next_count=9007199254740993
+check large-callback-count-match 0 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$next_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-callback-count-mismatch 1 calls <<EOF
+srcud-torture: NMI coverage: reads=0 samples=0 too-old=0 calls=$exact_count callbacks=$next_count
+srcud-torture:--- End of test: SUCCESS
+EOF
+check large-sample-count-exceeds-reads 1 readers <<EOF
+srcud-torture: NMI coverage: reads=$exact_count samples=$next_count too-old=0 calls=2 callbacks=2
+srcud-torture:--- End of test: SUCCESS
+EOF
+
 if test "$nfailed" -ne 0
 then
 	exit 1
-- 
2.43.0

