Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278579;
	b=04RhzZH8UEyjr1NCuNpY4jOZa2jMobehcp8Nz7CeQhkSRV/36GxqFPT+vK1Awlru3DHp
	 gxqPdw/IATvrvcfCnHQB+D7a89GAbD/FGeRDvCHiicxTCv1Cwq8VUWSSAq++1Dm2+1L3x
	 UnhCZPLerPD0wXJjjKsGf49/h1oIjz5DLYPW/Twok61VhP3U21ONpvd7epNdXPWBr8/lZ
	 r2CE0if8YvV0dRxIBSMzsOZ+xVo+HlRrwMeLLJKVaQzXX1GOtXjFbxQpGATYX7r+cF367
	 QNhNvNCE2sODRrjLN2EN5BYPcTjFjauttQf1TdIW9YXOaVPOdRqm2sROUtj/KL3qTQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
	b=Obcrlg5YQWFNiD+eZHcgjX0NHcpUyzqcjGzZEegxm4/Z6WPE6nCbfZUIozGiizJPTCdC
	 tylKIamrDM2JP2PdowO4BR+uR5oNUmD+rjC16Hag578QpXqJiQa0jQuUlQvuZB9+3nNnb
	 px+1IuzIjcn5Tch8vG4nQ6xY9sulTCbN0LSqnRO9u2g6e+g6HiAtEhwdQhw8R95XIKKiy
	 NSX9m1+pebyfxRqvzvoP+wt1G1g3bjkrXHDBMUQVDz3WjrFgKMZej2uX0tVTz8GxgT15b
	 Iv4AWi8Sq0407HwDUtpJ7qe4cNBmb5ti4JOJcJ1+3M6SyTTY1vt41Jd/qaPHuL+BFcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1iZ5Fer;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E0D606A320
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 09:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E0D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n1iZ5Fer
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so16241975ad.1
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 01:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278579; x=1798883379; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
        b=n1iZ5Fer7OY6l3GnQXE1ji0QtqP1ai/DrNFGRdYzXeA4ZxFg8v5mXH98VFerYfzOqY
         JJa3/tugFtpZKRr4flc/KAZPgolbIDuqaQWGtqpzdM5vHZIBBu6eLlfLkOPwuX5c1xrH
         BxAu0zirS2gf3YakVMZ+xTWn45Q/08SGttsb4cQqrP5V33dzEoixNnUDNQPC4uXmiHbS
         bwhHqkjwZXw1Ufh6Rsu+SDfkao5n74X5if0k0a8nLUjKxnyKeJFuDTSeib1Bzh6yEpvL
         3U1kzYFKtNLZSWJ4RZqJGEtD8xjxyGunPtmfBIESeli6JmF0UoE09aPZk9oFODRKuxb1
         9GyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278579; x=1798883379;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/YFWnV8iZbo5O8U99osnA5U8EAbQBpZBJVy7+GS1r9U=;
        b=igKPmMowmnKxHJRdzWEY7xUqCM6RrwiJIJnk69TuMbsI0gGr/KjZuWT7a2lXtU0Vo8
         njEoRFKm5fkqCd1XK1OTGPcdJvK11ZS8WLCkw4LdBPfeFQaloaCrEbODIn5cKBtFkNcH
         CatjQHjrXQYnlRHl/bSKFGAA3HZtbksSMqAsXW6fOFIQkPStFk42cnChdGBicq+wr0Nq
         UiHm1LT/37d2cTxuGsEwdUPCq7Dfm9weV4L1eTCBlYS3UZImDEk+7j43qwEiqGYH8f+b
         kBi31nY20XcKYwxShfhIB9r8lPimUVW6KA8dtPcEwhFcXphhldCnPZLjWCBRIjFnQNzU
         +3FA==
X-Forwarded-Encrypted: i=1; AL+hErFAZeZO7Klqp1FyAweY3AWQ+hJ4zA8ceRIemD4vP2Hl8o9jGsbxC9RfHjPflq3+YVmb+9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSF/gQR07er6I15aXPb00nb6c7B2zStkAsKEFVbWkThMQUN+MT
	Uj5fHRJZXKatn1qZuX1quAqJS/Mg7cXh8sHfI7fbvoOtB2ktXL0osYywYABpiconS00=
X-Gm-Gg: AZFdTZdWlAUnjnKaZo/cbEW9xoFU7I52lBisuI0Vj30QTPmuLCQe49r2PrCMvELguEF
	6LDJUn5TzUwhMkIFYUeE2azHqCsDOXJl9oneJAxTAobPmmpl8NXJ0dzSFX7pB86t1yvsE29qhQJ
	ZcnrbACFO7i7kDQaTZ+Q2n59qoOPH4IcZoj67iney/rQEsVxiQIr6mIbso8KbEKFPRAM9jPx8bn
	9uoJixpLZpBw5Y62F5ICrxdhktzPbinYDSi78mo6/srkwAk3xxoS72cc51yWW1Aa/j+ak7qZS0K
	YldCK3xKKs9jgqsOIDvYp33QT29q+DzsFyI5F+6HhFhpctCxrvAHk8RyZ6j2NzXDjnrI5tSQiDP
	ZQXu9TeF4kJ7DfLk2iwJGuCXqv0CaVNGsXazEnUr6GmPP+FERaOLqeiNp2EY5ZG4VZCIkUFNhNh
	/guE+Ecxg5At1tR6wkHAj3UFqROKyk1i6lDWO8du2+3k17+KoIh+ke692GF4I7wNAwxZcKpC3ek
	pEY+dyAos2JsGxjstMjM//tszNKFGK5CYXh36MaR8CfpBV8UT8vmKk9knMxj7iK+iEYNbuDhcHL
	K7LKwIKyLS4U6kvoyzGvbR61Gc7EaFSuI8mZ+c3nTrwHQOoYqJWyGR3P3E7mwZNARHZ+N1+89IZ
	kYJ7EUQss9WgIfFOf7AnpahqQDnEp3eIPQZ983phXshpqTY0sAi4ckFaXZSiawMOj
X-Received: by 2002:a17:902:d4c4:b0:2ef:da34:7573 with SMTP id d9443c01a7336-2f765888986mr105689245ad.13.1798278578792;
        Sat, 26 Dec 2026 01:49:38 -0800 (PST)
Received: from kernel.. ([185.220.238.42])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm108568085ad.41.2026.12.26.01.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:49:38 -0800 (PST)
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
Subject: [PATCH v3 14/17] rcutorture: Test NMI summary field validation
Date: Sat, 26 Dec 2026 17:48:02 +0800
Message-ID: <20261226094805.1081268-12-kunwu.chan@gmail.com>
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

A malformed summary must fail the check rather than pass.  Check
summary field syntax, sample totals and callback counts, including
decimal values beyond awk's exact numeric range.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 .../rcutorture/bin/kvm-recheck-nmi-test.sh    | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)

diff --git a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
index 6d170bd64e096..30cb68094e296 100755
--- a/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
+++ b/tools/testing/selftests/rcutorture/bin/kvm-recheck-nmi-test.sh
@@ -76,6 +76,47 @@ srcud-torture: NMI coverage: reads=3 samples=3 too-old=0 calls=0 callbacks=1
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
