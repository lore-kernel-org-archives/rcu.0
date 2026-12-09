Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843844;
	b=iid3kHhg349mTag2sQcKmNVaAO+8Rzdke6pIpdFhoQ6H/i9Ldmx56FqIf0DkiQpXr8Uj
	 H7COAFzwVchHnUoIyfQ2aY0mFMSUSVqfcWQ7ccgeqocPmyvuWbj8fHSaAnZEUADCzyQu7
	 lckxV2vXRjcDP25FhuquieEp49Cjd7zCZdI6D9+c+qWJ1YfIUsK5t8ePh1AzwqgLYZsDm
	 zzqJABmYLzEA3aV6IOOPRyZbLsHtclEWr+E8hmyWyxnuGfs2CPLAkIyhF/U+aX2i2l8yM
	 AeJ0coTBAJjWnswa/dvdzygBo06QGMtpkcILvaIvtTqfi5Z2ihYARv/rUWovqc1PLyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843844;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=SiFsLHml3KMyJlbCQsrLqVs8FvBQeFnXMay9zvzEk2g=;
	b=I88lAeDABpPtkooWdxMw86r+XWVIAuv3kdV8FNSK+zxeCSJoNsY85rDtH0I9x4HhRU1m
	 KimjPB/OYzUZu/JhWdiurcTyTSl4Kr301gSrFbYCDtblmSX56wKfv92SkDKIkS4vdlTrT
	 f/S0c0gYqPEej1RlRgAShP5GfjxBJna+/nyLpLcz2mLYczNivkHdt0rYvDKb721VIW7Rj
	 bJ485RMjwPVLrT6Z1YUvLZ1lGHH0XcDKmVjyhgbkLciNF8As0BtZxHJfP8mKlLjcg6SjK
	 eo69vBMrz5UjRFUXzaBDRd2UFL3ghhejR5LJjhFo98gabtg6EaZr3DsWVgHfNFiA7ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHEAmwCs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DAF606A31A;
	Wed,  9 Dec 2026 19:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CHEAmwCs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90661F0092B;
	Wed,  9 Dec 2026 19:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843844;
	bh=SiFsLHml3KMyJlbCQsrLqVs8FvBQeFnXMay9zvzEk2g=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=CHEAmwCsm7phsS1PXennsZzQ3jDS8dGhDE48hBHHYgOR0PKjol4xwmQ8wOapOmPZ1
	 KkJBRjXxKga0n1eJvKyeQzn2f19XtYQ/sPl0cePWutbD/ywed8mvTJF7ewzTbENp2f
	 MPJNLyAPp1OzUDe6IPquQ08Ba1NH6on7Wg8qtNyLQFOlZfokkcyA1Gmx07Er3RgadS
	 peVnfpHTl9uCOuHFxm4ZevNzL7ttfhsDHJzDI2sgWh7J8uT9hD55tVD4QJYyKFK9YT
	 F7supmF9lLjggjTn3Sgyisv+xkdn+3WDulDE9klEmEaM9E0ITcCjZFMVEcujiy8Dub
	 RX2LNuzpCkfDA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id A15CCCE054B; Wed,  9 Dec 2026 11:17:23 -0800 (PST)
Date: Wed, 9 Dec 2026 11:17:23 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
	urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Add stop_machine flavor testing to rcutorture
Message-ID: <b45ffe12-a60f-4412-a071-30fa6cf79195@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261209085331.28472-1-qiang.zhang@linux.dev>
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
In-Reply-To: <20261209085331.28472-1-qiang.zhang@linux.dev>

On Wed, Dec 09, 2026 at 04:53:31PM +0800, Zqiang wrote:
> This commita add a "stop_machine" flavor that mirrors the existing
> "tasks-rude" flavor, same preempt_disable()/preempt_enable() read-side
> critical sections, difference is the grace-period, where the tasks-rude's
> synchronize_rcu_tasks_rude() schedules a no-op work item on each online
> CPU's workqueue, this flavor use stop_machine to queue a empty function
> executes on each online CPU's stopper kthread, the memory ordering is
> provided by scheduler's context-switch, and per-CPU stopper's raw_spinlock.
> 
> Select with "torture_type=stop_machine", currently only limited to testing
> purposes.
> 
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

> ---
>  kernel/rcu/rcu.h        |  1 +
>  kernel/rcu/rcutorture.c | 33 ++++++++++++++++++++++++++++++++-
>  2 files changed, 33 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/rcu/rcu.h b/kernel/rcu/rcu.h
> index 7766c827dad5..a39e07effba3 100644
> --- a/kernel/rcu/rcu.h
> +++ b/kernel/rcu/rcu.h
> @@ -587,6 +587,7 @@ enum rcutorture_type {
>  	RCU_TASKS_TRACING_FLAVOR,
>  	RCU_TRIVIAL_FLAVOR,
>  	SRCU_FLAVOR,
> +	STOP_MACHINE_FLAVOR,
>  	INVALID_RCU_FLAVOR
>  };
>  
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index 68565d2ba6a0..d56f168e7faa 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -48,6 +48,7 @@
>  #include <linux/rcupdate_trace.h>
>  #include <linux/nmi.h>
>  #include <linux/perf_event.h>
> +#include <linux/stop_machine.h>
>  
>  #include "rcu.h"
>  
> @@ -1240,6 +1241,36 @@ static struct rcu_torture_ops trivial_ops = {
>  	.name		= "trivial"
>  };
>  
> +
> +/*
> + * Definitions for stop_machine rcu flavor torture testing.
> + */
> +
> +static int rcu_stop_machine(void *unused)
> +{
> +	return 0;
> +}
> +
> +static void synchronize_rcu_stopmachine(void)
> +{
> +	stop_machine(rcu_stop_machine, NULL, cpu_online_mask);
> +}
> +
> +static struct rcu_torture_ops stop_machine_ops = {
> +	.ttype		= STOP_MACHINE_FLAVOR,
> +	.init		= rcu_sync_torture_init,
> +	.readlock	= rcu_torture_read_lock_trivial,
> +	.read_delay	= rcu_read_delay,
> +	.readunlock	= rcu_torture_read_unlock_trivial,
> +	.readlock_held	= torture_readlock_not_held,
> +	.get_gp_seq	= rcu_no_completed,
> +	.sync		= synchronize_rcu_stopmachine,
> +	.exp_sync	= synchronize_rcu_stopmachine,
> +	.irq_capable	= 1,
> +	.name		= "stop_machine"
> +};
> +
> +
>  #ifdef CONFIG_TRIVIAL_PREEMPT_RCU
>  
>  /*
> @@ -5153,7 +5184,7 @@ rcu_torture_init(void)
>  	static struct rcu_torture_ops *torture_ops[] = {
>  		&rcu_ops, &rcu_busted_ops, &srcu_ops, &srcud_ops, &busted_srcud_ops,
>  		TASKS_OPS TASKS_RUDE_OPS TASKS_TRACING_OPS
> -		&trivial_ops, TRIVIAL_PREEMPT_OPS
> +		&trivial_ops, &stop_machine_ops, TRIVIAL_PREEMPT_OPS
>  	};
>  
>  	if (!torture_init_begin(torture_type, verbose))
> -- 
> 2.17.1
> 
