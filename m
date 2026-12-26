Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329073;
	b=AhpsBqcLS/5ukVsBcLo0I7/28FZfx5fLwa/bmwZZTvYaq8nA4yjBJc9vsBT4uPY3s7OG
	 vd+6suO2X+5F0fmy/QYvrJ4S9C9BHV/5heUJAJKqJaGRWvvlOOM29splLvD2K9pBTvoL1
	 Jbr/cfRkr69W8nbvQJYjg8KiTtPz8NVN6zSuIGnjwRILb3n6BJAGB+TVU6+E5QHz2ln0E
	 ni5pFmchgmIy0mYLT9jjkgKSEItZJ9DOLdH8nauNZ3ABt2G+BDDZJuLoR0jnRvP5hlyaT
	 dGLo7/5Cad74mzWgdsS/aupldVebgiXqeDR189JULP+Z+3i9lTPue1Km6H41ywi5Pbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=58gL2nvWcPJgS+l84xNt0BBruIjnGXypXRso8nH5NKU=;
	b=hIRfOn2Go9DrfFcb0OgfAxGCAs+zsYljTkMbZx2xs0edOlbGj808Z8RX5q3uCKCu2JDk
	 N8mNNMvLpJtgce5aIGW5wpkGgkIJpR7TjH7atvPYjbttqJpuQtkKu2/vAUjIqCJBgrEqR
	 OsWIWSgRcmRuxCL3EUCPz1Q/bcjf7XTJ0gHv3B/FAP5jCLCFoFBdMzGtl3tg40b8iD+ID
	 ZI1NW/qo42FU3Ni7OkiInKsu6jGRhdkiSkAC2R89/0jFTEguZ6GZINBpK9kEvZBquGoko
	 NvbV/HbWJZgCaNn4yuuMZr2wsFS3uBVxhuKgcngUtSBPFv+WbxZAOpY90B/lIRGAmDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZhy7uCo;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182F0606A31A
	for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 23:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 182F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cZhy7uCo
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3c3a4fd24eeso27282371fa.0
        for <rcu@vger.kernel.org>; Sat, 26 Dec 2026 15:51:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798329071; x=1798933871; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58gL2nvWcPJgS+l84xNt0BBruIjnGXypXRso8nH5NKU=;
        b=cZhy7uCoA3APgnQFWezeIgeqC9p0Q6XIUNGVOyISC2s7JCZ1xFWU3rZ7ScxoSBr/1o
         3CiOnjBkZd9JFFEGo8Gdn73His75Pms7uP2UQ6m5bLfb/iZqQsmDgYf0dVHgRio2DXz8
         UBFYgTSg9R9dT9dWC1znhvFnJ11IkNBuN4j1nv5/20k71oRKH5a9LqfnH/tqqwYeifeo
         fTf4ZCIpa1GwCTg4KjtzCUD5NeMJIJGyeo67bCsC5bubkFMBLBLPlZqIRa1T3Bbh028m
         fVNVAAjfNAuuPw51ykt6Rer2VPdR7rUawPzzDNhHKq7MsIS/CRoyox6AWhb/TTGVCfsP
         SbbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798329071; x=1798933871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=58gL2nvWcPJgS+l84xNt0BBruIjnGXypXRso8nH5NKU=;
        b=ePEU3aGeMlbDW+5d+6DVU3k249wqXMAiHNTlXsIVqzcMZtVtVupDUma4Opv2yhLKHe
         LON1Ty++TVQ/EtsxFkNIilXXgJL3alowLS+QGRVtKq58MZRbVlpLpa0ceKCaCNuPmJ5w
         aFNeuTP1OwHkZSdw4gk7ZtFunCaU5Un+bnB0oC88A7DkpnZGoEd1xw0U/3m3fa8viJoB
         bmLkrB9l5KxZ5dXk2kPgFPrQs3hXogsA6ngxMmxd57Fh3PtqMhP5HJ57525vBMPMyrZJ
         cdCjnmctBvSdlrsReLDe29KKvvgdKYErohcKkIogsR1vlDGpDP2zbcDERX+hteGax24C
         g6Kw==
X-Forwarded-Encrypted: i=1; AL+hErF7fqowj+aw3iV0bQxliab5EfKuSvfepX23X9PYocYbSGCgcCwcm4UhVVg2dieFb25RmBQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFWUkgxYI5KZHI/6tLH3WmcXZGzhubCI1oFWh5dB57oiEwjC043
	u6mJy1m7G5yYOvpS+j3xPFLNa1mA1JnkH4tYPmx0nJyGIhSQceAxHX9k
X-Gm-Gg: AZFdTZfb0Glwi2IjBVijiPn82yvOQZvqfztJjoV1x2PbZrQc3ClaFxTLJrAYwy3wTjC
	S3MjY5wlr7ByWAZ+mNdHIWbcntjcIfScgfM4/KPybMORN1nFDzd18n+Qfix9JIGdkJmJlDeZnxo
	jMEqqStKXY1PFkf0aDw2ORYrolWf/5rfS/ulNJGEPLJ7nhs3XbYcy2cq0VNBa7DkM4BSqS97Eu4
	MGp6HVQOIU4xrK3vkhYzfThZp2aNnzavmdbzh5ixwiEd/usGwrffZGJsWocyXOd1XX0PDpksvwv
	0gvkd8w91TkqZBuNRxImarr0mMqO29os9yPfkHbhraPm9x1JO0gPVk3Jv5dskICaaTCArYGe9tg
	FT6UOXaVX8G+vwD4giQ9HtP+xs07OjgW+XYVb7q+llpJUNs6+0PXpUovJA0UERjmeI6WovVTKjH
	JpVN6OOerTmT3pr3Fxkv/LnN1fsyGYeAybbSgX2NpDGgTBpOaAm8XGzxOC1Jlk3V6M8/AgjFBiN
	EMVCiAuif5yz+Q4JWkNL1lBULuRX0wXRNDN/fS/CiPveDgT/+8na3ZWP1H1Lh0fUr5bpR9umng/
	/TWDA4NpKwJj4G6mI0R0wCDsWGsX/2U32bCtkpnSLp8gP8NsME960tDPWQfz5CTBKSqmutQFs1F
	FD2kSnd9gjXRNTPCNkiJ2zs6iim0gGn+5jbpwOhvWY1m36VY=
X-Received: by 2002:a05:651c:542:b0:3c5:52e8:f299 with SMTP id 38308e7fff4ca-3c552e8ff58mr17813581fa.16.1798329070845;
        Sat, 26 Dec 2026 15:51:10 -0800 (PST)
Received: from localhost ([178.214.243.78])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2f76e6403sm31744161fa.35.2026.12.26.15.51.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 15:51:10 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: qiang.zhang@linux.dev,
	rcu@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq batches
Date: Sun, 27 Dec 2026 04:50:56 +0500
Message-ID: <20261226235058.39847-1-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <54f90950-d0a1-44c9-9cd0-e2f76d187e63@paulmck-laptop>
References: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com> <DNQ7SA5GLH9X.1RQHMSYG5UXKS@alps0.migadu.com> <CABXGCsO_4gEkRERQpLub0EsFV1ScJJoBseHp9C=cjmovQ_6UDw@mail.gmail.com> <b37c3e9d-0f81-4b64-a9c5-caa954b042b0@paulmck-laptop> <CABXGCsMj6aweFZ8B7a87S5xUFqScYGsgPfqyBoPP8tZvQ5zG3A@mail.gmail.com> <54f90950-d0a1-44c9-9cd0-e2f76d187e63@paulmck-laptop>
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

Hi Paul,

> If you have time and interest, what happens if you don't pin the rcuo
> kthreads to the corresponding CPU?

Leaving them unpinned worked well here. I'll keep the patch around.

I ran the same four-client AMDGPU VA workload on the Ryzen 9 7950X
and RX 7900 XTX, all on one boot of 19ccdec18fd3 with rcu_nocbs=all
and without my patch. I left rcuog alone.

For one SDMA assignment I left all 32 CPUs available to each rcuop/N
thread, then pinned each to CPU N. For the other assignment I reversed
the order. Each run lasted five minutes. I traced callback batches
and migrations across all CPUs in both modes.

I pooled the two runs per mode for the SCHED_FIFO:60 thread on CPU 9.
The delays are from local sched_wakeup to sched_switch.

                 wakeups    >= 250 us    max (us)    VA updates/s
  unpinned        593997            0          86          209568
  pinned          594046            2         400          205971

Both outliers (395 and 400 us, one per pinned run) were within an
rcuop/9 batch. In both cases the scheduler switched directly from
rcuop/9 to the FIFO thread. I can't tell what delayed the switch.
The 99th percentile was 2 us in all four runs.

Unpinned, rcuop/9 started batches on all 32 CPUs. Only 1034 out of
80875 batches (1.3%) started on CPU 9. I counted 25104 migrations
of that thread.

I also divided the sum of the threads' CPU times from schedstat
by the number of callbacks reported by rcu_batch_end for each
group. The figures below are in ns per callback.

  rcuop/N grouped by N                 unpinned    pinned
  VA worker CPUs (8, 9, 11, 12)             165       130
  Other CPUs sharing their L3               152       139
  CPUs outside that L3                      195       236
  All 32                                    172       161

In both comparisons, pinning reduced that ratio for each of the
four worker queues and increased it for each of the 16 queues
outside that L3. These are traced kthread runtimes. They include
more than the callbacks themselves and don't measure enqueue costs.

Throughput was 2.6% and 0.8% lower with pinning in the two pairs.
I didn't see a FIFO latency benefit from pinning here. With just two
pairs I wouldn't draw a conclusion about the default.

-- 
Thanks,
Mikhail
