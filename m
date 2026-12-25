Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229470;
	b=VEfjxkWqHJMUcdmlvtAxWKn9TyI9E3SRFZIJOj7Anrd8/oNUIeGZ2EBc2tE1AyYRW4ez
	 GBcWrv7yz9K1R1LxirPlz26cX/PgfBXFwAGe8HyaxrxXkMg3Ozp8rrMO8Hk/0PEMVFIZB
	 MZbuwm+R4znnVakbj8/KhxiJa+v6iepduNryInnfGoB12d9ptmjphWghP5Fj5dWFQihsU
	 yKF6WrjdOiukMAlC9XS1N04XUSoYVtxWOAz0BXKBhq0GOsL4ahVKefPHdULOct50f0f9z
	 VXP8/KdvrK4GcJ+76vFOx6dheQF3SEE/2eyBQOIIWF9brePvB/fkPnNOcj+VMMCjUHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229470;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=A+UsBtitzqyOtlrPq3i1aHWOL1SWyitGjTi5JZeGdhQ=;
	b=X568QcoEsNDSLdmIv5SIWWC1ndpKthtpah2M9hZPoC0Us1TehrAGjVeYnPPuGIoP7FS0
	 /cxHYJmhl1aBXqnjp9vvXR3tMe1GV4rdS2Bfy1qXDeqL2fpvS7xtdYUXWJTRpb0m1ETDs
	 +31pfHKjt8k6JbK0DfBQG58hs+uyNtKdWfiqzZEZ0TEcj6kSoz4caKETTeA1DhXtnU9yf
	 PsClg+mV3Sqosts7UmJ8oiP6Q7CjkGPZ4EIo9eDBbJ3H0xyAHRJnQodL+QBn5TDpcAbND
	 BtzTZiaUlmHGscppQKNJyc3FkTn2aVjc/WEHxr3xbtYH8bYNB/FaH6UilKL40uYLdBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ux7mkm/m";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57635606A31A
	for <rcu@vger.kernel.org>; Fri, 25 Dec 2026 20:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ux7mkm/m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F5821F000DA;
	Fri, 25 Dec 2026 20:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798229470;
	bh=A+UsBtitzqyOtlrPq3i1aHWOL1SWyitGjTi5JZeGdhQ=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=Ux7mkm/mdVtGf5y/iR9+XxwQDLU5bmJs69Rm+wQ8xTu+E9jX4qd9lkuItmh2vH0qI
	 Y9fe+Oy3cu1Gax4tR4DRFufBUYc0jZbfaViOmvi+Kbjf0Ys0wj2Fh/hoPlSZkWvzHW
	 MPagCizmHqmnqwnsaSfVBv1S1UTi1ZdqZpdfTtIyOa32UrRMRFpz54rqAgoDNN3nEn
	 JyOMKwsiG9TGz25lgToMM8MisfY6gQVmkualWsV7mhsDkYwWwwgbJ07iP+2jjRVlVa
	 LupfCKRPAwddsUeT1NH9f6zeCcTjWtKJxkKMgvoKkUez4dc6O2sX3z3+9XXCcw+ohe
	 Dv2AQkqYCxXcA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id E89DDCE091F; Fri, 25 Dec 2026 12:11:09 -0800 (PST)
Date: Fri, 25 Dec 2026 12:11:09 -0800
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
Message-ID: <54f90950-d0a1-44c9-9cd0-e2f76d187e63@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com>
 <DNQ7SA5GLH9X.1RQHMSYG5UXKS@alps0.migadu.com>
 <CABXGCsO_4gEkRERQpLub0EsFV1ScJJoBseHp9C=cjmovQ_6UDw@mail.gmail.com>
 <b37c3e9d-0f81-4b64-a9c5-caa954b042b0@paulmck-laptop>
 <CABXGCsMj6aweFZ8B7a87S5xUFqScYGsgPfqyBoPP8tZvQ5zG3A@mail.gmail.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABXGCsMj6aweFZ8B7a87S5xUFqScYGsgPfqyBoPP8tZvQ5zG3A@mail.gmail.com>

On Fri, Dec 25, 2026 at 11:31:11AM +0500, Mikhail Gavrilov wrote:
> On Thu, Dec 24, 2026 at 8:01 AM Paul E. McKenney <paulmck@kernel.org> wrote:
> >
> > Another possibility is to build your kernel with CONFIG_RCU_NOCB_CPU=y
> > and either also build with CONFIG_RCU_NOCB_CPU_DEFAULT_ALL=y or boot
> > with rcu_nocbs=all.  This avoids any sort of early exit, instead allowing
> > the scheduler to decide.
> >
> > You may also use the usual tools to influence the scheduler's decisions,
> > for example, by binding each of the resulting rcuo kthreads to the
> > corresponding CPU.
> >
> > The penalty is slightly higher CPU overhead for queueing and
> > dequeueing RCU callbacks, which in many cases is down in the noise.
> 
> Hi Paul,
> 
> Thanks for the suggestion. I tried rcu_nocbs=all on bare metal and
> pinned each rcuop/N thread to CPU N. I left the rcuog threads alone.
> 
> I booted the same kernel (19ccdec18fd3, CONFIG_RCU_NOCB_CPU=y,
> without my patch) with and without rcu_nocbs=all. Four AMDGPU clients
> were updating GPU virtual addresses on a Ryzen 9 7950X with an RX 7900
> XTX. A SCHED_FIFO:60 thread on CPU 9 slept for 1 ms at a time.
> 
> I matched two SDMA ring assignments across boots and ran each for
> five minutes. For local sched_wakeup to sched_switch delays I got
> 
>                          wakeups    >= 250 us    max (us)
>   default                 593853          392        2232
>   NOCB, pinned            594140            0         109
> 
> With NOCB, the FIFO thread woke up and ran before the end of the
> same callback batch 3179 times. That is what I was hoping to see.
> 
> Throughput averaged 209510 vs. 209963 VA updates/s. The changes for
> the two assignments went in opposite directions (+3.0% and -2.5%).
> I can't resolve the CPU cost of queueing callbacks from these runs.
> 
> In one NOCB run two VA clients made no visible progress for about
> 1.6 s. I don't know why. I kept that run in the numbers above and
> repeated it separately. The pause did not recur, and none of the
> 297071 local wakeups took 250 us or more (max 234 us).
> 
> This works well for my workload. Do you think it is still worth
> pursuing an earlier need_resched() check for the default softirq
> path?

Thank you for testing this, and glad that it worked for you!

In the spirit of keeping things simple, I would prefer to avoid further
change until necessary.  But please keep track of your patch in case we
need it in the future.

If you have time and interest, what happens if you don't pin the rcuo
kthreads to the corresponding CPU?  The reason I ask is that I have been
wondering if it makes sense to automatically pin those kthreads, but
allowing that pinning to be easily overridden by the system administrator.
Any such change would require careful testing, given that the current
"let them run free" behavior has been the default for more than 15 years.

							Thanx, Paul
