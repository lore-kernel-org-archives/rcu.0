Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002596;
	b=S5wRLKW/jYlbS5V/Bz/S55Y67cCeCq7Ru2hOhLI27A7+nrP9gwB9cKIdBMqd3ap//Dsd
	 7lKqXw04T92IhsRW8cZWPwgo+KWbv7iz3Es1/nFRyp9E7SkpHvuXCe/qcdGNDe5xuczoR
	 xXOAHMtQcR8N2eEDe/8DILdMXvjo1CvV563z8wIUjhRvRmH9gbb8/kwcqxb4W1mFmYhgF
	 iOPu5VxdCLGDog7V+KwFu683wMzrihT9VN2JUq4dX9e637/4PdbnXHNxa+CiANfK3N1i1
	 d0/Gp/Cm0/kuYfazzUrzMuALhv1FhCbpD3on/A9TEbC1B8gwPk6/I2v+jzw7SYWWYjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002596;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CQB8c4x4Vra4XqamqjRN4/Kf0bfTqJZEaxzJ/csFLTE=;
	b=wHwuMWpwHt0zrY86Zgd+onnKwOs8G4LDc5QWSpEJCyCVtIMVpg5iBL8jAe/6a4D9qg/g
	 l7vvxEqjKhAUmeI9sf83KuKYcWkPTF92mOZXSbYA6Xo0mpPXQoycVPWNw9KcZPJK/C9VK
	 tPxRqkj2cN51at3/Rw5j6YmM6BWKssX17z3LmfbwNVU35m8ItZWEITZEZ/OA7+PgI50Br
	 TsVBZvqvQZM1b9dcbFf+WeIMPShdEMh10xBHLZNwQmcGoIgo0tJXkj8rhfRMBtXD8onVU
	 /Bm7QEqxE5NZDJxgy2y57kBIIvBWbpDl3XnEKYG7TBZ6eEmVGJCAd13sfa1F+cpZqRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vtrBKci8;
	arc=none smtp.remote-ip=91.218.175.201
Received: from mta0.migadu.com (out-201.mta0.migadu.com [91.218.175.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455CB606A325
	for <rcu@vger.kernel.org>; Fri, 11 Dec 2026 15:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455CB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vtrBKci8
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=in4TcQ56H8IRwVKhLgTVEyN8Malb3b4jEwKsSNfC/DI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797002592; v=1; x=1797607392;
 b=vtrBKci8SHYrXRB8623U95zXCUTh3Wp+Smp3nhe2aw5MBYDAjn2FAraD8zq6XeRJcyfjnp6g
 WkqvDOfCVGFKU5jWX+9HeqH9PqM4E+dwhcyTnuQUeXyPcZwRyn6Wz/Gxl9bsdyH7SLq906Pc5xf
 /MgcfFhnNyKeuzINwM98eVc4=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a13b9100067e1140;
	Fri, 11 Dec 2026 15:23:10 +0000
X-Mizu-Trace-ID: a13b9100067e1140
X-Migadu-Flow: FLOW_OUT
From: Zqiang <qiang.zhang@linux.dev>
To: paulmck@kernel.org,
	frederic@kernel.org,
	neeraj.upadhyay@kernel.org,
	jfern@kernel.org,
	boqun@kernel.org
Cc: rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	qiang.zhang@linux.dev
Subject: [PATCH] rcutorture: Remove redundant fwd_prog_tasks NULL check in cleanup
Date: Fri, 11 Dec 2026 23:23:02 +0800
Message-ID: <20261211152302.140098-1-qiang.zhang@linux.dev>
X-Mailer: git-send-email 2.48.1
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

The rcu_torture_fwd_prog_cleanup() checks "!rcu_fwds || !fwd_prog_tasks"
before stopping the forward-progress kthreads. however, the
forward-progress initialization assigns rcu_fwds only after both
rfp and fwd_prog_tasks have been successfully allocated, if either
allocation fails, fwd_progress is reset to 0 and rcu_fwds is not
published. therefore, whenever rcu_fwds is non-NULL, the fwd_prog_tasks
must also be non-NULL.

This commit therefore remove fwd_prog_tasks NULL check.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
---
 kernel/rcu/rcutorture.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index d56f168e7faa..40d164aaac83 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -4297,7 +4297,7 @@ static void rcu_torture_fwd_prog_cleanup(void)
 	int i;
 	struct rcu_fwd *rfp;
 
-	if (!rcu_fwds || !fwd_prog_tasks)
+	if (!rcu_fwds)
 		return;
 	for (i = 0; i < fwd_progress; i++)
 		torture_stop_kthread(rcu_torture_fwd_prog, fwd_prog_tasks[i]);
-- 
2.48.1

