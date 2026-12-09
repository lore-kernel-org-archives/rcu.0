Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777424;
	b=u8CjcOyPf8rVwwGSLZBWoWH4V6ooyLM5fww5Ofsyg8YSRDlh/KmoGceEE9SJnPmp3DwW
	 84+vA8KaCPr2mzGEMbhidv1kd0wYCX1okigAiUgEVz9ZWZsoA2+mZJtYzU1ynA78EubHw
	 S2u8PFlK3fqY0BsPsBPT5bJFiVcY9v7evTbQfiYy68RB/Rr0TD3Qzjpnbg2mGSNChkqLU
	 ZFCSEq9K+UkYsPoDLPDXa1nJq27zype3lVHycu1eWZ+NshylwC0ldAJJ56GB2aVow1hEl
	 5auo/+bClE9abRfcb+UnQaqoqtYGvsSwbReOna4Q5Cnx9vvZxlexEC30dJt7D+HA7+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777424;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=g8NHos4ly1On4QZP89CyRYb2i5T1BtLtKHX0z7jgwyo=;
	b=Co0SB2sk4WC8qVf/kn6r8Z2lEbdoPuVWMzE7Ez1S9vdfADQO4U1nXg9LGWy2GE3WsCZP
	 w1gPaVYVj5tED2A3UnU1X7bqz4j6r5j3Ftw34rwBEVYVYcD7U9SAAUk4HwFxsv13nPG+u
	 GC+GvSa8FSywHsk34fg+yo4rui37+PwyfHKMCmgDjS+12yEGRLJYSxqDaEM7n/YnCpv7b
	 gyWU4MCup9bcX305aCNUo/dfM+/nuX4Ys+oSnxG+3PP6A4hVw4TGOyUOyrLfhu8juhNt2
	 fp2Y7Z6rwu/tZzRMabv1y7PnhjNRh5j16YKz+kCEJbZQWkby7Pbw9itaJbaQGgLx7GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4lGUDmQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DE1606A320;
	Wed,  9 Dec 2026 00:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4lGUDmQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2248B1F0092B;
	Wed,  9 Dec 2026 00:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777424;
	bh=g8NHos4ly1On4QZP89CyRYb2i5T1BtLtKHX0z7jgwyo=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=j4lGUDmQBvzkVa3QKn7LFXL5w4SgRsNP0aDD4hNnuxnL79bdb0ee26S8DvxJv+6yh
	 DjK0K0gap0rpBxt+qweV5I+pZJ704GpRAY4oKDEp9hMDGO5oBSnlFFppwxYC1BWMgm
	 BMWdE/KC5AemiquI1TXbzHVBpTVxgH9fKb74X5+cK2RS0sw5BMquotVSZw9K3XNkzX
	 49mTBDadW842k/CbSKhh4ktoyVL/+ttqM8DSju7+ZPC5yYOE4PnI96ec+GrMBYFD7N
	 hm07td8NyfkkNesy0UIUUi74noiFmIbskhWuAm4E+28wziZM8kO33pLRxcucjIL1M/
	 dAKJ0xgngNECA==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id E4998CE0503; Tue,  8 Dec 2026 16:50:23 -0800 (PST)
Date: Tue, 8 Dec 2026 16:50:23 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Zqiang <qiang.zhang@linux.dev>
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
	urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rcutorture: Fix null-ptr oops in rcu_gpwrap_lag_cleanup()
Message-ID: <eb364a5b-d554-444a-9c4b-e5abc9da8458@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261207094703.8383-1-qiang.zhang@linux.dev>
 <21e0a6f4-ea12-4430-b798-0d6225bce6c3@paulmck-laptop>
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
In-Reply-To: <21e0a6f4-ea12-4430-b798-0d6225bce6c3@paulmck-laptop>

On Tue, Dec 08, 2026 at 04:49:31PM -0800, Paul E. McKenney wrote:
> On Mon, Dec 07, 2026 at 05:47:03PM +0800, Zqiang wrote:
> > For RCU testing, the gpwrap_lag module parameter is enabled by default,
> > and provides ->set_gpwrap_lag(), so the rcu_torture_cleanup() always
> > invokes rcu_gpwrap_lag_cleanup() without checking whether the gpwrap_lag
> > hrtimer was setup. if any of the many initialization steps fails before
> > rcu_gpwrap_lag_init() has run, the statically allocated gpwrap_lag_timer
> > is still in uninitialized state, the hrtimer_cancel() on such a
> > never-initialized timer, will trigger the following oops:
> > 
> >     Oops: general protection fault, probably for non-canonical address
> >     0xdffffc0000000002: 0000 [#1] SMP KASAN PTI
> >     KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
> >     RIP: 0010:hrtimer_active+0x54/0x280
> >     Call Trace:
> >     <TASK>
> >      hrtimer_try_to_cancel+0x6b/0x530
> >      hrtimer_cancel+0x10/0x20
> >      rcu_torture_cleanup+0x9e4/0xe40 [rcutorture]
> >      rcu_torture_init+0x16c7/0x3ff0 [rcutorture]
> >      do_one_initcall+0x64/0x430
> >      do_init_module+0x292/0x6e0
> >      load_module+0x5ac6/0x6f10
> >      idempotent_init_module+0x357/0x6e0
> >      __x64_sys_finit_module+0x10c/0x160
> > 
> > This was reproduced: insmod rcutorture.ko stall_cpu=360 stall_cpu_block=1
> > 
> > This commit Add a gpwrap_start flag that rcu_gpwrap_lag_init() sets only
> > after the timer has been successfully set up and started, and guard all of
> > rcu_gpwrap_lag_cleanup() on it.
> > 
> > Fixes: aafe12f98064 ("rcutorture: Perform more frequent testing of ->gpwrap")
> > Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> 
> Tests passed, but given that rcu_gpwrap_lag_init() is invoked after
> torture_shutdown_init(), isn't it possible for rcu_gpwrap_lag_init()
> and rcu_gpwrap_lag_cleanup() to run concurrently?
> 
> Yes, this is pre-existing, and yes, this would be a corner case.
> And maybe I am confused.  But if I am not confused, it would be good to
> fix this as well, most likely in a separate patch.

Oh, and other than that:

Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

Over to Joel and Boqun.

							Thanx, Paul

> > ---
> >  kernel/rcu/rcutorture.c | 11 ++++++++---
> >  1 file changed, 8 insertions(+), 3 deletions(-)
> > 
> > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > index 49a259e55834..8e3a16993b5c 100644
> > --- a/kernel/rcu/rcutorture.c
> > +++ b/kernel/rcu/rcutorture.c
> > @@ -4627,6 +4627,7 @@ static enum cpuhp_state rcutor_hp;
> >  
> >  static struct hrtimer gpwrap_lag_timer;
> >  static bool gpwrap_lag_active;
> > +static bool gpwrap_start;
> >  
> >  /* Timer handler for toggling RCU grace-period sequence overflow test lag value */
> >  static enum hrtimer_restart rcu_gpwrap_lag_timer(struct hrtimer *timer)
> > @@ -4666,15 +4667,19 @@ static int rcu_gpwrap_lag_init(void)
> >  	gpwrap_lag_active = false;
> >  	hrtimer_start(&gpwrap_lag_timer,
> >  		      ktime_set((gpwrap_lag_cycle_mins - gpwrap_lag_active_mins) * 60, 0), HRTIMER_MODE_REL);
> > +	gpwrap_start = true;
> >  
> >  	return 0;
> >  }
> >  
> >  static void rcu_gpwrap_lag_cleanup(void)
> >  {
> > -	hrtimer_cancel(&gpwrap_lag_timer);
> > -	cur_ops->set_gpwrap_lag(0);
> > -	gpwrap_lag_active = false;
> > +	if (gpwrap_start) {
> > +		hrtimer_cancel(&gpwrap_lag_timer);
> > +		cur_ops->set_gpwrap_lag(0);
> > +		gpwrap_lag_active = false;
> > +		gpwrap_start = false;
> > +	}
> >  }
> >  static void
> >  rcu_torture_cleanup(void)
> > -- 
> > 2.17.1
> > 
