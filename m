Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869510;
	b=rXHVpPEEKrNR1zEoXWMenq1C7QFax8S4p5VlyBIO+dkFXb+/mJ5eFj2noKFclW6V24cS
	 5KXsnHm4kCC6i+JJ/RKGJcSucTdZOn0dNKFHqJJQvPN19+aqhqNalyQaxaA1JlwBTrPn0
	 zCMowX/Y6S3F1AZjlbZ/kWXjek15KsDMAtd/Xh7YB8JasgfXN0be87Ve00W4RoK0OtI+N
	 FPBMGp1ym6r9w39RKOpOefZ3bvPzyrBF0UF6vS78N6ai67JBwOyGn3J6E4SCEhDgJcUaN
	 tXB8YBj2bkIgq29586uhhRSDeJ/jO5gCYUhaVu1t7BBNEcF4tAbLEsFe1R82Ja33B7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZyVE1hytvO3HenCkbTtbDWM7cGUveKtJvVzVFQaXwWE=;
	b=ytwNKdiIXZHHTl1X90q+4BWYmZi4As/oi5AFBGTjqH7z8FO5hxI2dWXvFOFcU2JuIMCI
	 VFFVkQ/lmIvxwmD1muAet0O7hEUlddmTaThYAGAej6gbbULst/A6yt42cMVAcOG/TCJy+
	 X60MIK7A3aja04KGF+1Q5IrEMIMHbCwo1tYKJpOuse9Zls9DKuXoQEpe7OTafT71v3bl8
	 ZTQi6M3lcxxqJ5/eV3oO5B0oL0GZGwDir7Wfbq6cavLk2FmRnp0dIwskrCSWXls9TU7F3
	 GTnPQ2C5BMXJrQGuiSbWbjpMsCmIlosAg4XaxTAfAx24SdbAWpfmN7I8ssCjfJ2p4EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCZvyDYm;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D6DC606A333
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 16:11:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D6DC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nCZvyDYm
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso3177353b3a.0
        for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 08:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797869509; x=1798474309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZyVE1hytvO3HenCkbTtbDWM7cGUveKtJvVzVFQaXwWE=;
        b=nCZvyDYmMwim4hALkeXe4UGgYiQMGrPbGhRKWnQe4Pp5xB1OMmzDTWnmR3hNRsXNVC
         3duyEBMru1JgjC3F6sskbejFOLm1x8PVoeuMn3rFd3KEA1bF8e5xReOLg6FSvxj4UH1n
         wrAVg895/SAGjwHzpVg8iY42AibXsYHj/EZmuNU7v9EDO1SDmj0edddfdQAp1w859xql
         6M1we3wnEYJZ7t+Rs+wgfIuUGIsAs/AFEgshTuC1M1yEQOwdjzT96PnBU5f1lpPug7Kx
         QkMQMsQar6s0hFOjqbixV608jU4OyexVyI7rKy9wP9qUEqmT8DRdZ7Sg/RUxOwZXOvKr
         tStA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797869509; x=1798474309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZyVE1hytvO3HenCkbTtbDWM7cGUveKtJvVzVFQaXwWE=;
        b=mh67bP0AMEB4MlMb8xWY0HQykttX4C1Rinmg+lfy0PfanAEa08EJfHz/Q50ZkLEutO
         qivrRuYJw3P437VAD8GjUR9oiqkFfb/qFHUv8Y4ueo7OVddU8BKQiWr7JF58OVXZPO6z
         iYLAYGy7NTlSSTWONFCJQfE+/MOxLHPZzdxfkjUcr9YIIoZiYXzLDy7Pl0ssRqiHau4D
         Kgkiw3bsSlnBbiPuHvPxljMIXSL1iNpCRqMvUATu6KUFA7cfqeWsasU657UFpMsxGEwe
         rSs7w531a6YKHUGApyJB6FEAXv7ECMfAN6ecGFxEKW/4VgmBYLdTDH54WvOEIBY+UOXG
         k05w==
X-Forwarded-Encrypted: i=1; AL+hErGJjzlo278XLlOE8YbP5wgEYDLITQ7iOR3KAdXuz+cA4LEt91plPn6RoGq47HoFOd/RjIQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHL4M1hkoH5MHBWQV/+muw1ohE6sX4vGs+Huut0h3HQDFRdtBFV
	/9wLUxERIelw57iFkouso3SsKh/IleiKNWu8CZUjPVs6Z9OdtYNE2lsg
X-Gm-Gg: AZFdTZe2SthQqCEl4t1zK3H26/qWstVyu2WRUS3g5m27q2AW8UJmBoxejfmcR3jk9ye
	/Nx7qx4bNWURY7FASamKw0Yui8sDVodpLcIwmPwvxZXD2s/kXSEmtxCbulId7PZna/zJw+iPuWs
	Mw96n+h45IBiT0CMjCZNUXyWPc3ApJ/RQOn8JD2/8Elw28EQwVgiC+nGGMfTDhFsBzfY9BXoBrL
	7m4dIWdmzd1hm/lP823jlu00yfRSvjAW6106bw2iKfosX/OqtFb205r77NePnD/PUSj51ljGL02
	wOeGHIZI3M0Y9lKfZk//phMW2dDRRMHnpuzH+5mD2OwlXf9iSay04XTAUQa710j8jMwzIyN5yMS
	Iothy2krbRNqTLChJR4BqmlaWZjCBZNVPJqnrkKxpF9K7610yLtLsJsgkPK1F7I6CRepPaS5QgS
	C1cBnnMd26+27ul/E/tw2EUUAVLZfwBLM8erL2n8ShTEgvB+StLEE7exELpVstHle+TO/5Jpphr
	qEdR31vRQfo7DCItYnjGkgVkbBq2HRE1yF8X7OUQaR4Cyri+QgE+zLFzzY0GyDSNXcCoFJpHPbX
	l+7PmGXVD/PE+mrpSscqA1g47o/PyZTXykwaSCfdH8UA6UF2OY4eqjnrOMz4VsVXqYmyeHapihD
	/8mvRRDnu2lhqH462KGUpWNR44X9eoUGNqv/63NIG5q1iM++a38cdjcocVluyTgzhOwpkfJxiP9
	hH31oKQiHku04bDH7fyqjx7mwHDttLlk4Y75Umb+d9
X-Received: by 2002:a05:6a00:4aca:b0:882:d8c4:17c9 with SMTP id d2e1a72fcca58-8f246d8c033mr5361105b3a.23.1797869509255;
        Mon, 21 Dec 2026 08:11:49 -0800 (PST)
Received: from kernel.. (61-228-127-183.dynamic-ip.hinet.net. [61.228.127.183])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm5973591b3a.12.2026.12.21.08.11.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:11:48 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: paulmck@kernel.org,
	josh@joshtriplett.org,
	joelagnelf@nvidia.com,
	boqun@kernel.org
Cc: rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com,
	jiangshanlai@gmail.com,
	qiang.zhang@linux.dev,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org,
	Kunwu Chan <kunwu.chan@gmail.com>
Subject: [PATCH v2 2/9] hazptrtorture: Check reader task array allocation
Date: Tue, 22 Dec 2026 00:11:16 +0800
Message-ID: <20261221161123.1111643-3-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221161123.1111643-1-kunwu.chan@gmail.com>
References: <20261221161123.1111643-1-kunwu.chan@gmail.com>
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

If allocating reader_tasks fails, the loop that starts the readers
dereferences a NULL pointer.  OpenCode spotted the missing check.

Set firsterr to -ENOMEM and unwind before starting any readers.
Allow nreaders=0 for writer-only tests.

With nreaders=4194304 on x86-64, the allocation failed and the
test reported FAILURE.

Fixes: 7fe384584d73 ("torture: Add a hazptrtorture.c torture test")
Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
---
 kernel/rcu/hazptrtorture.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/rcu/hazptrtorture.c b/kernel/rcu/hazptrtorture.c
index 951583ceb3a0..46cf74c891d0 100644
--- a/kernel/rcu/hazptrtorture.c
+++ b/kernel/rcu/hazptrtorture.c
@@ -915,6 +915,10 @@ static int __init hazptr_torture_init(void)
 		nest_acquire = 0;
 	}
 	reader_tasks = kzalloc_objs(reader_tasks[0], nrealreaders);
+	if (!reader_tasks && nrealreaders) {
+		firsterr = -ENOMEM;
+		goto unwind;
+	}
 	for (i = 0; i < nrealreaders; i++) {
 		firsterr = torture_create_kthread(hazptr_torture_reader, (void *)i,
 						  reader_tasks[i]);
-- 
2.43.0

