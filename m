Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669117;
	b=pT9vUxwxRkz5FDuj2cpZqzEeM/lELWdCSW24LXVzqEIgWMHrDbj9OYm8OoG6/v3wDvo6
	 r80AJgLcHqwNKsWq+ouFAbUbj5Uz7uQB9XfS1Q+u8rdLmN++bupa9NG2w+/GY42a0TtgT
	 EPNOUMuiH35Dsux2eiJWJsCWrHn+w8Twozo6bMOGxz52u6u6Cwt8+owxTFOb3YJXYxiPR
	 dphIH6KEkP0YYXKAGUMVHuUstDWV1BJ5oada3aYRM27vt4j7AWayVnAHwN49bYfNv2so4
	 62k6CDm6zXkiZgkbRf/sGaFqAq4JOPpigBBcl4+foZklnsDFwaUFjoWh45PhH8x9IrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669117;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=NAyl4W1YOxtYPWBqcTPJEDb0uLrEr5TSG48TVoRZqmQ=;
	b=DmKBQNq5VY5C6F8N9q0bbIKFsb4nuNbPHIDrYKZcKsqAJKrIR3EeczLppdUVj/n+r1gd
	 agKIOC2mGHyI9RY+8z4njBuQKTvrcs5Nyhri1sWK8Bms5v/8Yc4XONhQR3bRaOMkhcr9P
	 phZNoSgAJJlNVJU0XsifqpEazyaO3fbHxKs4YYpHzD4xfKuaTgRzfe6gWrBBSEjurT0yz
	 3tSzKx6+aVj7+A3UPiDEv+pebFzCZVoq16dWaBZnxNVMKprTYzfOCkMjPiDgc4FHD1FKK
	 7moUVlpNBvVIMH7/2hIXAyY+Z+ORgSHIP2h/Io0QzLXWJsxlzPKufKUalCwedgco0Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5ufgqL4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2851D606A338;
	Mon,  7 Dec 2026 18:45:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5ufgqL4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B20B1F00A11;
	Mon,  7 Dec 2026 18:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669116;
	bh=NAyl4W1YOxtYPWBqcTPJEDb0uLrEr5TSG48TVoRZqmQ=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=D5ufgqL4KGWAjG2WxoU021tXpXQxNrobcdbGHTS1Km81SnHe3kCIvQ30U21wfbAf0
	 XD7UBq9Mr2ZLFW+dYrEYD8hA9yzYDnRFXjxKhH832L+dUhB3yLal2RNzO2tysHHc5p
	 opTKiJa6/5ZCCh/FsIaTcCb8rdk49OWIZA4h5vRR7WFMHn2p+LfEJzSE+jL5yjyOng
	 6EfW+V3QsHe+5VmcTa7jADDx2/FF633memG8ymWFxTVveiTnHyX3iWXqY1ahuBX75i
	 hl5umDNn16sTF+rVhIe9GIbgzEk4R59HraLCSxT2S4rzr6xKq3p8mOLc/A1UhUUTSk
	 +27IbHRgyGGkg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 4CE14CE08D3; Mon,  7 Dec 2026 10:45:16 -0800 (PST)
Date: Mon, 7 Dec 2026 10:45:16 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Kunwu Chan <kunwu.chan@gmail.com>
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com,
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org,
	shuah@kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
Message-ID: <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-4-kunwu.chan@gmail.com>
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
In-Reply-To: <20261201161815.1637481-4-kunwu.chan@gmail.com>

On Wed, Dec 02, 2026 at 12:18:01AM +0800, Kunwu Chan wrote:
> Avoid the completion callback round trip for expedited GPs that can
> finish in the caller. If the cookie is already complete after taking
> the locks, return. When starting a GP, scan each retired rank once
> and use normal GP completion. The fastpath preserves the guarantee
> that a cookie obtained before synchronize_srcu_expedited() polls
> complete after it returns.
> 
> Disable preemption before taking either mutex. On a scan miss, queue
> irq_work before unlocking because the fallback callback may need a
> later GP.
> 
> Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>

This generally looks good, but could you please take a look at Sashiko's
feedback for this patch?

https://sashiko.dev/#/patchset/20261201161815.1637481-1-kunwu.chan%40gmail.com

							Thanx, Paul

> ---
>  kernel/rcu/srcutree.c | 113 +++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 112 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> index 16b1a6b677e1..d7773825e814 100644
> --- a/kernel/rcu/srcutree.c
> +++ b/kernel/rcu/srcutree.c
> @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struct srcu_struct *ssp, int idx, u
>  	return sum;
>  }
>  
> +/*
> + * Check the inactive rank once under srcu_gp_mutex. Retirement limits
> + * late increments for the wrap bound in srcu_readers_active_idx_check().
> + * Reject SLOWGP even without PROVE_RCU.
> + */
> +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> +{
> +	int idx = !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> +	unsigned long rdm;
> +	unsigned long unlocks;
> +
> +	lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> +	unlocks = srcu_readers_unlock_idx(ssp, idx, &rdm);
> +	if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> +		return false;
> +	smp_mb(); /* A, pairs with the readers' B and C. */
> +	return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> +}
> +
>  /*
>   * Return true if the number of pre-existing readers is determined to
>   * be zero.
> @@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
>  EXPORT_SYMBOL_GPL(call_srcu);
>  
>  /*
> - * Helper function for synchronize_srcu() and synchronize_srcu_expedited().
> + * Try one reader-free GP without waiting for mutexes or readers.
> + * Take both mutexes before GP start to exclude an older callback tail.
> + * Disable preemption across both mutexes to keep the GP moving.
>   */
> +static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
> +{
> +	unsigned long cookie, flags;
> +	int cpu;
> +	int ss_state;
> +	struct srcu_usage *sup = ssp->srcu_sup;
> +
> +	if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
> +	    (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
> +		return false;
> +
> +	/* Pending callbacks are a hint to use the worker. */
> +	for_each_possible_cpu(cpu)
> +		if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
> +			return false;
> +
> +	/* Reader hint. Ordered scans follow GP start. */
> +	if (srcu_readers_active(ssp))
> +		return false;
> +	cookie = get_state_synchronize_srcu(ssp);
> +
> +	preempt_disable();
> +	if (!mutex_trylock(&sup->srcu_gp_mutex))
> +		goto out_preempt;
> +	if (!mutex_trylock(&sup->srcu_cb_mutex))
> +		goto out_gp;
> +	raw_spin_lock_irqsave_rcu_node(sup, flags);
> +	if (poll_state_synchronize_srcu(ssp, cookie)) {
> +		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> +		mutex_unlock(&sup->srcu_cb_mutex);
> +		mutex_unlock(&sup->srcu_gp_mutex);
> +		preempt_enable();
> +		return true;
> +	}
> +
> +	ss_state = smp_load_acquire(&sup->srcu_size_state); /* See init_srcu_struct_nodes(). */
> +	/* Keep per-CPU sequence maintenance in the normal driver. */
> +	if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) != SRCU_STATE_IDLE ||
> +	    ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> +	    !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> +	    (ss_state != SRCU_SIZE_SMALL && ss_state != SRCU_SIZE_BIG)) {
> +		raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> +		goto out_cb;
> +	}
> +
> +	smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_funnel_gp_start(). */
> +	WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> +	srcu_gp_start(ssp);
> +	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> +
> +	/* Match the scan and flip order in srcu_advance_state(). */
> +	if (!srcu_readers_inactive_check(ssp))
> +		goto out_reschedule;
> +
> +	srcu_flip(ssp);
> +	raw_spin_lock_irqsave_rcu_node(sup, flags);
> +	rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> +	sup->srcu_n_exp_nodelay = 0;
> +	raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> +
> +	if (!srcu_readers_inactive_check(ssp))
> +		goto out_reschedule;
> +
> +	/*
> +	 * Contention can set ALLOC during a SMALL GP. Both states queue
> +	 * callbacks on the boot CPU. Leave allocation to the worker.
> +	 */
> +	__srcu_gp_end(ssp, false, ss_state);
> +	preempt_enable();
> +	return poll_state_synchronize_srcu(ssp, cookie);
> +
> +out_reschedule:
> +	/*
> +	 * Hand off this GP before unlocking. The caller's callback
> +	 * may need another GP.
> +	 */
> +	irq_work_queue(&sup->irq_work);
> +out_cb:
> +	mutex_unlock(&sup->srcu_cb_mutex);
> +out_gp:
> +	mutex_unlock(&sup->srcu_gp_mutex);
> +out_preempt:
> +	preempt_enable();
> +	return false;
> +}
> +
>  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
>  {
>  	struct rcu_synchronize rcu;
> @@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
>  	}
>  	might_sleep();
>  	check_init_srcu_struct(ssp, false);
> +
> +	if (!do_norm && srcu_expedited_fastpath(ssp))
> +		return;
> +
>  	init_completion(&rcu.completion);
>  	init_rcu_head_on_stack(&rcu.head);
>  	__call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> -- 
> 2.43.0
> 
