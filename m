Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797642413;
	b=m9+9aX5HgjXJtHrjNytc79cqfdmv4U4wt4oaTGTPZV4IB9Jvyrf2pN3kIDkORvVURWJe
	 2YYFE+XR3qZSPhH45F5t5tZ4yQxFYmyZB6Ei+Er3OblD2jTfR2beCl52oeY0XjcYyH8yQ
	 ewX5z3Ef78A/E0siHlz52ZwHOR/TEQfP0TXMn7fgUcQ5DXt7/hzae/f5693p23kC6v5qU
	 Z4RYoEuoep2qAxN8MRaZEeQbNOFxl/iAnBFUhDGNEfhrIILzrsUNi1tiWJLPbd71GGPq5
	 QK780Os02sLpZfbhGdtK4v0UoPWXWzUo1MN08tY/lPBjfXZN875WNb60hVsQAE9MS5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642413;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=aZp5Iu09lCZGvnzZPeYj/QdTEQBa6Nau4bjK86LPUmo=;
	b=dhB+349k2/lcKk/O1nPb3Bl1HeSG0GHt0tKRdAJY+7k80vBW5GhdkYsBv6TDSzqgTlcg
	 4lCokmoZtA1PjN5kx+GuG60f7DE3PEHLvGnbAUFv0OOzqV51bVfEEyI26g6z+b0MhvS2B
	 Mn/E9BvfPgmKA5HWvg44XgMsgzhCMQgi/yVSJTwXuVYJXrfmUGVGoq+IdbYgq5A4GsgQl
	 71Lifb2BLpUYTP42SqYnLofvWcUeRQsFu+caE64yrwc0iPiZEhxe4a0LZHWEIRtAO9c+K
	 zmA1rlAZCP7+sODjMNWPmNPVR8e27VIrD0ywmNaKzjxTokRMZBb84CPEzwYlKTnpBQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMEJ5H7F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B585606A32D;
	Sat, 19 Dec 2026 01:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WMEJ5H7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FB411F000D9;
	Sat, 19 Dec 2026 01:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797642413;
	bh=aZp5Iu09lCZGvnzZPeYj/QdTEQBa6Nau4bjK86LPUmo=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=WMEJ5H7F2f+Kimo5ynyDMY96/ue8s/uxxi99FfdedufmnW5/EQpE3W3t9B1eUsnzI
	 6aFABVd0cvvPZ5WU+p1g8tY2ixP7dMbTQKkMU4KhPIbYN+PuXdZTdGxIIlR+HVkfLH
	 XpYwaa1I1Actnkb8FIfBCjY6BJ67k1la67sgwMWA3cMQrVlLTOd7bKN6ES49xLyT5u
	 eXyeea2DppzzJ3C3tXMvNt9pXOTBaDEcWfrXWNlR/JVtrOdDBB3FpUfqgGgmP5AjrB
	 ZaFLO8xwBY11iPrZvMWkF4hKDGsA21FjSqAtWYWWYdS0x05B8FOWxCzZev50dYr5A1
	 TfAQC1+b1W8bw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id C9DD7CE1210; Fri, 18 Dec 2026 17:06:52 -0800 (PST)
Date: Fri, 18 Dec 2026 17:06:52 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, jfern@kernel.org,
	boqun@kernel.org, urezki@gmail.com, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rcutorture: Wait for in-flight ->deferred_free()
 before final cb_barrier()
Message-ID: <e3cf99de-6318-4599-b078-bee267bcb17f@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261210030021.127695-1-qiang.zhang@linux.dev>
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
In-Reply-To: <20261210030021.127695-1-qiang.zhang@linux.dev>

On Thu, Dec 10, 2026 at 11:00:21AM +0800, Zqiang wrote:
> The deferred_free callback that has passed the torture_must_stop_irq()
> check inside rcu_torture_cb() but not yet reached cur_ops->deferred_free()
> can be interrupted or preempted(on PREEMPT_RT) across the entire cleanup
> sequence. it late re-queue itself behind cb_barrier()'s own callback,
> so the barrier missed it:
> 
>       CPU0                                         CPU1
>                                       rcu_torture_cb()
>                                         torture_must_stop_irq() == false
> 
> rmmod rcutorture:
> rcu_torture_cleanup()
>   torture_cleanup_begin()
>   stop all kthreads
>   cur_ops->barrier()
> 
>                                          cur_ops->deferred_free()
>                                          "insert this callback after
>                                           barrier's callback"
>                                        rcu_torture_cb() return
> 
>   ->barrier() return
> 
>   cur_ops->cleanup()
>   "for srcu the WARN may happen"
> 
>   module text freed
> 
>                                          fires into freed module text
>                                          when the rcu_torture_cb() is
>                                          invoked again
> 
> This commit inserts a synchronize_rcu() before the final cb_barrier().
> not just rcu, the srcu and rcu-tasks all invoke callbacks under
> local_bh_disable(), so this wait should be synchronize_rcu() and not
> cur_ops->sync(), because an srcu or rcu-tasks grace period would not
> wait for these bh-wrapped readers. its wait any in-flight callbacks
> to complete and ensured that must_stop_irq is visible after the
> synchronize_rcu() return.
> 
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

							Thanx, Paul

> ---
>  kernel/rcu/rcutorture.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index 68565d2ba6a0..e1bc604e6e51 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -4730,6 +4730,10 @@ rcu_torture_cleanup(void)
>  	if (rcu_torture_can_boost() && rcutor_hp >= 0)
>  		cpuhp_remove_state(rcutor_hp);
>  
> +	// Wait for running cur_ops->deferred_free() callbacks.
> +	if (cur_ops->deferred_free)
> +		synchronize_rcu();
> +
>  	/*
>  	 * Wait for all RCU callbacks to fire, then do torture-type-specific
>  	 * cleanup operations.
> -- 
> 2.48.1
> 
