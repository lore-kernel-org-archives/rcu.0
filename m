Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680264;
	b=0IUopDSTDqjOcnb9u6SxUDXijZXZolvI+6yxWqIIh0L5POyq5dgRoGTLWR3QFQ1KHbyp
	 qbyvZy9rwrQXHi/tQIljxuglQvi5gfT/70JeGdi5F2/nOMe2OiGlqsIz9oGktqaU8G5M2
	 rOUStVXbO53yXZxc84SmAN5B43L8z7OTRidTjCL0EAeC1oN1GcSSd7cUZR5tvnMzGeRRY
	 OB7F6/lvOECnIZUKAWzSmy18zHLswh4NMTtAxJBLdfzhr2kkHDf7KuplusjmFKuoBeWbf
	 Rq82Zr8jvA77P5wHrTo8EXIniT2UT1kUHjpr5UPsiGbLkBB54aRNOxAnC6hjU9DPpPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680264;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4GyDOTUUGqORmIp/dP4UY0veFo7LcRcB4ObwmjCgcqU=;
	b=5I3Wfy+P/4i9WfZvLBaii8/lG+FxWithv7cMmoCZXrGG3W3EPv7R4KKiv0F2tVQiBxR7
	 6IW463ugsE8YeXukQ9LrBmWOweGM2OlpZzcMDMcOeSNc80vatJ3FM3e2q8pVwVlTM3jUd
	 tUHgI0EeDapzU536WtFS43S6DxQnWuW5tQqPXoX1cqJBh80LaGK9pANVEXoO0fSqOU+JP
	 9QNO/JpVuYEA0J9mShj+Bv1udrI+VjlXmpbstnWp5YcCS2hvbblmZznXJbgdaW/osCTvq
	 2byJ5JFYvmTNun89XE8VZs1Wt7b4Tfx0TMgq3sytfIPMAA2k3uuOOAMknSEFtcfZQXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+NRNCQZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 4A60C606A32F;
	Sat, 19 Dec 2026 11:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+NRNCQZ
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id AB00E1F000DA;
	Sat, 19 Dec 2026 11:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797680263;
	bh=4GyDOTUUGqORmIp/dP4UY0veFo7LcRcB4ObwmjCgcqU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K+NRNCQZtFB+vGdZgIMQ0iZeSRGTRdnwdas2IaqSWELSyZOWOPpiYutJUP+3BT25J
	 i6vTjxX9TZJclpj0QoaASROm6ZDiOniFI1AoGVAARwVGbmI7sNC1KKFQMKXlKn6pv1
	 jojIVFfujdk2TK79OAey/L6xsLikxbjgeiVnT6HLjwalct8UJEfGvEYiwVRDwN9LDw
	 T7Wed8MO9xBw315oBM0xDFe/EPsMySS4tbnXYXFekqmFX9VjCyv4mT8jQdllPwrR2Q
	 HoRi9GFDYkdJl1y6q51U3tteiCoPIcGcJrohCXA79I5HimoRN4I8IrmvO/7o0IKPTd
	 ijXTw4GxV1lBA==
Date: Sat, 19 Dec 2026 06:37:42 -0500
From: Joel Fernandes <jfern@kernel.org>
To: paulmck@kernel.org
Cc: Zqiang <qiang.zhang@linux.dev>, frederic@kernel.org,
	neeraj.upadhyay@kernel.org, boqun@kernel.org, urezki@gmail.com,
	rcu@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] rcutorture: Wait for in-flight ->deferred_free()
 before final cb_barrier()
Message-ID: <20261219113742.GA4165027@joelbox>
References: <20261210030021.127695-1-qiang.zhang@linux.dev>
 <e3cf99de-6318-4599-b078-bee267bcb17f@paulmck-laptop>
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
In-Reply-To: <e3cf99de-6318-4599-b078-bee267bcb17f@paulmck-laptop>

On 12/18, "Paul E. McKenney" <paulmck@kernel.org> wrote:
> On Thu, Dec 10, 2026 at 11:00:21AM +0800, Zqiang wrote:
> > The deferred_free callback that has passed the torture_must_stop_irq()
> > check inside rcu_torture_cb() but not yet reached cur_ops->deferred_free()
> > can be interrupted or preempted(on PREEMPT_RT) across the entire cleanup
> > sequence. it late re-queue itself behind cb_barrier()'s own callback,
> > so the barrier missed it:
> > 
> >       CPU0                                         CPU1
> >                                       rcu_torture_cb()
> >                                         torture_must_stop_irq() == false
> > 
> > rmmod rcutorture:
> > rcu_torture_cleanup()
> >   torture_cleanup_begin()
> >   stop all kthreads
> >   cur_ops->barrier()
> > 
> >                                          cur_ops->deferred_free()
> >                                          "insert this callback after
> >                                           barrier's callback"
> >                                        rcu_torture_cb() return
> > 
> >   ->barrier() return
> > 
> >   cur_ops->cleanup()
> >   "for srcu the WARN may happen"
> > 
> >   module text freed
> > 
> >                                          fires into freed module text
> >                                          when the rcu_torture_cb() is
> >                                          invoked again
> > 
> > This commit inserts a synchronize_rcu() before the final cb_barrier().
> > not just rcu, the srcu and rcu-tasks all invoke callbacks under
> > local_bh_disable(), so this wait should be synchronize_rcu() and not
> > cur_ops->sync(), because an srcu or rcu-tasks grace period would not
> > wait for these bh-wrapped readers. its wait any in-flight callbacks
> > to complete and ensured that must_stop_irq is visible after the
> > synchronize_rcu() return.
> > 
> > Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> 
> Tested-by: Paul E. McKenney <paulmck@kernel.org>
> Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> 
> Over to Joel and Boqun.

applied to rcu dev branch for consideration by Boqun for 7.6.

Thanks.


> 
> 							Thanx, Paul
> 
> > ---
> >  kernel/rcu/rcutorture.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> > 
> > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > index 68565d2ba6a0..e1bc604e6e51 100644
> > --- a/kernel/rcu/rcutorture.c
> > +++ b/kernel/rcu/rcutorture.c
> > @@ -4730,6 +4730,10 @@ rcu_torture_cleanup(void)
> >  	if (rcu_torture_can_boost() && rcutor_hp >= 0)
> >  		cpuhp_remove_state(rcutor_hp);
> >  
> > +	// Wait for running cur_ops->deferred_free() callbacks.
> > +	if (cur_ops->deferred_free)
> > +		synchronize_rcu();
> > +
> >  	/*
> >  	 * Wait for all RCU callbacks to fire, then do torture-type-specific
> >  	 * cleanup operations.
> > -- 
> > 2.48.1
> > 
