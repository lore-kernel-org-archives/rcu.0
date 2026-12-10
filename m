Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796869599;
	b=tk5vJka1Y4BSR+LPdSRm/xAJziJidRmUdyubD5BQl431Cm8QHTvGOGQI8qV1UJsm+vaT
	 LRpYZoQvGpn0rLOXoNQCKLSP6yB2caATvmohzQ19PPRbaAJLX8rLcPSMU8+epX/gcdtAV
	 h+wytaWgYcpfYaHvgIPj7K3jeQjHcCAn2dhGLSg9TCMWg03fNFwhugTcqSAqgzMtL03LQ
	 CWJv9neLCj9JvomkHgV7VqfETSw5rxWzdAi+8HC2Nnv1/xiYIMFpCDWCKiUW6phmdjcgu
	 kPXt8aF+z2Wudb2HyHjIBRJJEpKLifiatpQjowkMKlYrOjYXgM1YIkvRjELM+oVOZdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796869599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lXXC3hr4NTAAxIIygoojRpwq9RTXb2nxtg2v5WCkwXw=;
	b=Wceif3h1myacEC8vGan3HGhun0C5yT6CR0lOFosjp1qJVtNn+UTIV/1PnrjqMUfSweep
	 spWZsbTaDSM7BemCafKCXo5YNYDDdB17S12seqexstO/4nfEUEt76KxWR3TSHv8ehlnZ9
	 uqqHJMMSPT8CV102eVyr7wNlyT0aiu8ObY5ZNM/U3TTXliPCCbes0Jfk0DOaEocfM0cBj
	 MgDRUXOqRGlAEiX02TXtf37F/N/DAYVyrZWG0hSRTCP35clQr/dHF8yi/M2dN8DCC9p/p
	 97v0jB00Cq/jxNA9NJBjnTwAqNOFr5iGxXNrkGSCjN6I8dR7kCM+t60MikltyK9DgRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+x119F2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9642606A31D
	for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 02:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9642606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H+x119F2
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1082so105685e9.3
        for <rcu@vger.kernel.org>; Wed, 09 Dec 2026 18:26:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796869596; cv=none;
        d=google.com; s=arc-20260327;
        b=DuyzVYGfkNXqYnXKfRg1i+qXzWpEPf0rzbnX3J6LLzyKdIGrr43K7gfmZwr41qIVh6
         r2bmAxMWbGD7G3mOUSeuSeKw4l5r8FF95uhuzZtREK/Wg6S8gHribHzaYinhYzoLaGbU
         TQOV39mpWnJGUKT/oFshitAr8FEnr5rkR5b0jCJ/B8RcUBL8oDRR8SlHSVMy/cexcy03
         An5TBb7LwZlbwGnBHpynGT/d5FUmcVRCrBvA5sOvNytkBCjz5CPUbAxN8L66cF253TJl
         rYEBNRrwRoUbWBlRfETSHGbFhDRGbT5rnZPcyIXTzSCrpM5Qxa6SCluYLfYAH5U+RJjt
         plFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=lXXC3hr4NTAAxIIygoojRpwq9RTXb2nxtg2v5WCkwXw=;
        fh=CkJBrerajUuuuQ7+EqQetHK2XrIqRS0S2EeFPp/p788=;
        b=riv/luY4fnI7tzOyUorEH7XFZlSFQdeSwFHRvIDGAVcd4VwSv3CC6FOh3awLdawWmP
         5Qwe0s6k9jU/WZknzeLeHTO5OKsZHmkzGtNli0on6i26TwuJjaF1yDprRiU0uUJ73O4v
         wj9PEZTt8CF36ncSF2Lv1+5xd1f+IaNQrbw1EOUHN0T93W77C98TqsohxTWzecFWjCBI
         TT1Kvt+gzqUpYCU90/iu2LlxkM1nA3mC+BnrkvPU9gSfr7YnB20UgTI7kooF5dLnc876
         Od1r5YoJ35O1Ty2k+I5sXl6GPkJvk7QJgaPzzGWybhpZ5RtV2nTpG91i3WftEw5GOxc7
         RLXg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796869596; x=1797474396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lXXC3hr4NTAAxIIygoojRpwq9RTXb2nxtg2v5WCkwXw=;
        b=H+x119F2J/F8uhn5L46Z+mKEBzB2wPAsX0zI/JdW8LIbt4T3ZutP1k3BDbouq2Oew7
         RnKqAWA7hpdal/+suSGa9+EU2YT+NCE+CWxPEskX956YUYRsNUQ8xLDqPCTq6CNY/b+g
         ErdprQd/n/P6qfacX20HMIu8jd4hA4koK8Qpqj5gPJyYHpnJKWiLv19FmnYD4c4nghnN
         ZJTPsq6Q5dHvsEowXQ1fy5LgoqJkHBOIRTS9G3KM1gZXkgKgSdr3XGpNH4v+72ENLFPU
         TNwkQpbZ9ryRZuiNA63cE1NwBAkrsYUXshE9ZpnIHbo782Zhb2M9pXxqyzyVEnVmvoAN
         pt8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796869596; x=1797474396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lXXC3hr4NTAAxIIygoojRpwq9RTXb2nxtg2v5WCkwXw=;
        b=MswTV+YRQSQ/yXwLaB+07BtVWTGCqRhWNikvgO751Ib8HcaGl4eEQ0QZmMP2V+yEhn
         WmMg7ETw46HS4mkh9VwFcWjmZ3POlqqCfsZ86HRQvw8jgYgrBo7HhWztolY8xb4xtZ5Z
         dQ7cCW+EvAFtm2UxacsNbQR60w34xUp0dyrgNguV97N9iDlQjPoSjcgbr28y+lwf4TNs
         f/5YiuWzWbFeDxKrFdoeJk/TzkGSwmIp2dhCBe94JfWPbR/aac6p1Wfz3k+hmZHRRcyz
         OuxYQ0bTwyJEkfix5jV1wiopEQOyfC+qWyWJyvD4Aoa0rlv43nHPHQAljcRXZ84Cqk8y
         iqIg==
X-Forwarded-Encrypted: i=1; AL+hErG1ZuRv5bexFunc4KA0o2YtkCBtO47rFnIQ+KnlurbuRCnMdUJtkC6GpquxodQhBfg+16g=@vger.kernel.org
X-Gm-Message-State: APuU4Z860x0LKjyUb3Vx98DKMzMP6pYI8dsOzQZ0/po9Mcg/D7UhFTKk
	RuaeywNEpG7sZES21BiM/Jz6JDk6QVve4sflTibgqy2JjeoaBvgQYahe/21YGOFetKtZWMKwCd/
	tdc1FX4PL3bw2dUDrrz/pO5YLe5nEbkI=
X-Gm-Gg: AZFdTZeggk7rprT5Hn14LyAArGRzHdTtT0iI0DbDfkDR434bieA7ppq5do70BV8fpHd
	MCTwW3PwkBBOj/oj23AbCHVbS2N9mRAKC2tbgQ/zsnHtJGtVGGRKxYmBzDDxyEpKLyqNjBWdyHs
	/ZAHGVTieHShH2C0aOU2QMAw8ukQa0/163rPi0RLgTNoq+RdVAISAE0tFLygZCe0A3mh/vfJgql
	IWweg7Y/uzTuQbgs94KLSY7lNdjqOjOb67hYiQgN0wf/zi2qvBUPt4Hks12jPAnnIKZ7U7Pzk9p
	t6FqOpApHynliY96n38CTrxXzOJ/PxfNJp8wJiPyXzSy7x7uWgt/VECoJOHIsBIjViJNX/7YhkF
	BOBv6YviNaWJBn4HUVintqqUOVyrfiyTHk7c4NnROrnu7QrO9kiOyHcKmnifLemN0VUDxSIvE7o
	Yua+klGQjSUqG+Xan2ejqKG0/Qra3SuL6WESlWJTLMueEZZ3sYx8f0tw==
X-Received: by 2002:a05:600c:3553:b0:4b7:6b96:e431 with SMTP id
 5b1f17b1804b1-4bc0ed2841dmr91648955e9.28.1796869596050; Wed, 09 Dec 2026
 18:26:36 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-4-kunwu.chan@gmail.com> <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
 <d672ccf1b72ce44a74cf689fc2db9f08166b55f8@linux.dev> <CAN_Opa-bg3qot4VjnxQ4uEO2qrUx7hYM+ABjZpyzCcZQ6k70MQ@mail.gmail.com>
 <7815886f-cc97-407d-bd57-e3a92fb254f2@paulmck-laptop>
In-Reply-To: <7815886f-cc97-407d-bd57-e3a92fb254f2@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Thu, 10 Dec 2026 10:26:23 +0800
X-Gm-Features: Aa3M54qZTQx-p-cPOXbsigUJ3oLdTZ6CZb4dXJ48MqGXYmrW_lxuFrXnorAUjAI
Message-ID: <CAN_Opa8LywVZof5WDMX5c75hnSff0iHJ0Qg5d9qvo9_MOwgmFw@mail.gmail.com>
Subject: Re: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
To: paulmck@kernel.org
Cc: Zqiang <qiang.zhang@linux.dev>, rcu@vger.kernel.org, dwmw2@infradead.org, 
	jiangshanlai@gmail.com, josh@joshtriplett.org, work@onurozkan.dev, 
	rostedt@goodmis.org, mathieu.desnoyers@efficios.com, dave@stgolabs.net, 
	jfern@kernel.org, frederic@kernel.org, neeraj.upadhyay@kernel.org, 
	boqun@kernel.org, urezki@gmail.com, puranjay@kernel.org, shuah@kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 8:41=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 05:50:31PM +0800, KunWu Chan wrote:
> > On Tue, Dec 8, 2026 at 9:27=E2=80=AFAM Zqiang <qiang.zhang@linux.dev> w=
rote:
> > >
> > > >
> > > > On Wed, Dec 02, 2026 at 12:18:01AM +0800, Kunwu Chan wrote:
> > > >
> > > > >
> > > > > Avoid the completion callback round trip for expedited GPs that c=
an
> > > > >  finish in the caller. If the cookie is already complete after ta=
king
> > > > >  the locks, return. When starting a GP, scan each retired rank on=
ce
> > > > >  and use normal GP completion. The fastpath preserves the guarant=
ee
> > > > >  that a cookie obtained before synchronize_srcu_expedited() polls
> > > > >  complete after it returns.
> > > > >
> > > > >  Disable preemption before taking either mutex. On a scan miss, q=
ueue
> > > > >  irq_work before unlocking because the fallback callback may need=
 a
> > > > >  later GP.
> > > > >
> > > > >  Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > > >
> > > > This generally looks good, but could you please take a look at Sash=
iko's
> > > > feedback for this patch?
> > > >
> > > > https://sashiko.dev/#/patchset/20261201161815.1637481-1-kunwu.chan%=
40gmail.com
> > > >
> >
> > Hi Paul.
> >
> > Sashiko asked:
> > > Does calling __srcu_gp_end() here still wake a kworker on the boot CP=
U on
> > > every fastpath grace period when ss_state is SRCU_SIZE_SMALL?
> >
> > When the caller starts and completes a SMALL GP, __srcu_gp_end() tries
> > to queue callback work on the boot CPU even if the list is empty.
> > With 16 spaced calls from a non-boot CPU, I observed 16 worker wakeups
> > and 16 IPIs. In a separate case, I kept the boot worker busy so the
> > work stayed pending after the first enqueue. Only one of 32 attempts
> > queued the work, with no associated wakeups or IPIs.
> >
> > For v2, I plan to trylock the boot CPU's sdp->lock after publishing
> > GP completion and skip queueing only if the callback count is zero
> > under that lock. The prototype made no queueing attempts in three
> > runs of 64 GPs each with no callbacks. In separate tests, callbacks
> > submitted on either side of the check targeted a later GP and ran
> > after it completed.
>
> Sounds good, looking forward to seeing what you come up with.

Thanks. I've included the SMALL change in my v2 tree.

>
> > > >  Thanx, Paul
> > > >
> > > > >
> > > > > ---
> > > > >  kernel/rcu/srcutree.c | 113 ++++++++++++++++++++++++++++++++++++=
+++++-
> > > > >  1 file changed, 112 insertions(+), 1 deletion(-)
> > > > >
> > > > >  diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> > > > >  index 16b1a6b677e1..d7773825e814 100644
> > > > >  --- a/kernel/rcu/srcutree.c
> > > > >  +++ b/kernel/rcu/srcutree.c
> > > > >  @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_id=
x(struct srcu_struct *ssp, int idx, u
> > > > >  return sum;
> > > > >  }
> > > > >
> > > > >  +/*
> > > > >  + * Check the inactive rank once under srcu_gp_mutex. Retirement=
 limits
> > > > >  + * late increments for the wrap bound in srcu_readers_active_id=
x_check().
> > > > >  + * Reject SLOWGP even without PROVE_RCU.
> > > > >  + */
> > > > >  +static bool srcu_readers_inactive_check(struct srcu_struct *ssp=
)
> > > > >  +{
> > > > >  + int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> > > > >  + unsigned long rdm;
> > > > >  + unsigned long unlocks;
> > > > >  +
> > > > >  + lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> > > > >  + unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> > > > >  + if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> > > > >  + return false;
> > > > >  + smp_mb(); /* A, pairs with the readers' B and C. */
> > > > >  + return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> > > > >  +}
> > > > >  +
> > > > >  /*
> > > > >  * Return true if the number of pre-existing readers is determine=
d to
> > > > >  * be zero.
> > > > >  @@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, s=
truct rcu_head *rhp,
> > > > >  EXPORT_SYMBOL_GPL(call_srcu);
> > > > >
> > > > >  /*
> > > > >  - * Helper function for synchronize_srcu() and synchronize_srcu_=
expedited().
> > > > >  + * Try one reader-free GP without waiting for mutexes or reader=
s.
> > > > >  + * Take both mutexes before GP start to exclude an older callba=
ck tail.
> > > > >  + * Disable preemption across both mutexes to keep the GP moving=
.
> > > > >  */
> > > > >  +static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
> > > > >  +{
> > > > >  + unsigned long cookie, flags;
> > > > >  + int cpu;
> > > > >  + int ss_state;
> > > > >  + struct srcu_usage *sup =3D ssp->srcu_sup;
> > > > >  +
> > > > >  + if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER=
_RUNNING ||
> > > > >  + (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP)=
)
> > > > >  + return false;
> > > > >  +
> > > > >  + /* Pending callbacks are a hint to use the worker. */
> > > > >  + for_each_possible_cpu(cpu)
> > > > >  + if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cbli=
st))
> > > > >  + return false;
> > > > >  +
> > > > >  + /* Reader hint. Ordered scans follow GP start. */
> > > > >  + if (srcu_readers_active(ssp))
> > > > >  + return false;
> > > > >  + cookie =3D get_state_synchronize_srcu(ssp);
> > > > >  +
> > > > >  + preempt_disable();
> > > > >  + if (!mutex_trylock(&sup->srcu_gp_mutex))
> > > > >  + goto out_preempt;
> > > > >  + if (!mutex_trylock(&sup->srcu_cb_mutex))
> > > > >  + goto out_gp;
> > > > >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > > > >  + if (poll_state_synchronize_srcu(ssp, cookie)) {
> > > > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > > >  + mutex_unlock(&sup->srcu_cb_mutex);
> > > > >  + mutex_unlock(&sup->srcu_gp_mutex);
> > > > >  + preempt_enable();
> > > > >  + return true;
> > > > >  + }
> > > > >  +
> > > > >  + ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See i=
nit_srcu_struct_nodes(). */
> > > > >  + /* Keep per-CPU sequence maintenance in the normal driver. */
> > > > >  + if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE=
_IDLE ||
> > > > >  + ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> > > > >  + !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> > > > >  + (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG)=
) {
> > > > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > > >  + goto out_cb;
> > > > >  + }
> > > > >  +
> > > > >  + smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See sr=
cu_funnel_gp_start(). */
> > > > >  + WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> > > > >  + srcu_gp_start(ssp);
> > > > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > > >  +
> > > > >  + /* Match the scan and flip order in srcu_advance_state(). */
> > > > >  + if (!srcu_readers_inactive_check(ssp))
> > > > >  + goto out_reschedule;
> > > > >  +
> > > > >  + srcu_flip(ssp);
> > > > >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > > > >  + rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> > > > >  + sup->srcu_n_exp_nodelay =3D 0;
> > > > >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > > >  +
> > > > >  + if (!srcu_readers_inactive_check(ssp))
> > > > >  + goto out_reschedule;
> > > > >  +
> > > > >  + /*
> > > > >  + * Contention can set ALLOC during a SMALL GP. Both states queu=
e
> > > > >  + * callbacks on the boot CPU. Leave allocation to the worker.
> > > > >  + */
> > > > >  + __srcu_gp_end(ssp, false, ss_state);
> > > > >  + preempt_enable();
> > > > >  + return poll_state_synchronize_srcu(ssp, cookie);
> > > > >  +
> > > > >  +out_reschedule:
> > > > >  + /*
> > > > >  + * Hand off this GP before unlocking. The caller's callback
> > > > >  + * may need another GP.
> > > > >  + */
> > > > >  + irq_work_queue(&sup->irq_work);
> > > > >  +out_cb:
> > > > >  + mutex_unlock(&sup->srcu_cb_mutex);
> > > > >  +out_gp:
> > > > >  + mutex_unlock(&sup->srcu_gp_mutex);
> > > > >  +out_preempt:
> > > > >  + preempt_enable();
> > > > >  + return false;
> > > > >  +}
> > >
> > > If srcu_expedited_fastpath return false due to srcu_readers_inactive_=
check()
> > > return false, the synchronize_srcu() need wait for at least two SRCU =
GP.
> >
> > Yes. By the time either scan fails, the caller has already started a
> > GP. The worker takes over that GP, and the fallback queues
> > wakeme_after_rcu and takes a fresh snapshot for it. The callback needs
> > at least the next GP, so the call spans at least two GP completions.
> >
> > I plan to keep the fallback in v2 and document that cost. I tried
> > polling the original cookie once after dropping the locks and
> > re-enabling preemption. In both SCAN1 and SCAN2, this avoided the
> > fallback callback if the worker had already completed the original
> > GP. If it was still in progress, the fallback waited for the next GP.
> >
> > Zqiang, do you see a simple way for the caller to wait for the
> > original cookie while that GP is still in progress?
>
> One possible trick is to let ->srcu_gp_seq_needed and friends
> communicate what is required.  Of course, some care would be required
> in synchronization.

The fast path already records the expedited GP request before it
starts the GP. On a scan miss, the caller now registers a completion
under srcu_gp_mutex before queueing irq_work. The worker picks up
the completion pointer under the same mutex and signals it after
finishing that GP. The caller then checks its original cookie.

I tested both orderings for SCAN1 and SCAN2, with the worker
signaling before and after the caller started waiting. In all four
cases the original cookie was complete when the caller returned,
and no fallback callback was queued.

>
>                                                         Thanx, Paul
>
> > Thanks,
> > Kunwu
> >
> > >
> > > Thanks
> > > Zqiang
> > >
> > > > >  +
> > > > >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_=
norm)
> > > > >  {
> > > > >  struct rcu_synchronize rcu;
> > > > >  @@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct src=
u_struct *ssp, bool do_norm)
> > > > >  }
> > > > >  might_sleep();
> > > > >  check_init_srcu_struct(ssp, false);
> > > > >  +
> > > > >  + if (!do_norm && srcu_expedited_fastpath(ssp))
> > > > >  + return;
> > > > >  +
> > > > >  init_completion(&rcu.completion);
> > > > >  init_rcu_head_on_stack(&rcu.head);
> > > > >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > > > >  --
> > > > >  2.43.0
> > > > >
> > > >
