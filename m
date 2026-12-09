Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777372;
	b=IHQyOKUcH+DpqNZYOt3CX868VJHiYmUkGof+V2E+FIvEyUIJe0YKvRMeh6Dj7CWnVZC8
	 vK9nRuZjlys0frE0DTnWI++Jk9nCvyuTbGyI4SNfqwco2HzC6k9HRyiLp5/QYDwgPY/oG
	 Ze2ZmJd0iMwCAIceBiGBgr2GnhM2AX/lMURGI0tD4uC75xmufxDekdCwJBXZ9PPfcQE6r
	 2FM7okjUQI87BUupuds23HpmWY79yrn/+C6jfXtcy21CsyWUuAQrXob8Y8u0HwmPIjtmv
	 22F6pAaTocY/8Kog7tqbYvMfpGbvf1TwxfPiU44xrLXwUHDNdhov/kzjkTCKtfm49Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777372;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=bV7q8/5MTxxSWPp8HkaDaG0WtjYwagySCydjvj8lLUE=;
	b=Vv6t8nkB2LE8mnPbnWzrlodJXJ1IMnum72k/O+4/I5PSfUpSOZse3EUwtZIVIja6nsQx
	 BIpCNKpno+gA9uTey5UzGEy+paGnZTxrbokVMOyd5vSvrs/egLjcGH/goxB250x1rSyPl
	 xwYRhmLJ9VJlFeIaGGYSYB43goE27pj7WiGuDrNIubAS5k/2c+HWACHlE4PLLPfEuiJfZ
	 L9+/PQoPP9VIODja0cHNDZxbt/DxjWV//qf1a5BUO2VmviMEdgr++1WK6uX9coua/6LN7
	 dq9IwtNYRmAhRsC4+rYtwlE5Nb8W3uvCF+Zu0TULcxlDJYCjyM//GIeMFPb0YKAtkHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUCUl3ae;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8374F606A31D;
	Wed,  9 Dec 2026 00:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUCUl3ae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5CD1F0092B;
	Wed,  9 Dec 2026 00:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777372;
	bh=bV7q8/5MTxxSWPp8HkaDaG0WtjYwagySCydjvj8lLUE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=TUCUl3aegFLXa7eUs+M4Jlioetzt7CPzzJdfuAR5s61O+yHt8x/Dd7cuRDcugJDNB
	 7D5NPnlCQCaNHXJ/8TGVwv34NJEU3jcidJQBVS1ZKxAsvWRBejLGJfu1p1NJbYhuqI
	 mtpYIkKkhJZcnleXjClBSe9fZ9qjI5VwHbjKK+yqB2z29bvAnP1VExHRkkiW9ov3vb
	 ObVByBjSF0iGMc7TcpjNfO+sMOGQtbDkOaiM5mEHVJkhd2nw1I6W+I+Tsy2JisdlqV
	 TZB2D5cB2mfITND/BULess6DmeJAptlWuHBqh5TeUXzKiiX13XPnAjCPxbF1JHVQEz
	 C3pTxk4OZzYzA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id D2454CE0503; Tue,  8 Dec 2026 16:49:31 -0800 (PST)
Date: Tue, 8 Dec 2026 16:49:31 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
	urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Fix null-ptr oops in rcu_gpwrap_lag_cleanup()
Message-ID: <21e0a6f4-ea12-4430-b798-0d6225bce6c3@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261207094703.8383-1-qiang.zhang@linux.dev>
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
In-Reply-To: <20261207094703.8383-1-qiang.zhang@linux.dev>

On Mon, Dec 07, 2026 at 05:47:03PM +0800, Zqiang wrote:
> For RCU testing, the gpwrap_lag module parameter is enabled by default,
> and provides ->set_gpwrap_lag(), so the rcu_torture_cleanup() always
> invokes rcu_gpwrap_lag_cleanup() without checking whether the gpwrap_lag
> hrtimer was setup. if any of the many initialization steps fails before
> rcu_gpwrap_lag_init() has run, the statically allocated gpwrap_lag_timer
> is still in uninitialized state, the hrtimer_cancel() on such a
> never-initialized timer, will trigger the following oops:
> 
>     Oops: general protection fault, probably for non-canonical address
>     0xdffffc0000000002: 0000 [#1] SMP KASAN PTI
>     KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
>     RIP: 0010:hrtimer_active+0x54/0x280
>     Call Trace:
>     <TASK>
>      hrtimer_try_to_cancel+0x6b/0x530
>      hrtimer_cancel+0x10/0x20
>      rcu_torture_cleanup+0x9e4/0xe40 [rcutorture]
>      rcu_torture_init+0x16c7/0x3ff0 [rcutorture]
>      do_one_initcall+0x64/0x430
>      do_init_module+0x292/0x6e0
>      load_module+0x5ac6/0x6f10
>      idempotent_init_module+0x357/0x6e0
>      __x64_sys_finit_module+0x10c/0x160
> 
> This was reproduced: insmod rcutorture.ko stall_cpu=360 stall_cpu_block=1
> 
> This commit Add a gpwrap_start flag that rcu_gpwrap_lag_init() sets only
> after the timer has been successfully set up and started, and guard all of
> rcu_gpwrap_lag_cleanup() on it.
> 
> Fixes: aafe12f98064 ("rcutorture: Perform more frequent testing of ->gpwrap")
> Signed-off-by: Zqiang <qiang.zhang@linux.dev>

Tests passed, but given that rcu_gpwrap_lag_init() is invoked after
torture_shutdown_init(), isn't it possible for rcu_gpwrap_lag_init()
and rcu_gpwrap_lag_cleanup() to run concurrently?

Yes, this is pre-existing, and yes, this would be a corner case.
And maybe I am confused.  But if I am not confused, it would be good to
fix this as well, most likely in a separate patch.

							Thanx, Paul

> ---
>  kernel/rcu/rcutorture.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> index 49a259e55834..8e3a16993b5c 100644
> --- a/kernel/rcu/rcutorture.c
> +++ b/kernel/rcu/rcutorture.c
> @@ -4627,6 +4627,7 @@ static enum cpuhp_state rcutor_hp;
>  
>  static struct hrtimer gpwrap_lag_timer;
>  static bool gpwrap_lag_active;
> +static bool gpwrap_start;
>  
>  /* Timer handler for toggling RCU grace-period sequence overflow test lag value */
>  static enum hrtimer_restart rcu_gpwrap_lag_timer(struct hrtimer *timer)
> @@ -4666,15 +4667,19 @@ static int rcu_gpwrap_lag_init(void)
>  	gpwrap_lag_active = false;
>  	hrtimer_start(&gpwrap_lag_timer,
>  		      ktime_set((gpwrap_lag_cycle_mins - gpwrap_lag_active_mins) * 60, 0), HRTIMER_MODE_REL);
> +	gpwrap_start = true;
>  
>  	return 0;
>  }
>  
>  static void rcu_gpwrap_lag_cleanup(void)
>  {
> -	hrtimer_cancel(&gpwrap_lag_timer);
> -	cur_ops->set_gpwrap_lag(0);
> -	gpwrap_lag_active = false;
> +	if (gpwrap_start) {
> +		hrtimer_cancel(&gpwrap_lag_timer);
> +		cur_ops->set_gpwrap_lag(0);
> +		gpwrap_lag_active = false;
> +		gpwrap_start = false;
> +	}
>  }
>  static void
>  rcu_torture_cleanup(void)
> -- 
> 2.17.1
> 
