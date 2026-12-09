Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776906;
	b=qWdk1p09Gi4Zl9BgoGXDSDY7bADY3i8ekkt1Yilnv3MKyeihMxxsB2wDFIORJRrmS/cI
	 28U9ki85Z/0mNdSy7/8sH51v3XiB2hg26v8JoIx7vW8iwCGwY0vqyVN5yI79XA01HGufZ
	 77UT39C+a3XHT0M/jZDeDYVpt9x5Q8gjAqdEWGCbp1DuWcM06TjKoyHOiJKHD8ZJIimYa
	 P9qf2ePONcxi4KptCmqYZKfjA5mq8NSCIpofR5sTZZd1s7NUxSkU97E2jxDwSgP2VcY4s
	 Ch+8MWB0QjSJxBxoN/A/1m1JMX+JZudFTUCtUekmi5yFM2YBM2xEaMYT0or/DH8BA/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776906;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=e/HoyUsIGOkZn/rE7iSQgIh+4OGka6aScExkuie/PiM=;
	b=R/Shas+tectrn35KhbLXQX1wm5Ujx8T2SSUuaEPx/cdPku5yK8Y0keMb0ikvYHmpQGGl
	 B4wsrEhDnMZJpqVs2dD14kAr3FVWR2DFtVqC/pEzHv5neiDo6tX/v39zDD4ht4hAMfsDP
	 Gmpf6xyyCw8qxl+pnF8O7eFiOh6E2YXD5jzCo+drluRmxPnV0ZlNdlBe505tML/qKOFfN
	 2Og4IfxjHc8hDVlK/2bAK/95edvts2W5c2j5uEmS24BksM/IBDIktPdQGB2cSmOBd76n0
	 tiFSm/sBXB3qoFKzcCMn1+B6cPbbmoKVWYDl55xT4eEvCXsf236wtnHUiSCtER1pbtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbmB52zq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A10A606A31D;
	Wed,  9 Dec 2026 00:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbmB52zq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C58801F00A04;
	Wed,  9 Dec 2026 00:41:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796776905;
	bh=e/HoyUsIGOkZn/rE7iSQgIh+4OGka6aScExkuie/PiM=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=dbmB52zqaQvJQcHf/yIPwIUGPkqUxPKjV2b4aFbbEpyzJy51ILCJzzTZ3uQGtwVsc
	 t7d7zr93fG4Ak9jtYAmUXNUiE2AM3S3eHWK4US9yxCM4zNtgdkiQdXfAcKSf62OfAO
	 ykrbNJFIYG/e3fRJO5ona1ae0rcfooavcmMdAB8/itDghQvDdpunv45BS3t5whBjjm
	 WvQl6Gp/mwzKsYmGW7HCWGVYbmQOaj4hEU6dQCLXq/Ki2bVQG8OqIw2oWynE7vNlIB
	 w+m0X9deWFqAfP4meNxBSs3tLuTHmcdnfGSG9aFiwpYl9slLaCREOJoyLkvyQujCXA
	 N6KNSaY0rnQhg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 8B6FBCE0503; Tue,  8 Dec 2026 16:41:45 -0800 (PST)
Date: Tue, 8 Dec 2026 16:41:45 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: KunWu Chan <kunwu.chan@gmail.com>
Cc: Zqiang <qiang.zhang@linux.dev>, rcu@vger.kernel.org,
	dwmw2@infradead.org, jiangshanlai@gmail.com, josh@joshtriplett.org,
	work@onurozkan.dev, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
	urezki@gmail.com, puranjay@kernel.org, shuah@kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
Message-ID: <7815886f-cc97-407d-bd57-e3a92fb254f2@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-4-kunwu.chan@gmail.com>
 <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
 <d672ccf1b72ce44a74cf689fc2db9f08166b55f8@linux.dev>
 <CAN_Opa-bg3qot4VjnxQ4uEO2qrUx7hYM+ABjZpyzCcZQ6k70MQ@mail.gmail.com>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAN_Opa-bg3qot4VjnxQ4uEO2qrUx7hYM+ABjZpyzCcZQ6k70MQ@mail.gmail.com>

On Tue, Dec 08, 2026 at 05:50:31PM +0800, KunWu Chan wrote:
> On Tue, Dec 8, 2026 at 9:27 AM Zqiang <qiang.zhang@linux.dev> wrote:
> >
> > >
> > > On Wed, Dec 02, 2026 at 12:18:01AM +0800, Kunwu Chan wrote:
> > >
> > > >
> > > > Avoid the completion callback round trip for expedited GPs that can
> > > >  finish in the caller. If the cookie is already complete after taking
> > > >  the locks, return. When starting a GP, scan each retired rank once
> > > >  and use normal GP completion. The fastpath preserves the guarantee
> > > >  that a cookie obtained before synchronize_srcu_expedited() polls
> > > >  complete after it returns.
> > > >
> > > >  Disable preemption before taking either mutex. On a scan miss, queue
> > > >  irq_work before unlocking because the fallback callback may need a
> > > >  later GP.
> > > >
> > > >  Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > >
> > > This generally looks good, but could you please take a look at Sashiko's
> > > feedback for this patch?
> > >
> > > https://sashiko.dev/#/patchset/20261201161815.1637481-1-kunwu.chan%40gmail.com
> > >
> 
> Hi Paul.
> 
> Sashiko asked:
> > Does calling __srcu_gp_end() here still wake a kworker on the boot CPU on
> > every fastpath grace period when ss_state is SRCU_SIZE_SMALL?
> 
> When the caller starts and completes a SMALL GP, __srcu_gp_end() tries
> to queue callback work on the boot CPU even if the list is empty.
> With 16 spaced calls from a non-boot CPU, I observed 16 worker wakeups
> and 16 IPIs. In a separate case, I kept the boot worker busy so the
> work stayed pending after the first enqueue. Only one of 32 attempts
> queued the work, with no associated wakeups or IPIs.
> 
> For v2, I plan to trylock the boot CPU's sdp->lock after publishing
> GP completion and skip queueing only if the callback count is zero
> under that lock. The prototype made no queueing attempts in three
> runs of 64 GPs each with no callbacks. In separate tests, callbacks
> submitted on either side of the check targeted a later GP and ran
> after it completed.

Sounds good, looking forward to seeing what you come up with.

> > >  Thanx, Paul
> > >
> > > >
> > > > ---
> > > >  kernel/rcu/srcutree.c | 113 +++++++++++++++++++++++++++++++++++++++++-
> > > >  1 file changed, 112 insertions(+), 1 deletion(-)
> > > >
> > > >  diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> > > >  index 16b1a6b677e1..d7773825e814 100644
> > > >  --- a/kernel/rcu/srcutree.c
> > > >  +++ b/kernel/rcu/srcutree.c
> > > >  @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struct srcu_struct *ssp, int idx, u
> > > >  return sum;
> > > >  }
> > > >
> > > >  +/*
> > > >  + * Check the inactive rank once under srcu_gp_mutex. Retirement limits
> > > >  + * late increments for the wrap bound in srcu_readers_active_idx_check().
> > > >  + * Reject SLOWGP even without PROVE_RCU.
> > > >  + */
> > > >  +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> > > >  +{
> > > >  + int idx = !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> > > >  + unsigned long rdm;
> > > >  + unsigned long unlocks;
> > > >  +
> > > >  + lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> > > >  + unlocks = srcu_readers_unlock_idx(ssp, idx, &rdm);
> > > >  + if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> > > >  + return false;
> > > >  + smp_mb(); /* A, pairs with the readers' B and C. */
> > > >  + return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> > > >  +}
> > > >  +
> > > >  /*
> > > >  * Return true if the number of pre-existing readers is determined to
> > > >  * be zero.
> > > >  @@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struct rcu_head *rhp,
> > > >  EXPORT_SYMBOL_GPL(call_srcu);
> > > >
> > > >  /*
> > > >  - * Helper function for synchronize_srcu() and synchronize_srcu_expedited().
> > > >  + * Try one reader-free GP without waiting for mutexes or readers.
> > > >  + * Take both mutexes before GP start to exclude an older callback tail.
> > > >  + * Disable preemption across both mutexes to keep the GP moving.
> > > >  */
> > > >  +static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
> > > >  +{
> > > >  + unsigned long cookie, flags;
> > > >  + int cpu;
> > > >  + int ss_state;
> > > >  + struct srcu_usage *sup = ssp->srcu_sup;
> > > >  +
> > > >  + if (!srcu_init_done || rcu_scheduler_active != RCU_SCHEDULER_RUNNING ||
> > > >  + (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
> > > >  + return false;
> > > >  +
> > > >  + /* Pending callbacks are a hint to use the worker. */
> > > >  + for_each_possible_cpu(cpu)
> > > >  + if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
> > > >  + return false;
> > > >  +
> > > >  + /* Reader hint. Ordered scans follow GP start. */
> > > >  + if (srcu_readers_active(ssp))
> > > >  + return false;
> > > >  + cookie = get_state_synchronize_srcu(ssp);
> > > >  +
> > > >  + preempt_disable();
> > > >  + if (!mutex_trylock(&sup->srcu_gp_mutex))
> > > >  + goto out_preempt;
> > > >  + if (!mutex_trylock(&sup->srcu_cb_mutex))
> > > >  + goto out_gp;
> > > >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > > >  + if (poll_state_synchronize_srcu(ssp, cookie)) {
> > > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > >  + mutex_unlock(&sup->srcu_cb_mutex);
> > > >  + mutex_unlock(&sup->srcu_gp_mutex);
> > > >  + preempt_enable();
> > > >  + return true;
> > > >  + }
> > > >  +
> > > >  + ss_state = smp_load_acquire(&sup->srcu_size_state); /* See init_srcu_struct_nodes(). */
> > > >  + /* Keep per-CPU sequence maintenance in the normal driver. */
> > > >  + if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) != SRCU_STATE_IDLE ||
> > > >  + ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> > > >  + !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> > > >  + (ss_state != SRCU_SIZE_SMALL && ss_state != SRCU_SIZE_BIG)) {
> > > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > >  + goto out_cb;
> > > >  + }
> > > >  +
> > > >  + smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_funnel_gp_start(). */
> > > >  + WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> > > >  + srcu_gp_start(ssp);
> > > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > >  +
> > > >  + /* Match the scan and flip order in srcu_advance_state(). */
> > > >  + if (!srcu_readers_inactive_check(ssp))
> > > >  + goto out_reschedule;
> > > >  +
> > > >  + srcu_flip(ssp);
> > > >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > > >  + rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> > > >  + sup->srcu_n_exp_nodelay = 0;
> > > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > >  +
> > > >  + if (!srcu_readers_inactive_check(ssp))
> > > >  + goto out_reschedule;
> > > >  +
> > > >  + /*
> > > >  + * Contention can set ALLOC during a SMALL GP. Both states queue
> > > >  + * callbacks on the boot CPU. Leave allocation to the worker.
> > > >  + */
> > > >  + __srcu_gp_end(ssp, false, ss_state);
> > > >  + preempt_enable();
> > > >  + return poll_state_synchronize_srcu(ssp, cookie);
> > > >  +
> > > >  +out_reschedule:
> > > >  + /*
> > > >  + * Hand off this GP before unlocking. The caller's callback
> > > >  + * may need another GP.
> > > >  + */
> > > >  + irq_work_queue(&sup->irq_work);
> > > >  +out_cb:
> > > >  + mutex_unlock(&sup->srcu_cb_mutex);
> > > >  +out_gp:
> > > >  + mutex_unlock(&sup->srcu_gp_mutex);
> > > >  +out_preempt:
> > > >  + preempt_enable();
> > > >  + return false;
> > > >  +}
> >
> > If srcu_expedited_fastpath return false due to srcu_readers_inactive_check()
> > return false, the synchronize_srcu() need wait for at least two SRCU GP.
> 
> Yes. By the time either scan fails, the caller has already started a
> GP. The worker takes over that GP, and the fallback queues
> wakeme_after_rcu and takes a fresh snapshot for it. The callback needs
> at least the next GP, so the call spans at least two GP completions.
> 
> I plan to keep the fallback in v2 and document that cost. I tried
> polling the original cookie once after dropping the locks and
> re-enabling preemption. In both SCAN1 and SCAN2, this avoided the
> fallback callback if the worker had already completed the original
> GP. If it was still in progress, the fallback waited for the next GP.
> 
> Zqiang, do you see a simple way for the caller to wait for the
> original cookie while that GP is still in progress?

One possible trick is to let ->srcu_gp_seq_needed and friends
communicate what is required.  Of course, some care would be required
in synchronization.

							Thanx, Paul

> Thanks,
> Kunwu
> 
> >
> > Thanks
> > Zqiang
> >
> > > >  +
> > > >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> > > >  {
> > > >  struct rcu_synchronize rcu;
> > > >  @@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> > > >  }
> > > >  might_sleep();
> > > >  check_init_srcu_struct(ssp, false);
> > > >  +
> > > >  + if (!do_norm && srcu_expedited_fastpath(ssp))
> > > >  + return;
> > > >  +
> > > >  init_completion(&rcu.completion);
> > > >  init_rcu_head_on_stack(&rcu.head);
> > > >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > > >  --
> > > >  2.43.0
> > > >
> > >
