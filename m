Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.76
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798191376;
	b=5KYgWpoPz/i6foR/e3IQS456j1Qx/k3t7giDG1LuLN0MkZe+kVh2gjtBVKn/c0vQ1Vqi
	 xnP9ouYJSWruRRELJ3ZJYJ8YhjT9Y8mXrFIn2DaBgF7OzM++wbHTRn+MsO4RLnjhVce8v
	 yNvY6c4Gkm2li+Qoi7WV048ERKLOR1u/ouKTlD0v8dN2KZ0cQdPaCplBJ72p+cLC++31X
	 wtqhx4izG2Q4Pg06btFipkUMTUq40dhsbeeJNCm+qMxNBiMo04p3NyoIfihf9al+vZjt+
	 DdPBweKAY95fJHRr0kdSRFJYpbSKwiIFvTutXqYkuT/Np1TlqJVSB3GuGf90F0OSPDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798191376;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer;
	bh=8TPcQAhPjUUE9YDpSlKySDuvrc7ygSWyTTyPcPgqmlI=;
	b=xkPBvk13tIGwCKvyLUoG9A8EyryRPWP6I1K+i2zTQD1eW/Sl1p1Ly8E1HlPloJvU1NJI
	 ezkqMLi2ybSZ5zSCDM6oLV5mR1WD/38gepHq4+PCn4MUh6s3uGBOAfh8jgY25O8w5ua/s
	 rTuzy1QKMABZ+hCvtd8wQX6qsSs82eotnvlCn3anoXFrCmyI4Tz1neE8njMGlw3P0D5wd
	 1IRx1KREH/UeK68D9CK889+o3z8eME4IVpj/LqpTjDfwL2TD8hAlCFOrxGC3bqwQUN++d
	 XfhkjPjdA1F92yb5mo6kh7SMAPSzmdsvtHZ2cIgSRqmuAU1z5ooPWietTUlcO31Yd5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dRM4TCB3;
	arc=none smtp.remote-ip=91.218.175.76
Received: from out-76.mta0.migadu.com (out-76.mta0.migadu.com [91.218.175.76])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0C3606A31A
	for <rcu@vger.kernel.org>; Fri, 25 Dec 2026 09:36:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D0C3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=dRM4TCB3
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=43PuvsWu5TQNtbx0dU16tEj43u1tLhIcBoX8wWGkBzQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798191374; v=1; x=1798796174;
 b=dRM4TCB3fj5ucET6+AMbvmZYERuxe/JZnYJeE31QGIQGFHbOI4I2eNFYpixIxmmccRa6tmVw
 crgavAN+BwMNbl+Bwgg+jgohCdzm670fMprlYSA8f+pldN1cbnJ5MLDcIRQUB2WH9Qz6dUYWnM9
 WNXp2mdoTC25qniM+wTiv4Wc=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 04dd3aa974f19092;
	Fri, 25 Dec 2026 09:36:14 +0000
X-Mizu-Trace-ID: 04dd3aa974f19092
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	jfern@kernel.org,
	urezki@gmail.com,
	boqun@kernel.org
Cc: qiang.zhang@linux.dev,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rcutorture: Avoid creating the updown kthread for zero readers
Date: Fri, 25 Dec 2026 17:36:08 +0800
Message-Id: <20261225093608.3904-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.17.1
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list

The n_up_down module parameter specifies the number of concurrent
SRCU updown readers to exercise.  However, rcu_torture_updown_init()
only checks for negative values of n_up_down, allowing initialization
to proceed even when no readers are requested.

When n_up_down is zero, kzalloc_objs() returns ZERO_SIZE_PTR rather
than NULL.  The subsequent NULL check therefore does not prevent the
creation of the rcu_torture_updown kthread, even though the per-reader
initialization loop is skipped. with no readers to process, this kthread
repeatedly scans an empty array and sleeps.

This commit therefore make rcu_torture_updown_init() early return when
"n_up_down <= 0", avoiding both the zero-sized allocation request and
the creation of an unnecessary kthread.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcutorture.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 7f1c42e30065..cb4141c8da00 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3183,7 +3183,7 @@ static int rcu_torture_updown_init(void)
 	struct torture_random_state *rand = &rcu_torture_updown_rand;
 	int ret;
 
-	if (n_up_down < 0)
+	if (n_up_down <= 0)
 		return 0;
 	if (!srcu_torture_have_up_down()) {
 		VERBOSE_TOROUT_STRING("rcu_torture_updown_init: Disabling up/down reader tests due to lack of primitives");
-- 
2.17.1

