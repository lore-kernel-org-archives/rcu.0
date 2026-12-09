Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843655;
	b=FGgTDrRsSbvjW+AChY8oB1F8r0fKBqNJqlZA/fgg9+o7qmAoPg4NwBpUGpeIhFcJ7vI0
	 H6NLJ+Wl9/S38OoTgWSVRuVwTQBv4tmVz/Vt9eKT7gun7bcX1BKgITVAMBcefgjc9+Wnp
	 Qsh8cYwZq/wbLk27D+r/k7TZRacIomGBK5KOUe2rfuU9Nz1J3FdYuRsk9NuoJDruoN8/U
	 GLiqbbb987YGSWm5D2sCrqnD3Suj0paXR2DEDdgjUVvPUQ3UxTdNBvyoLy+u/u3JcXidm
	 y72IwYbLfda//Sq3WxjLGWyFMkqU+phgHxP+idMo+Fn48MukWdWusgB+wLMtdUwf9HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843655;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jX1VfIB3HQrekrw2TPM55ndK/nI0KWn1uPWM3KII9u0=;
	b=gYi5jBYE+lrAYqRqApa4jxGJ8yx7hgdWQ2GFIKqwlymXvqMoaYHGql67O/s5/Kf1p82V
	 mOdtFLO9LEW3SIUcT/Fu8WNwmK2OuxeSqf/jrrq9Rv6vv4IRvhTKgsC8ZjeotEW1wK4FD
	 nRj2aJDVMMrDZt6BjmYYWigkd3q+dRXRgflNg24JUnSTeMTy1MebNTQAOOMmOiFZZObqK
	 +mrK9E7lUtY7W/gxpZu9bu1qqVaLW0SvSynWklK+daKt8gy2a7nCMB2LaKiSsGHHBJlun
	 f0MqHtFFvGA0I6qJgpiYX3qGvFkRX5nFzFLi0P+NTs3AZhWUnbeleWvt8qAsfcTnrqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN9LIw+H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECD5606A31A;
	Wed,  9 Dec 2026 19:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BN9LIw+H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7833F1F0092B;
	Wed,  9 Dec 2026 19:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843655;
	bh=jX1VfIB3HQrekrw2TPM55ndK/nI0KWn1uPWM3KII9u0=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=BN9LIw+HprwyI9DdniTKPEefe9dzxjA5n39hkSJCCxbOVZVtSyxk2Wg3jSQH6FjQo
	 5U4DExrzGv4bR1GlMetJx90jVJehFnqd1ZeBpO4Iy4pYBCo3hgAPMFggR9rbNvFtTN
	 aDpNMNK73vXAggey7e4IUreAT4+4AfbP6FPSkfjIpPeQLxKOBslA5SmVrLl9uO7UeN
	 6YhG4rEFMgt+9wYRkaQjMv9ZZrQO61Mr+yoz9Ro1MbZNwh++xGPFk0pSaHsLKn5OC5
	 kMT51pXJYJw99O2fd1ojvs+9uPoIhcfG5feA6Eu6w5wt700k8kubnC0CgRwlz/7OEX
	 MS6Jc7rLuyJqA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 3B8ADCE054B; Wed,  9 Dec 2026 11:14:15 -0800 (PST)
Date: Wed, 9 Dec 2026 11:14:15 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
	urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Wait for in-flight ->deferred_free() before
 final cb_barrier()
Message-ID: <4c997f27-ed41-4553-9337-f300780b646c@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261208115727.23565-1-qiang.zhang@linux.dev>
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
In-Reply-To: <20261208115727.23565-1-qiang.zhang@linux.dev>

On Tue, Dec 08, 2026 at 07:57:27PM +0800, Zqiang wrote:
> The rcu flavor callback that has passed the torture_must_stop_irq()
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
> ---
>  kernel/rcu/rcutorture.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index 68565d2ba6a0..77eb7b0c2b45 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -4730,6 +4730,8 @@ rcu_torture_cleanup(void)
>  	if (rcu_torture_can_boost() && rcutor_hp >= 0)
>  		cpuhp_remove_state(rcutor_hp);
>  

Would it make sense to have a comment here?  Maybe something like this?

	// Wait for running cur_ops->deferred_free() callbacks.

							Thanx, Paul

> +	if (cur_ops->deferred_free)
> +		synchronize_rcu();
>  	/*
>  	 * Wait for all RCU callbacks to fire, then do torture-type-specific
>  	 * cleanup operations.
> -- 
> 2.17.1
> 
