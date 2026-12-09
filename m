Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796839463;
	b=KrIfCeWGf07wM7fAwwjWL8ygTl+5U2JBF+eedCeDcpCNbn4y+vXa0J0tJdpEIWOfS0uh
	 xnv6qzmLLxVR0hjI/UpKuTwdYkHtwo8LntBV8i737u7hr6KoglrOYA0SWu+zVx1398D3V
	 2GQnsj8J5SAUH8scK5TNFVFwmSooFx1PiLu1mnOdvraO9KhVDzKr1UfmSavwYo59v/fII
	 0fYxgzk5udiGz4lL4ruu+oWK700fbDj/Q6hHK3DJYKCNM5WiIYhG2CRIeAlVm716FCVEH
	 PCVWOOn8URvvoN8/bPi+wbjaji0mkDrZc0wIWRHZ5mEmWd7KReTGyhZvSztmRMZQaVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796839463;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=CrACa5Akgb623/vsjJqe/5p03ZsrpjTwtXAk8t3oWLs=;
	b=tzV7TFw1Y9BB2jwmcUh0pUT+Oo/MTPqwhYU1mO/ZDh+6FkjsCue8L/pNcFWnJsALs+Ao
	 ZDO+5eVEvLJzisQI4bQU03SDxCPJ7Ref49lzbsdT4426n/eyIZMJiSl0FxEYJRvHg33dU
	 BZY3C4sUojt+svnzOuJb3095wXxie1kc+EPtZtqcTtzzVXxFl+X4fY9lWiBxSurTVJz8K
	 hBB5aNqIUmEZRrpua9Y99mngQ9uNmfsofonBv4yddcIt76l9P+s4ekQoy32Y51uW6eX36
	 dipAJ3JZYFVwpMFxJdpSWorYoCITJJ8MvIp+WylGInIsDXUlQIvLzMjbouZY4I/qnnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niEtxPqK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C712606A31A;
	Wed,  9 Dec 2026 18:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niEtxPqK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 227061F0092B;
	Wed,  9 Dec 2026 18:04:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796839463;
	bh=CrACa5Akgb623/vsjJqe/5p03ZsrpjTwtXAk8t3oWLs=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=niEtxPqKp22w9UbVb/uBSN1UYYEv7MRFtT92VuApkx1c4iGM5dpIeSIVWj2s4f/QS
	 GFDvlB2uF4udQHv2Dop8TzWtD0eDY/ftwpAtgVnQUPvrjYjiCt1gzTvHCOCZiTsOf0
	 jIk4xosx+mZXmK8eQsEpnmZyDypvxAfJgsP0V/NFmdrULoz6AINybxJlY4RwNo+coR
	 RW04qX4AMRSxuRXU58D5ETSy0hgZQV8EodoiHIfrv6dEVREYR7iEavfk9namZdmzBE
	 pD2wTXMdxN8BOsLUGxJuYvxR5ow2TQX8GF88RfFdViqvZA68eKZ6mPhMZWVDP0A+LG
	 UW8Nk0yKng3bw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id D5D79CE054B; Wed,  9 Dec 2026 10:04:22 -0800 (PST)
Date: Wed, 9 Dec 2026 10:04:22 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
	urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Fix null-ptr oops in rcu_gpwrap_lag_cleanup()
Message-ID: <2c239192-c40d-4967-a397-211a26f76f92@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261207094703.8383-1-qiang.zhang@linux.dev>
 <21e0a6f4-ea12-4430-b798-0d6225bce6c3@paulmck-laptop>
 <a3449e0da873dda0dc911cf369d4720ca9dd8ad1@linux.dev>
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
In-Reply-To: <a3449e0da873dda0dc911cf369d4720ca9dd8ad1@linux.dev>

On Wed, Dec 09, 2026 at 12:05:35PM +0000, Zqiang wrote:
> > 
> > On Mon, Dec 07, 2026 at 05:47:03PM +0800, Zqiang wrote:
> > 
> > > 
> > > For RCU testing, the gpwrap_lag module parameter is enabled by default,
> > >  and provides ->set_gpwrap_lag(), so the rcu_torture_cleanup() always
> > >  invokes rcu_gpwrap_lag_cleanup() without checking whether the gpwrap_lag
> > >  hrtimer was setup. if any of the many initialization steps fails before
> > >  rcu_gpwrap_lag_init() has run, the statically allocated gpwrap_lag_timer
> > >  is still in uninitialized state, the hrtimer_cancel() on such a
> > >  never-initialized timer, will trigger the following oops:
> > >  
> > >  Oops: general protection fault, probably for non-canonical address
> > >  0xdffffc0000000002: 0000 [#1] SMP KASAN PTI
> > >  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
> > >  RIP: 0010:hrtimer_active+0x54/0x280
> > >  Call Trace:
> > >  <TASK>
> > >  hrtimer_try_to_cancel+0x6b/0x530
> > >  hrtimer_cancel+0x10/0x20
> > >  rcu_torture_cleanup+0x9e4/0xe40 [rcutorture]
> > >  rcu_torture_init+0x16c7/0x3ff0 [rcutorture]
> > >  do_one_initcall+0x64/0x430
> > >  do_init_module+0x292/0x6e0
> > >  load_module+0x5ac6/0x6f10
> > >  idempotent_init_module+0x357/0x6e0
> > >  __x64_sys_finit_module+0x10c/0x160
> > >  
> > >  This was reproduced: insmod rcutorture.ko stall_cpu=360 stall_cpu_block=1
> > >  
> > >  This commit Add a gpwrap_start flag that rcu_gpwrap_lag_init() sets only
> > >  after the timer has been successfully set up and started, and guard all of
> > >  rcu_gpwrap_lag_cleanup() on it.
> > >  
> > >  Fixes: aafe12f98064 ("rcutorture: Perform more frequent testing of ->gpwrap")
> > >  Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> > > 
> > Tests passed, but given that rcu_gpwrap_lag_init() is invoked after
> > torture_shutdown_init(), isn't it possible for rcu_gpwrap_lag_init()
> > and rcu_gpwrap_lag_cleanup() to run concurrently?
> 
> This should not be concurrent due to fullstop_mutex lock (torture_init_begin/torture_init_end).
> and (torture_cleanup_begin)

Very good!

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

							Thanx, Paul

> Thanks
> Zqiang
> 
> 
> > 
> > Yes, this is pre-existing, and yes, this would be a corner case.
> > And maybe I am confused. But if I am not confused, it would be good to
> > fix this as well, most likely in a separate patch.
> > 
> >  Thanx, Paul
> > 
> > > 
> > > ---
> > >  kernel/rcu/rcutorture.c | 11 ++++++++---
> > >  1 file changed, 8 insertions(+), 3 deletions(-)
> > >  
> > >  diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > >  index 49a259e55834..8e3a16993b5c 100644
> > >  --- a/kernel/rcu/rcutorture.c
> > >  +++ b/kernel/rcu/rcutorture.c
> > >  @@ -4627,6 +4627,7 @@ static enum cpuhp_state rcutor_hp;
> > >  
> > >  static struct hrtimer gpwrap_lag_timer;
> > >  static bool gpwrap_lag_active;
> > >  +static bool gpwrap_start;
> > >  
> > >  /* Timer handler for toggling RCU grace-period sequence overflow test lag value */
> > >  static enum hrtimer_restart rcu_gpwrap_lag_timer(struct hrtimer *timer)
> > >  @@ -4666,15 +4667,19 @@ static int rcu_gpwrap_lag_init(void)
> > >  gpwrap_lag_active = false;
> > >  hrtimer_start(&gpwrap_lag_timer,
> > >  ktime_set((gpwrap_lag_cycle_mins - gpwrap_lag_active_mins) * 60, 0), HRTIMER_MODE_REL);
> > >  + gpwrap_start = true;
> > >  
> > >  return 0;
> > >  }
> > >  
> > >  static void rcu_gpwrap_lag_cleanup(void)
> > >  {
> > >  - hrtimer_cancel(&gpwrap_lag_timer);
> > >  - cur_ops->set_gpwrap_lag(0);
> > >  - gpwrap_lag_active = false;
> > >  + if (gpwrap_start) {
> > >  + hrtimer_cancel(&gpwrap_lag_timer);
> > >  + cur_ops->set_gpwrap_lag(0);
> > >  + gpwrap_lag_active = false;
> > >  + gpwrap_start = false;
> > >  + }
> > >  }
> > >  static void
> > >  rcu_torture_cleanup(void)
> > >  -- 
> > >  2.17.1
> > >
> >
