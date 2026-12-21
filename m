Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816356;
	b=Vc91gsR+OXvQ/YNwjxyZtkEzZp7YYhPjKqx/NVErMSLfENT8t2FlqQpDjVMY2Zgg3Od8
	 JCEqFJ/4KTtNq4x7mwzn1ixtsdJSJMvrlwTRIXAKz7wXhBef74Ua8No9nWC82rvHVMG0c
	 jmsyXwt+oNUk1F5spMZtSXQk4aYUJFMLmvqc+gokXNbdPzptpwPFOZp5/u9OoVXOz8b67
	 oAsY2n3Dk7GWsbVDZQIfT6t2NGuhR/PJynDuPE4fe+qUlDVDVVVmlSEnqisXXhJvjr8bk
	 jkW0BMNWFI7DD7uWO/iq/qKPf8o84NBTxkGW6g1IHo1i5dk4EYREfcwPq+EUgzxQByg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816356;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Message-Id:
	 References:In-Reply-To:Subject:Cc:To:From:Date;
	bh=1Ul+Ek+xwVJ28MWpaZcmTBjQ9iVyaH3sEztgJDeWNmQ=;
	b=oVpgGq2/ExYN1B1xampLdeL0fdHQ6oxZAcONDGOF4joL6pQ8MNaIsVBEbjq5DljJI6A8
	 vXpUlV8tyi59i/tzUhrmrN2KB4BRVYuPyzcwusmpYsZEi2nsow5ama76OD7uf8pQQ0G50
	 +zJhLSVTZf6i0PbI4hHdB+Y56d5Fa7XAKpQ/wGS+pEHJgBHIpwYwjOUXbamKsD/WsVyZG
	 R1/AKJrjVcS0i12+8F7/rg7Mg8j2iltFKuvO/V0NwGrI0HyGaAsrVIexo6MKfanY+C23t
	 cmTGRrNLmreCUlYyMXFpC2nRBBCCy66XuiJZAsiddr0DA0nJLvN019r/FJmlCZzAz3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lY+iOd80;
	arc=none smtp.remote-ip=91.218.175.186
Received: from mta0.migadu.com (out-186.mta0.migadu.com [91.218.175.186])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C9B606A31A
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 01:25:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lY+iOd80
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ZDRUhgl3/95Hkrz6RxM1LgZksYfvpRU3G9BuPjnxPEE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797816352; v=1; x=1798421152;
 b=lY+iOd80eGnZhGBmBE94s9GynHHqY3oiNSFx0MET++nK03x2/X3EP7zp2/wR3YOfoAHKjGf1
 cXdup+6bjZ7XNvme5JtmVAnOKOCP6tKAJx2T2n9Y7uby7T+QSpTAUfrbUpC0MryMGa1/i9MPs7U
 BuTfJgxrpPiScvdUB8v3Ut0A=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 9535d0aaaad3285d;
	Mon, 21 Dec 2026 01:25:52 +0000
X-Mizu-Trace-ID: 9535d0aaaad3285d
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Message-Id: <DNQ0PIJFLBJ7.2FMXHO2ZWM9PT@alps0.migadu.com>
References: <20261220204727.38323-1-mikhail.v.gavrilov@gmail.com>
In-Reply-To: <20261220204727.38323-1-mikhail.v.gavrilov@gmail.com>
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq
 batches
Cc: "Paul E. McKenney" <paulmck@kernel.org>, "Frederic Weisbecker"
 <frederic@kernel.org>, "Neeraj Upadhyay" <neeraj.upadhyay@kernel.org>,
 "Joel Fernandes" <joelagnelf@nvidia.com>, "Josh Triplett"
 <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Mathieu
 Desnoyers" <mathieu.desnoyers@efficios.com>, "Lai Jiangshan"
 <jiangshanlai@gmail.com>
To: "Mikhail Gavrilov" <mikhail.v.gavrilov@gmail.com>, <rcu@vger.kernel.org>
From: <qiang.zhang@linux.dev>
Date: Mon, 21 Dec 2026 01:25:52 +0000


> [why]
> 
> In softirq context, rcu_do_batch() waits until it has invoked at
> least bl callbacks before acting on need_resched(). A callback flood
> can raise bl to 10000. A task that wakes up early in such a batch can
> wait for thousands of callbacks even when the entire batch takes
> less than the default 3 ms time budget.
> 
> While four AMDGPU clients were updating GPU virtual addresses, a
> pinned SCHED_FIFO task woke up 115 us into a 975 us RCU softirq
> batch. The CPU invoked all 10000 callbacks in the batch. The task
> waited 863 us from sched_wakeup to sched_switch.
> 
> [how]
> 
> Check need_resched() every 32 callbacks below bl, at the same
> interval as the time budget check. If the CPU needs to reschedule,
> end the batch and let the existing code requeue the remaining ready
> callbacks. Keep the exit conditions at and above bl and leave the
> callback kthread path unchanged.
> 
> Earlier exits can slow callback drainage under load. In two pairs
> of five-minute AMDGPU runs, the number of local FIFO wake-to-switch
> delays of at least 250 us fell from 407 to 19. The largest local
> queue sampled at batch entry grew from 77610 to 90840 callbacks.
> 
> Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
> ---
> 

Maybe you can set rcutree.blimit, rcutree.rcu_divisor and rcutree.rcu_resched_ns.

Thanks
Zqiang




> Notes (rfc):
>     Is checking every 32 callbacks reasonable when RCU is trying to
>     drain a backlog, or should the interval grow with the backlog?
>     
>     The host ran x86-64 kernels based on 93204efc930b with the original
>     DRM allocator and lazy preemption.
>     Four processes repeatedly mapped and unmapped GPU virtual addresses
>     on a Radeon RX 7900 XTX. A SCHED_FIFO/60 observer sleeping for 1 ms
>     at a time shared CPU 9 with one worker. The GPU IRQ ran on CPU 26.
>     RCU used softirqs with rcu_resched_ns=3000000.
>     
>     I compared two pairs of 300 s runs using the same harness and
>     matching the workers' dominant SDMA rings within each pair (2+2).
>     The table covers CPU 9 during load. It excludes three switches on
>     the base kernel and five on the patched kernel without a matching
>     local wakeup. The longer threshold is one 64-frame audio period at
>     48 kHz. This test measures scheduling latency.
>     
>                                              Base        Patched
>     Local wake-to-switch pairs             593851         593946
>     Waits >= 250 us                           407             19
>       Overlapping an RCU callback batch       395              4
>     Waits >= 1/750 s                           16              2
>     Peak queue length at batch entry        77610          90840
>     Per-run p99 queue length             4390,6429     6393,8456
>     
>     After each excursion above 10000 callbacks, the sampled queue fell
>     back to 100 or fewer (334/334 and 361/361, allowing 15 s after load).
>     The queue samples include callbacks still awaiting a grace period.
>     The waits can cluster. Overlap alone cannot establish causation.
>     
>     In a separate two-vCPU QEMU test a pinned FIFO kthread queued
>     24000 callbacks. Callback 37 woke the thread on the same CPU.
>     On resuming, the thread saw callback 10000 on the base kernel
>     and 64 with this change in three trials each for preempt=lazy
>     and preempt=full. All 24000 callbacks ran in order in each trial.
>     
>     KVM rcutorture passed TREE01, TREE02, TREE04, TREE05, TREE06 and
>     TREE09 for 30 minutes each with rcutree.use_softirq=1. All 136
>     completed call_rcu() flood tests reached their progress target.
>     TREE01 disables that test and exercises NOCB toggling instead.
>     
>     I repeated TREE02 and TREE06 for 30 minutes each with Generic KASAN
>     and the same softirq setting. Both passed without KASAN reports.
>     All 68 completed call_rcu() flood tests reached their progress target.
> 
>  kernel/rcu/tree.c | 11 +++++++----
>  1 file changed, 7 insertions(+), 4 deletions(-)
> 
> diff --git a/kernel/rcu/tree.c b/kernel/rcu/tree.c
> index aea3aef7397e..7eebce1a3c91 100644
> --- a/kernel/rcu/tree.c
> +++ b/kernel/rcu/tree.c
> @@ -2651,11 +2651,14 @@ static void rcu_do_batch(struct rcu_data *rdp)
>  
>  		rcu_lock_release(&rcu_callback_map);
>  
> -		/*
> -		 * Stop only if limit reached and CPU has something to do.
> -		 */
>  		if (in_serving_softirq()) {
> -			if (count >= bl && (need_resched() || !is_idle_task(current)))
> +			/*
> +			 * A callback flood can raise bl to 10000.  Check for
> +			 * rescheduling every 32 callbacks even before bl.
> +			 */
> +			if (count >= bl && !is_idle_task(current))
> +				break;
> +			if ((count >= bl || !(count & 31)) && need_resched())
>  				break;
>  			/*
>  			 * Make sure we don't spend too much time here and deprive other
> -- 
> 2.56.1
> 
> 
