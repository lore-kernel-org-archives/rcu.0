Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398141;
	b=LKTw48qD9bSg4dXVdMWz1u7mYm0L5bTyLNNDBa77ZvtPzhb+vZu6Qi35KZMfmrjBnstr
	 rT51MTKTHSOnO2qa3GEr8VPy3zDNGZ7VppVcwETFMf3VzSWKaEVgqJdpDoWuwr+Z36JUw
	 NcT23DhXQeuwNszRcaDvGANuPNgcpHUUMN/jcYw+Fq3tJ8mqEJe71iXgYUS+gUqNzelwn
	 /h1ekaou2xdHyr5MMAhZ4PX6hQX1k94sqKjyDFnTQzHgWKvCwrhfvSMX+hdvXbUbNX+AS
	 7clhIVwouHXs3HHBphZxhvyL0zt4VdwaTY1YHQ3vdGxGxoWKeAWfcw9lWldLiyXi7iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398141;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9TvN/TY1T3+ADJCbWOXU5ITXAFWniGduELVZBoPJz2A=;
	b=Ug526kviTZuCKhaKRwdrro2Zl7x6A9Zx3vKwzzjd3pmSrtych/14ZiHj0JmeCCrA86XE
	 Dkqs0s9O6038K5MOdyJpnE9OIXI0A/YVszZ8XpYhj/DcVFoyRzcBYwY5fRUVvRHaij4m4
	 SXKGmAMJfk30p6+ab6rrJ8f5KsfptdAEglBjMzWZ9/+I2c2PsLJJEzQM4cJS5fPQYDTZ2
	 4mb6Bs57tDBi/jl7MALSlo5pyvw1yZWAo6fJrh1tLMh3ZZ4SZQ03keizz5VTUdDqNgOjt
	 ZTmn53mVS5emIJKBunSj3upAEyFP0mOoVKGtVEcMS3cE0GmbqmppBKuJGdErH+KXfwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/BcqK3e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8009606A31A
	for <rcu@vger.kernel.org>; Sun, 27 Dec 2026 19:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/BcqK3e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E0151F000DA;
	Sun, 27 Dec 2026 19:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798398141;
	bh=9TvN/TY1T3+ADJCbWOXU5ITXAFWniGduELVZBoPJz2A=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=F/BcqK3e0z08965lCuHe2mRldQVvB4nmcfv9CRpWZhOjKNVRWt8wh2KyMJsJTgeRI
	 hxYE0pc6wIdbgGTWnYC1ionI8rA45g5wswI47uboyaFt+q+z3/kTFlo8pnP+gLIkq/
	 N3jVa1Aile6j6GGdd9ADO6AdJpxddcjr1wIpb5zAHpYhcZx/6FUEnrw/0g17KAzDts
	 4rYiPQOF2GtzmY/qaNhcQXqaoy/Wv3zqw3+MsX2gi4appJ+mnW6ky6Wr2T6a3UrSEG
	 JQUczN8kRT1shF6svQRgYRpjttCdWTPFwUSVJVb1tnZCpAdZlZCXDB2MuoPjR2Js+y
	 cdC1wOjSjxMGw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 124C2CE0592; Sun, 27 Dec 2026 11:02:21 -0800 (PST)
Date: Sun, 27 Dec 2026 11:02:21 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Cc: qiang.zhang@linux.dev, rcu@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq batches
Message-ID: <95b0ae3c-1fd9-4bab-984a-83ff91a2164a@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com>
 <DNQ7SA5GLH9X.1RQHMSYG5UXKS@alps0.migadu.com>
 <CABXGCsO_4gEkRERQpLub0EsFV1ScJJoBseHp9C=cjmovQ_6UDw@mail.gmail.com>
 <b37c3e9d-0f81-4b64-a9c5-caa954b042b0@paulmck-laptop>
 <CABXGCsMj6aweFZ8B7a87S5xUFqScYGsgPfqyBoPP8tZvQ5zG3A@mail.gmail.com>
 <54f90950-d0a1-44c9-9cd0-e2f76d187e63@paulmck-laptop>
 <20261226235058.39847-1-mikhail.v.gavrilov@gmail.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226235058.39847-1-mikhail.v.gavrilov@gmail.com>

On Sun, Dec 27, 2026 at 04:50:56AM +0500, Mikhail Gavrilov wrote:
> Hi Paul,
> 
> > If you have time and interest, what happens if you don't pin the rcuo
> > kthreads to the corresponding CPU?
> 
> Leaving them unpinned worked well here. I'll keep the patch around.
> 
> I ran the same four-client AMDGPU VA workload on the Ryzen 9 7950X
> and RX 7900 XTX, all on one boot of 19ccdec18fd3 with rcu_nocbs=all
> and without my patch. I left rcuog alone.
> 
> For one SDMA assignment I left all 32 CPUs available to each rcuop/N
> thread, then pinned each to CPU N. For the other assignment I reversed
> the order. Each run lasted five minutes. I traced callback batches
> and migrations across all CPUs in both modes.
> 
> I pooled the two runs per mode for the SCHED_FIFO:60 thread on CPU 9.
> The delays are from local sched_wakeup to sched_switch.
> 
>                  wakeups    >= 250 us    max (us)    VA updates/s
>   unpinned        593997            0          86          209568
>   pinned          594046            2         400          205971
> 
> Both outliers (395 and 400 us, one per pinned run) were within an
> rcuop/9 batch. In both cases the scheduler switched directly from
> rcuop/9 to the FIFO thread. I can't tell what delayed the switch.
> The 99th percentile was 2 us in all four runs.
> 
> Unpinned, rcuop/9 started batches on all 32 CPUs. Only 1034 out of
> 80875 batches (1.3%) started on CPU 9. I counted 25104 migrations
> of that thread.
> 
> I also divided the sum of the threads' CPU times from schedstat
> by the number of callbacks reported by rcu_batch_end for each
> group. The figures below are in ns per callback.
> 
>   rcuop/N grouped by N                 unpinned    pinned
>   VA worker CPUs (8, 9, 11, 12)             165       130
>   Other CPUs sharing their L3               152       139
>   CPUs outside that L3                      195       236
>   All 32                                    172       161
> 
> In both comparisons, pinning reduced that ratio for each of the
> four worker queues and increased it for each of the 16 queues
> outside that L3. These are traced kthread runtimes. They include
> more than the callbacks themselves and don't measure enqueue costs.
> 
> Throughput was 2.6% and 0.8% lower with pinning in the two pairs.
> I didn't see a FIFO latency benefit from pinning here. With just two
> pairs I wouldn't draw a conclusion about the default.

Thank you again for the testing!

So there is not a huge benefit to pinning the rcuo kthreads, though your
"ns per callback" measurements suggests that there might be significant
increases in cache traffic.  This makes it unlikely that pinning by
default is a good idea, and also makes it likely that we can get rid of
the rcu_nocbs=none option.

Can't have everything!  ;-)

							Thanx, Paul
