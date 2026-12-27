Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798409319;
	b=mQJE+G8aOJU2Np4HMD20McjUr+0gjcftaQTToLw6+523XcD1SGf5gh9LWqDwALMmVpdV
	 wFg4Ey6HJoPFqOJmtw/YW+gnGzBtd5qpE1KfTCSGi44H2NHKCv8KzBlb+LrmMCkXuZSGM
	 4K+rjQYVfDXEUuvMMW4gOCk7u3jMyeayP9yZrMaGhbozeXG6lwQCx12Bfl/hyq3HK5yx8
	 xkyT4Ma49IfANivItz6rpGZ8eM43BKZySNO4rSDmjmsZoBXSsbr/ByOGnFAKHS4t/TXSN
	 04jmF0zL+11qTgG+CeAFpTts7yz3aXc3MO7bhqB2OaPD6xAsuC/0erfVwWNFicJPF9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=bF/xzN+B+8KkEbmIR0VCzES/6YdCW0182//VckKrt6E=;
	b=NFljvCJiqE+PsKW5v9fvV1CoyVlgOtyNSbuM/b5Dbke2SI82Noq+hq8DqX07mT+T2xs2
	 RdJzVM+EkEzj/KAC/CuEsFVBJ8CasBcHiE2wknAxRN3DsPNMtZbzGn6dyO21EGaXM7yoH
	 C//SnQ6hKQmOn6uFT4R1EP9/pCO+kF+F+uTvc2SB4qPUacQNRTHHZHbZW7qwEilemSZfR
	 5Jh5CxdqeuXS+j70AYWnbHuIUb3CteZdvrlpHdSgWaLTgE7Zc17UybnDZg0sn9x1aOZzb
	 Nw7kwG6d6RnzIVyvG5z9+8kuxiu+NITH8JRN5jOfWC2RvNAY2e/aLCMANsL7FmCjBfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0UR5lJn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C92E606A31F
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 22:08:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C92E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0UR5lJn
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86652a70a63so3269130a34.1
        for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 14:08:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798409318; cv=none;
        d=google.com; s=arc-20260327;
        b=W1+PEQGypcYmWecxkzVzxt3h5nkrGKLyZg1kQquhtnR/CIoyEAhpeOb5tAUWYQoT4y
         4pOyOvFSQldFxvg4tYV8fpFDXk2kYyLzAhUJtCALpod1UVHWj/HWBa6fRXWdqRRfzXbc
         Ft6pEU2nyUOvKB28tz7kvNZpZ4ZmnkHAAqQa++hnn7MoZOgCMpHVbZ+6xBe9dWKtkTFT
         ZBnveQC0wnRg90sZAoKH1AY2l4lNuCWZtbtXuHqmPKr+xQZCoLxXZwVRSoqs/4APxOsk
         dS4E5Ln+6aaWKqmlf/pGeIgh0Ub/LHko6fXL3DAesWtS8xxqlQgnovMYEwtt7g+kfux5
         C6Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bF/xzN+B+8KkEbmIR0VCzES/6YdCW0182//VckKrt6E=;
        fh=XaWWKe9IXgXgWSXrcP0JZnRqFSXpCLKDtJLP6hW9qRM=;
        b=lAUrb8OCYvJ7UjdRkZk2Q0zZzLROsc9bUuQ1BErS7wREuG6hc3DIs/Coy6A+FZYi30
         mmr4kbYRA8+NFIOZ9DqnYC9MFHMNM+N+/3BnGKD5HxeEj9ou4EcnJlH2HMg2f/IV1M+o
         /8SB5ge0Y3h637m2YnQ74/EM4bRCItXX1vfMEv0Q5T1AVTw69GAcLOGU2ZTDLS4SjoH0
         cYvkFsWq/IvuD2SiljT8jHRqvYlhtxfDocQhEnlWgxtSnl0i9++6AcQYAr8+ZYn44LK0
         PFzPLHviTxwxt57nYef2U2xCmbomIaJwSxxm2PCv7jLZK8dkOU2QCgU34M/wp7G2qtfk
         s5lQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798409318; x=1799014118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bF/xzN+B+8KkEbmIR0VCzES/6YdCW0182//VckKrt6E=;
        b=a0UR5lJn9pDvl91yVbYW+kIUb5GJNXHtajyKI72SKPo8eKodIK3AX9GB+c5ggKsbar
         fjiYIwfaqz0DARDkPEUugcjAc0YzEsNVREC5Uo92ZpUfr6XuzKMKlozeLoOyoqWZVXl9
         Vjb6XcN6dCa13IB0PTmS8LOQ+M4OWU2CadEvs3O5dkmc8WsFk1wyUYhINCXO4NcSM2iR
         I4N771u0CvduRFy3ZUi7TxTw2EhmS6lIvN7+Gg97kG6kKEKZy9zE/8hA8HKdsAzabf/V
         H3mSJw8Ebq1stIbLhojCF8rOmS4lT0TMDUrEFLCATvc1kVkZgGlLT87iQDfSvDKNETrQ
         VeOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798409318; x=1799014118;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bF/xzN+B+8KkEbmIR0VCzES/6YdCW0182//VckKrt6E=;
        b=ywDxHGno89CYft7pbGol3ejttXaE79L03XdiCwWLepFLRu1phHcWbBY7MXU3f1Ul2e
         Uz/RJDdu07gexN3NQuhf4Vd25jQ8SvnkBY4Dt+xq7zqFNOTXTZPLeXSOQrkR+ECKASF4
         UHTDaJZCie6G80zDlhXDBkhLXt5CtqCXinABaWokEJDXNQSS6tXKKtZfWgf69YdApsK+
         l5HOitBXgRslgr92j8CHafo3fSKdNVKg2uSToIb9OGF2I1MTQLlDLNCA27+Ph7X2rdHt
         YKG7JZ7jNjAntad8qMDI/H1Dgh5WnvkSyfuDNZ+xR1GTkGTyxPpFXIC4Xguesm2OYiDZ
         1NKw==
X-Forwarded-Encrypted: i=1; AL+hErGxDT1QUOmIQe1Y3YVaik2C43Mt8BlhbrZIL8Ymxww2Ql6GatArUsGDe2dRbsfu3e/4MJU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyNHsE2EfT2p3gp33dl2GghnzQnGj0KElwDbYu60a01BPPAdN5
	eDjNkSV0z86d2CI+jWcDNYj20QoJFE4OXKVtSSaftBn1MdsyV6cH3d0t/2+yI9f7Rpf/qUxFYdd
	r0cpV1odndXSeawjHzjHrYTsoSNxT9bA=
X-Gm-Gg: AZFdTZdL1mJxFXz1zZiR/HrlvXN8XgSz7nvpN1eCyRkT7lSLQRCah3xGbg5Tfl45CTD
	UFYBwbn+1me/VZ+KS4+qob29h9W4w6WEsLjonLVfYOCbBuqwoVP75hkQWXfxRMxAbZ0uwZJ4SzX
	0JL+VsLYtdNcjfAnqMHklp6XeLN/qYMz8Zu7+BZx0qRZjbvqvnQs59+SUu5BLI3tp3dLSTorDTQ
	GuMopDLmsrJOPEDHmXI9lP3gg3uOAvvIu2Rr/J9aypi8DaIIO4OWmkUMf/v4mzJvWLLct1cXvCj
	e2JWMgYeF/+aBL1R5TFAlbx/FrkmUzsPPc6A8TPRry/uVAQSJfszZJaYHppl7j9YkVzq43yKQbO
	+0FGz2R14jePARRi/FOqygt0uWPUxlq/NYiTds4iZfg4TApkxz2JHL8oWCD69biTmUjSrpRZp51
	/F/ruOlSnixvnOPvVot1IVv6PtSeC75uY32XJvz9xx1zt5+jscgL+tkDLTITDoXs/K1Q==
X-Received: by 2002:a05:6830:4391:b0:866:879f:f6e2 with SMTP id
 46e09a7af769-866879ffc0emr14804537a34.5.1798409317913; Sun, 27 Dec 2026
 14:08:37 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com>
 <DNQ7SA5GLH9X.1RQHMSYG5UXKS@alps0.migadu.com> <CABXGCsO_4gEkRERQpLub0EsFV1ScJJoBseHp9C=cjmovQ_6UDw@mail.gmail.com>
 <b37c3e9d-0f81-4b64-a9c5-caa954b042b0@paulmck-laptop> <CABXGCsMj6aweFZ8B7a87S5xUFqScYGsgPfqyBoPP8tZvQ5zG3A@mail.gmail.com>
 <54f90950-d0a1-44c9-9cd0-e2f76d187e63@paulmck-laptop> <20261226235058.39847-1-mikhail.v.gavrilov@gmail.com>
 <95b0ae3c-1fd9-4bab-984a-83ff91a2164a@paulmck-laptop>
In-Reply-To: <95b0ae3c-1fd9-4bab-984a-83ff91a2164a@paulmck-laptop>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Mon, 28 Dec 2026 03:08:26 +0500
X-Gm-Features: Aa3M54rd-zZfOQF1rmz_AnYwODmrIe4uwjn9myqiVR78jG7ZARSAef5FuOkJkGI
Message-ID: <CABXGCsNcY=TK3OZJVrRCV9mauVFB4cZVCQ3-5=bhK=7NLWMN=A@mail.gmail.com>
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq batches
To: paulmck@kernel.org
Cc: qiang.zhang@linux.dev, rcu@vger.kernel.org, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lai Jiangshan <jiangshanlai@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 12:02=E2=80=AFAM Paul E. McKenney <paulmck@kernel.o=
rg> wrote:
>
> So there is not a huge benefit to pinning the rcuo kthreads, though your
> "ns per callback" measurements suggests that there might be significant
> increases in cache traffic.

Hi Paul,

I saw more demand fills from the other CCX with rcuop unpinned
on my Ryzen 9 7950X.

I ran the four AMDGPU clients on CPUs 8, 9, 11 and 12 on 19ccdec18fd3
with rcu_nocbs=3Dall and without my RCU patch. I kept the same four GPU VMs
and SDMA assignment for eight 45-second windows, with 5 seconds to
settle before each. The order was ABBA BAAB. A allowed all CPUs and
B pinned each rcuop/N to CPU N. I left rcuog alone.

I divided the sums of per-thread PMU counts and schedstat runtimes
by the callback counts from rcu_batch_end for the same threads and
windows.

                           Other CCX       Same CCX      ns/callback
                          free  pinned    free  pinned   free  pinned
  rcuop/{8,9,11,12}      0.754   0.153   1.754   2.422    182     143
  All 32 rcuop threads   0.748   0.317   2.076   2.593    185     161

The first two pairs of columns show demand fills per callback on
Zen 4 (event 0x43, masks 0x04 and 0x02). Same CCX covers the shared
L3 and other cores' L2 caches. The PMU counts include interrupts
while these threads ran. They don't measure total cache traffic.

All four worker queues saw more other-CCX fills per callback when
unpinned in each of the four A/B or B/A pairs. Throughput averaged
211,951 vs. 210,684 VA calls/s (free vs. pinned). All eight windows
completed. I discarded a subsequent experiment in the same log
because its SDMA assignment changed.

In a separate run I compared two placements for each worker's
rcuop thread over four pairs of windows. Both placements used a
different core, either sharing the worker's L3 or on the other CCD.
On the other CCD, both runtime and other-CCX fills per callback
were higher in all 16 comparisons. The cycles/ref-cycles ratio was
higher in eight and lower in eight.

So I do see a locality benefit here. I still don't see a reason
to pin by default based on this workload.

--=20
Thanks,
Mikhail.
