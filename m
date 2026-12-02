Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796233222;
	b=rqg4Q1qXmUVpsruFPSWm7p3JQc4lb5KzNq2+UI49qmV4BI1gdyRVYuZeBPZYUUunHKyI
	 A3dDBx44xX968KX1cf9TQSNRYwXrTCqTwU2qFLq5YSQ4G1LkQG83dPJNaJDLEQbZ49IX8
	 3LYYgQLZfuVH/eUX4XCxgJtuNbZeMTp80eLFguudeHyIN1rmdlKdV6EVOVk6sCK9z8Icd
	 VWQVN6eWXadkF8iQkvRbJInDzHZACt0SGXNWfE+AZtcuDjzbBXC80nzRSwHJgcgv5GPND
	 A8PFciPD7m/V73rqsDGY1F/1zE9UINYpzp11z5YNu6dZYlaAkr37sAIeNAgpnWaHp2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233222;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UHg2hgrFOHxZvx4B1m8ztMw9SUu0RB4rcsuGRWwjTbE=;
	b=gdIwadpr9MporLaqAMvM+kOKJR9akaHE0RdUDr78cVl2eHpk1T+2tCONES2yRa6/+6J5
	 PvFuNVGnstAKwSSXOuvKSXTcuzVJvRK84cbUsW7BvNYitfX0e7WwYAwWOHRwl7LNsZxeM
	 n6Mn8MqwhAAWUNmnCImYyHDAGRVxglkC5S5rdDhXcV+y43IKt+bjXkTr5xZq0+iSmuL/J
	 YJKTyzjGuopQKfP/LqE5OA7InATlHFvNd1t7w6xgpkodAn05ytydjLY50z49L9dE6fffh
	 4vGezk4ogXVKvbcDjPvGOyvyinJZ17uAaqK0o1pgmgmcydIfZ+OuroFfEfk7cn3eM1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6ObVqu3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1C20D606A687;
	Wed,  2 Dec 2026 17:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N6ObVqu3
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 963201F000C1;
	Wed,  2 Dec 2026 17:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796233222;
	bh=UHg2hgrFOHxZvx4B1m8ztMw9SUu0RB4rcsuGRWwjTbE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N6ObVqu3B0DBv86pVnyUyciwK0U0yao3jECT0+XQOtqkKUnFRB+wQoT+Q/W0O2+lb
	 94osAKtcREeP6Ot7XNW4tGqDqeV8146ucnbWa4PBsQGQFVfJbRO78wfg0XGnrBYezb
	 z3oGMIfCe5VQXmhW+5L2L0Jh2a0YhEdNMAQqEcluqtW5txPq16owIdaJMjjOc3CNh+
	 bPXYD9qh0yH98RLwmFs5iOaG4kbTHXEeNIyzm7nEkxM53OLUxOaYV6h+FRh7gJej5W
	 EEqI01jD55j5pQp12Fdw4ef/3zkTUS/+ExSIFFPrldrwzYjBd/uwVTcDJzvCcimlSq
	 H+17UVoZDmu9Q==
Date: Wed, 2 Dec 2026 12:40:20 -0500
From: Joel Fernandes <jfern@kernel.org>
To: paulmck@kernel.org
Cc: Kunwu Chan <kunwu.chan@gmail.com>, dave@stgolabs.net,
	josh@joshtriplett.org, frederic@kernel.org,
	neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, boqun@kernel.org,
	urezki@gmail.com, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, jiangshanlai@gmail.com,
	qiang.zhang@linux.dev, linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org, Kunwu Chan <chentao@kylinos.cn>
Subject: Re: [PATCH v3 2/7] rcutorture: Require debug_objects flag for
 debug-objects test
Message-ID: <20261202174020.GA4092025@joelbox>
References: <20261128142729.3756679-1-kunwu.chan@gmail.com>
 <20261128142729.3756679-3-kunwu.chan@gmail.com>
 <f9578a29-46c1-464e-9861-f3967a00275d@paulmck-laptop>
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
In-Reply-To: <f9578a29-46c1-464e-9861-f3967a00275d@paulmck-laptop>

On 12/02, "Paul E. McKenney" <paulmck@kernel.org> wrote:
> On Sat, Nov 28, 2026 at 10:27:24PM +0800, Kunwu Chan wrote:
> > rcu_test_debug_objects() checks for missing callback and barrier
> > operations only when ->debug_objects is set.  With the flag clear,
> > execution falls through to the test even if those operations are
> > missing.
> > 
> > With CONFIG_DEBUG_OBJECTS_RCU_HEAD=y and rcutorture.object_debug=1,
> > the trivial flavor can therefore call a NULL function pointer.
> > 
> > Skip the test for flavors that do not set ->debug_objects.
> > 
> > Signed-off-by: Kunwu Chan <chentao@kylinos.cn>
> 
> Nice, but one issue below.
> 
> 							Thanx, Paul
> 
> > ---
> >  kernel/rcu/rcutorture.c | 9 +++++++--
> >  1 file changed, 7 insertions(+), 2 deletions(-)
> > 
> > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > index 67fc770abc102..1648e6369d809 100644
> > --- a/kernel/rcu/rcutorture.c
> > +++ b/kernel/rcu/rcutorture.c
> > @@ -4774,8 +4774,13 @@ static void rcu_test_debug_objects(void)
> >  		return;
> >  	}
> >  
> > -	if (WARN_ON_ONCE(cur_ops->debug_objects &&
> > -			(!cur_ops->call || !cur_ops->cb_barrier)))
> > +	if (!cur_ops->debug_objects) {
> 
> Could you please do something here like a:
> 
> 		WARN_ON_ONCE(IS_BUILTIN(CONFIG_RCU_TORTURE_TEST));
> 
> This allows us to spot this sort of misconfiguration in things like
> torture.sh, so that we can fix them.

Paul's suggestion makes sense to me, I have proactively applied this 7 patch series
for v7.6 for further review and testing. Thanks!

Don't need to send another iteration if this is the only change for this
particular patch, here is the final patch:
https://git.kernel.org/pub/scm/linux/kernel/git/rcu/linux.git/commit/?h=dev&id=46640c462c609b28547d1f41a40c43640bc4dad7

thanks,

Joel Fernandes

> 
> > +		pr_alert("%s: %s does not support debug-object testing\n",
> > +			 KBUILD_MODNAME, cur_ops->name);
> > +		return;
> > +	}
> > +
> > +	if (WARN_ON_ONCE(!cur_ops->call || !cur_ops->cb_barrier))
> >  		return;
> >  
> >  	struct rcu_head *rhp = kmalloc_obj(*rhp);
> > -- 
> > 2.43.0
> > 
