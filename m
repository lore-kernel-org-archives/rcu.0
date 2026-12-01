Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796141989;
	b=nuuoI1qOiAfWlLbzVa39Y9xEHWdjIxgi7+AjYIdoK1H8FE2KD0f5lPEYbaz+4t4dwu/z
	 SPmb/i/vLqPNJFu1qY2ezwSJ4fDURC5ld1wmQFFNmukzJY+42vvdXisnHRrXYi3c5vX7J
	 s+2ea6j8zfFyp9y1SO318RvGmlkssnMJNxmO6CdVpWkaQeqov0Y0Y0OniMQMjF5b0M0Q/
	 88AAKKSfLgcHjkiPO/L/TVfvG93tNfcubs0PfKb06BSlUYLGEdV7YU1mhSWkgmoYbtafP
	 cpDbfcMoLiIJ9t1IHPBbaEZqQVq5Jk+mpG4Tq+7h7kXq+TuBlaAwyYfH7dYpWa59ljA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796141989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmFMdhYKqV5a/0e65pYBsxg/mIfZ/tfWCnwPGT4ZFHI=;
	b=Rhs1fDn4w38x6CIUC9LyDr67bf7zPPBNJjT8x0rWDGwINGoxr6CepTwBrS6VqwLjw3F6
	 PJeM2sN8oENOakXV/Xx5tz1iqIIAChWXcFldbI7h4tSlcjpzX9tAqF47JuXjtrRVmv61J
	 jfbePSfSUcESeSghMAQl59CJBrrZlNvhgd8hoc00jvSQvWUgFSgkeUchFHeOVxyf+EPrz
	 94fgahHFigXIwp/yN9f0F0cBId/TuSkJNb9qk+nAnok7U8RPvsUpefRy34BNVtEVelxHC
	 gx/advoZmSWtEeSxnkr3fn480XqCT02irBeouZ9Vyr86ZM4UmfxDxTtSXOVlj2R1dCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ3kpOHx;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAB660A5BE0
	for <rcu@vger.kernel.org>; Tue,  1 Dec 2026 16:19:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACAB660A5BE0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dJ3kpOHx
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so22416444eec.1
        for <rcu@vger.kernel.org>; Tue, 01 Dec 2026 08:19:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796141988; x=1796746788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vmFMdhYKqV5a/0e65pYBsxg/mIfZ/tfWCnwPGT4ZFHI=;
        b=dJ3kpOHxDcmZPXJVBwsG/MKS79Q639uW2Ky3poadxP/p1iVfJJpnBpYYah26mkdSBl
         mCS3A+5aA9svO0Y2mbWl2DdgPFHRChBhWhIotSUdXceyREPEk3HjVMtn/USlPTeRJ/5q
         4VyQTOrBL2lRdOkKOjXorpkrU6LkUw//UhCprUXvOw8WOQC+mLT+qTwWHNCk0I7CXDzq
         E1ODosfncqGspSN60AF7ig1b2+OArw2xrP2KkM2+j3EBK9EZHoDMYRoLU236+4Xtrx50
         B/lekoqqq37QzgWgVKJk/9w8Im6aZHzGoWK5YZfxn5U99HbDilQWVNY/fRGbQ0JTQhOt
         2kNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796141988; x=1796746788;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vmFMdhYKqV5a/0e65pYBsxg/mIfZ/tfWCnwPGT4ZFHI=;
        b=S9XlckNaibONDy63qJCkiPHdfEIxxw1Mf9LYjlf5TdJAnh6PQiFfYJCA/dtP5P57Q+
         PIWfNqd5bcHESHpNRlGoHKFavwrPHhMNT77kkqo7CeKzYkNcbs2yjL2KIGXVamEJvFu/
         AWoF+BEY4T4Vx3dBWUoMZWBwKQAXlcJXnSmZPkUT0Hc8av62dMp+mrVNprc6Zzjv/5m1
         W8qr+rFaVg7VcE43EnpiokNhuPQdWX3C6XI8E0kicifJ3pRUqQDOpkhZ/8FMA90q3+zd
         vwWjmVMroPqCnfksNfRMtmLNS7PFTCVwPtEBx6wbXqmWJRHhJcGFTDKwprmeClRPn7Y3
         Wdyg==
X-Forwarded-Encrypted: i=1; AL+hErFlNrqYKC/+zGgjaQWVsmv2nzd65lfxC2a+o8OqQb55p/pqGLK8Omlg+85oDkCg5viW4nE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RmGHrW+Uep180CO23idJbBAVzAFgQ9UmlJzBJVWPcD3JPmvOm
	TOfPwhM7L0GZOJDqhA6alxiopQ6EAwvV7r314Xrjt7lQV1H+At9n5vht
X-Gm-Gg: AZFdTZe+UE2x94LZzNa3b87uxuf1PmjjWMO/pB0qVC7Rxnxh1Ta7HMDVP+zaFjgkL8v
	m4eKpMmqn5LJFPpIwLPK2fgVTx47m3w0UKNEn296kBSTbbwL0e6s6sZQLxD4zdwPLbJKM5f6/0N
	SjDAky3E6cbBn/nIDee5WeNl7f4/m/MlTaLDIpCh57+6Pg7/0ZzphcTVE6ITVcIuEeNNpCr9OLY
	x08ApB2Hj/E9kRGTECCgk+awxYY9SdnG/LmWW5Bz5jai8QLlAEMpDKclTfGD4iYa/aMwkev9+PP
	j1duQDBJ0Ps/8xc2qv5W9GvxqxRrvD4fJyh0Pq0dK1T7X+uWGTbka8//msOojT4R75xUUW/yZ6X
	PmHxIbcv+nNhBeUZ1LQY5+anSg+MOt1gh+LG/PZSLI5vLkkUBHPR+mlEFTsrlgjJyRLiHbD6m7J
	k3lAcA2TtTozSFlyjRS7sTrTnoT3Bq4wKQKsiRI+fThh2wIqiKfwHIKWZQSPfmmrFGW8QvO/znh
	lBdg+ytJ7vJRdtC1B448YFjY12D/LoiLFuvD3PWMjGTjVd79Tupc4bxdO1rmQknHTZ15GAbZFo1
	rlQWqOX1zUgtilv+ESoy1nO9JYybnDIXFdHVTMYFuyckec26R5/qN/R9w7EqnjmA1wRl1Cu2yeV
	mIUdnVUk=
X-Received: by 2002:a05:7301:241b:b0:386:b526:24d2 with SMTP id 5a478bee46e88-386b52636aemr28195422eec.41.1796141987275;
        Tue, 01 Dec 2026 08:19:47 -0800 (PST)
Received: from kernel.. ([212.87.193.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm71632752eec.17.2026.12.01.08.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:19:46 -0800 (PST)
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
Subject: [PATCH 10/17] rcutorture: Use writer wait counts in kernel stall diagnostics
Date: Wed,  2 Dec 2026 00:18:08 +0800
Message-ID: <20261201161815.1637481-11-kunwu.chan@gmail.com>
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

Only diagnose a writer stall when both ver and wgps are unchanged.
Use the samples reported in the console statistics.

Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/rcutorture.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 8b53a68865fa..3b01c2e5bb5a 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -3319,6 +3319,7 @@ rcu_torture_stats_print(void)
 	unsigned long version;
 	unsigned long writer_gp;
 	static unsigned long rtcv_snap = ULONG_MAX;
+	static unsigned long writer_gp_snap = ULONG_MAX;
 	static bool splatted;
 	struct task_struct *wtp;
 
@@ -3433,7 +3434,7 @@ rcu_torture_stats_print(void)
 
 	if (cur_ops->stats)
 		cur_ops->stats();
-	if (rtcv_snap == rcu_torture_current_version &&
+	if (rtcv_snap == version && writer_gp_snap == writer_gp &&
 	    rcu_access_pointer(rcu_torture_current) &&
 	    !rcu_stall_is_suppressed() &&
 	    rcu_inkernel_boot_has_ended()) {
@@ -3456,7 +3457,8 @@ rcu_torture_stats_print(void)
 			cur_ops->gp_kthread_dbg();
 		rcu_ftrace_dump(DUMP_ALL);
 	}
-	rtcv_snap = rcu_torture_current_version;
+	rtcv_snap = version;
+	writer_gp_snap = writer_gp;
 }
 
 /*
-- 
2.43.0

