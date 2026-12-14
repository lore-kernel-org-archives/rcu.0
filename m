Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797215308;
	b=UJa0Xhz+LdwdhslDAE1/ucFVjwdsxV/+Abior9EKF+ZB7cEraJnGD6IIOh2GbsxLDZkK
	 KGBUQqh3AH/je8ZhutF+ouhkD5Q1j0rCNKwTMfV7Rgj2vp4K0eB6XdrRY/C1JmPCHs10D
	 n7WCoo3zymNN1beeiLRtk4x3Ti0EkvNPdcoOUxmARsCleWB+1In48w0xdeUUlEzYM3hMe
	 lc0jmn0Y9NguDUikfqV/Oelj9ZRQWTrem2qfC/Lg3YMjN4ogNk4XtvyuKIhP7yv6Y1g+i
	 pjCckNDoSRw80OiYETGsm/Ji9Z+smRl+ji9SfsRW9R9eoO1m+EN5jhD5lE3TDFSCfDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797215308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ctHruieb783KQBPVy41/JJNm6tJdmB/54beegHz7yqw=;
	b=MmVe9v8ZCBMLstZnyuwOBTB0cEBkVwkgzW0TkMWFEzRahle3w+sk9NouSlSl9QmCD6EX
	 08DukjcF37phk4ChkU4M/vZ/Sfa/7wdbmx/YJxbBm1rAItFmznhi0h5JDFPCdY+tvH6rf
	 q1fr5t+SO0RBWaRjsMKJoA05YFctDHNfHjF5HQQ9LMhgSLTDJ9G0qilMrAD2Gz1hUK3cc
	 EOXVEWH4s+bb52dAHCx50sPNWuZt0f9aT3sH1Smo8t2YzFTdNmGZpfokYLwR4JfShcZSK
	 wSrQAya+F/+Xqewe67DVU4+Dpo5FUGpZGkY+a0GU9IudG+J+aDYxkYWU65T1wZ3eksA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J/xz66Sg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FBAC606A31D
	for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 02:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FBAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J/xz66Sg
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so1665940f8f.0
        for <rcu@vger.kernel.org>; Sun, 13 Dec 2026 18:28:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797215306; cv=none;
        d=google.com; s=arc-20260327;
        b=BSN5/WjN4laHscYmKuItPLi1ipB8lVx4xlgo2CNwerMLihIIiNGhQsvsA4GBCOx5pK
         QF9dvStOk6Mo4RCXjBjgREDuvY4jl57kNVz3egCoT6YfbVAQAm5lxARwoOCGYmvzCUxb
         ooZCikW+yQlvipnXCR3UBtKJhgg/6roe/asZLSUEAOPWjekzjfE186XyjjUtsK/eANZN
         /XpghgTEoW/nmwpRxbDdYRelZk0g7SnxDOLlfssjBTyJkCxOUTfZwaPeQABW1r+s5+JJ
         HyuH7yPIire0DWw9gGXkn4KJffw7s8SuQ5co5VSiTPSTQmQKDPQGuYmsc+APMEqXvyIB
         uiAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ctHruieb783KQBPVy41/JJNm6tJdmB/54beegHz7yqw=;
        fh=bjE3xp+4Fh3mcd7weMWtmBuFWPrq1rjREsjZMUuHMck=;
        b=a1FoKCs2YeMLKkySR0f8Y11dPxrWmJ6eJLYmIoxQflb/PAtwiNvfxoNLeG0Vkd6WGd
         Jbtvq12rW0VcryHbsWLpXzFh4ho7iCSiVmgajM0YDkWMj1BsLGzcqjEoWRrXUDsrMHjL
         czJzQC9yUYe0N71bwo30Vkl5RVZufJRXicKYRKVWJGKeld6W9dhzLWql+ZOqbgBiwJ8G
         yfpl7lBqzZ1aVV30vmLy9vU5ICs+o0nBzCCzY142UT9xUpz3op1ObuxqwP7O2gZIK7XE
         oPNSVbP8MZ40y8l0YIkp/eej6f0jdMF8+bAlhlSrtFy+X6rKB6ySRe+au7Gl/uaMOiX/
         RZnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797215306; x=1797820106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ctHruieb783KQBPVy41/JJNm6tJdmB/54beegHz7yqw=;
        b=J/xz66SgyCZ+mrKKCVS/wYGTIEdlfxMC/3W+JZrV9tAbOFP34a5GhykS4rU3eE0UOo
         UAnvt6LjdgMuizy7tebdbdV0K/HscdEJNhESQNWcwrQV1atb+lFgsl3mjHzMLF/LK6/Z
         HYYCnvbSb92bHhbb9GH7JZRUkJcn8q3OF9z6n6CvtSi9YmZccLBswZwxXIAQwCS+0Z+d
         kQM15EItO4bLSXXDt+SDg3po3x92MnvS9C8O6PqYeJGJDiLr8HIk5IITR+ZUhgLUACbK
         n6DiuAIlvYSOvi1LIPu8T7O2skpYXbFkfOHp6e++SrZVS+ePoZA210ZzDDCxR3dhVTdC
         6s8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797215306; x=1797820106;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ctHruieb783KQBPVy41/JJNm6tJdmB/54beegHz7yqw=;
        b=OgUSA8sNgrDNxqW9p7/EJ2V7ks7XO11pWyEYy/tvUkj3nckUAWXMOob7zjiqxiEbjc
         iDbUEUwW9f01LvZVrSyPCifnf1PdITfhtk74gTdXIz136DOl2e2AmWV3o6F/TJefXl8t
         21FBAzLlGEnYu7q+ttP2c0UZPTwg+LOUFSTdxpdtgUI7B/t8GOjFw9NHvjKNtdyZYLtt
         ndM+uPNFzP4gVVqK8CytxIXpZq10l5yi9BDgoriE/BusYo0BxGxTwcpGoXAPYKl9cDCN
         xxq9rN84xq0EaANKpMpH4L/o+CItpXNRk+Adg55gP7a1SfBB16l+gOlggIxLIow44qK2
         97PQ==
X-Forwarded-Encrypted: i=1; AL+hErERLLRHqZfn0FNoywIWcaKtARLX19bBj8lX0fygrPdVAykaUHpgFjchqWEA0zl3/hIzbCI=@vger.kernel.org
X-Gm-Message-State: APuU4Z84tIjcoSThKWxi+utkKJuZIGM9iME8930WKSPi5CKRRr6Nw8CT
	aCb40k1oTVMp2iA0PRCCP8J5xir3kpb6JsfxqPI3Mu3Kms/awUI6WVa8lqGEaEy350ehfVcCAR/
	5/T3rv3nBuLceCga95ywmMrMIu79sQz8=
X-Gm-Gg: AZFdTZcvEbwR0KxpGWp//WZ1wiA5wL6ehqAM+HUbIbgc/KpAvV8Q9fbOFH+h7aug3Hs
	JgviNV4hrGvKKgZvDHe81E080A7XOy1eg1UNQqO4+nQpmgbsbTb7FJOKvxy9N97FVTyvUcUMfm8
	c7ZzzQNWPUwgjGFqStr66TmkoVGCS5QfEoxzjwV5ejuKw/2WYv5xuhjT2XQmMebthc7vLbGKgmd
	hBGCEMbRCq0okH5nhEKMR5TNsug0Bt1hBqjG93D5ftCShM7tZF1kEi55TLB/BltGcbebsscHRAi
	UAgAOHVUDXjcbGZ0869eiO8PqziCVTUA3HawbqfGQIW7hQdyEwMJzXB+69A7pypXWHDbgeuurJ/
	0HOgkXKnZwHvPgnrF4I2q/xvQF+MSrTAJZrcvfqe47jr0KeS7H1ln/DRrrEiwZMOA73zi6P2ohX
	w2WEIaPAqM6z/MESRVAPa9KGFkN2gN6WSxilLkbxUKgj9bMdhc2fQyOq2UPR+4XcpyCB//U3pJr
	2PNvAe9tAupRs4=
X-Received: by 2002:a05:600c:8b35:b0:4bd:83e3:2db4 with SMTP id
 5b1f17b1804b1-4bd83e3300fmr13383975e9.18.1797215305623; Sun, 13 Dec 2026
 18:28:25 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
 <20261211135630.1294602-4-kunwu.chan@gmail.com> <2faeb458ba11ed1e4434eb2d26bd946b3a81ce51@linux.dev>
In-Reply-To: <2faeb458ba11ed1e4434eb2d26bd946b3a81ce51@linux.dev>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Mon, 14 Dec 2026 10:28:14 +0800
X-Gm-Features: Aa3M54rspENgjgBHCibqOlHUjD_-ywKXeQGGoI9a3L_YYpwfi6WFxlybOxOo2UM
Message-ID: <CAN_Opa8iGu-LY+-u8HC-9ub0YKkCitR=ZTj0qfd-ZAL4UU6-Qw@mail.gmail.com>
Subject: Re: [PATCH v2 03/17] srcu: Try idle expedited GPs in the caller
To: Zqiang <qiang.zhang@linux.dev>, paulmck@kernel.org
Cc: dave@stgolabs.net, josh@joshtriplett.org, frederic@kernel.org, 
	neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, boqun@kernel.org, 
	urezki@gmail.com, rostedt@goodmis.org, mathieu.desnoyers@efficios.com, 
	jiangshanlai@gmail.com, linux-kernel@vger.kernel.org, rcu@vger.kernel.org, 
	dwmw2@infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 11:15=E2=80=AFAM Zqiang <qiang.zhang@linux.dev> wro=
te:
>
> >
> > Avoid the completion callback round trip for expedited GPs that can
> > finish in the caller. Disable preemption before trying either mutex.
> > If the cookie is already complete after taking the locks, return.
> > Otherwise start the GP, scan each retired rank once and use normal GP
> > completion. A cookie taken before synchronize_srcu_expedited() must
> > poll complete when the call returns.
> >
> > If either scan misses, the caller has already started a GP. Register
> > the caller's completion under srcu_gp_mutex before handing that GP to
> > the worker. Drop the domain's raw spinlock before queueing the work,
> > while both mutexes still serialize the handoff. This avoids the
> > irq_work relay, which can wait for a tick on systems without a
> > self-IPI. The worker takes the completion under srcu_gp_mutex and
> > signals it after GP-end processing. The caller checks its original
> > cookie without queueing a callback that needs a later GP.
> >
> > When the caller completes a SMALL GP, try to lock the boot CPU's
> > callback list. Skip queueing callback work only if the trylock
> > succeeds and the callback count is zero.
> >
> > Suggested-by: Paul E. McKenney <paulmck@kernel.org>
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > ---
> > Changes in v2
> >  - On a scan miss, queue the GP worker directly and wait for the
> >  original GP.
> >  - After a caller-completed SMALL GP, skip callback work only if
> >  the caller gets the boot CPU's callback lock and finds the list empty
> >
> >  include/linux/srcutree.h | 1 +
> >  kernel/rcu/srcutree.c | 156 +++++++++++++++++++++++++++++++++++++--
> >  2 files changed, 151 insertions(+), 6 deletions(-)
> >
> > diff --git a/include/linux/srcutree.h b/include/linux/srcutree.h
> > index 332d228da2700..cd2cdb79ffeee 100644
> > --- a/include/linux/srcutree.h
> > +++ b/include/linux/srcutree.h
> > @@ -81,6 +81,7 @@ struct srcu_usage {
> >  struct mutex srcu_cb_mutex; /* Serialize CB preparation. */
> >  raw_spinlock_t __private lock; /* Protect counters and size state. */
> >  struct mutex srcu_gp_mutex; /* Serialize GP work. */
> > + struct completion *srcu_gp_waiter; /* Handoff waiter, under GP mutex.=
 */
> >  atomic_t srcu_atomic_gp_flag; /* Serialize atomic GP work. */
> >  unsigned long srcu_gp_seq; /* Grace-period seq #. */
> >  unsigned long srcu_gp_seq_needed; /* Latest gp_seq needed. */
> > diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> > index 16b1a6b677e13..ba379545023df 100644
> > --- a/kernel/rcu/srcutree.c
> > +++ b/kernel/rcu/srcutree.c
> > @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struc=
t srcu_struct *ssp, int idx, u
> >  return sum;
> >  }
> >
> > +/*
> > + * Check the inactive rank once under srcu_gp_mutex. Retirement limits
> > + * late increments for the wrap bound in srcu_readers_active_idx_check=
().
> > + * Reject SLOWGP even without PROVE_RCU.
> > + */
> > +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> > +{
> > + int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> > + unsigned long rdm;
> > + unsigned long unlocks;
> > +
> > + lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> > + unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> > + if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> > + return false;
> > + smp_mb(); /* A, pairs with the readers' B and C. */
> > + return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> > +}
> > +
> >  /*
> >  * Return true if the number of pre-existing readers is determined to
> >  * be zero.
> > @@ -992,6 +1011,7 @@ static void srcu_schedule_cbs_snp(struct srcu_stru=
ct *ssp, struct srcu_node *snp
> >  static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int=
 ss_state)
> >  {
> >  unsigned long cbdelay =3D 1;
> > + bool caller_small =3D ss_state =3D=3D SRCU_SIZE_SMALL;
> >  bool cbs;
> >  bool last_lvl;
> >  int cpu;
> > @@ -1030,8 +1050,15 @@ static void __srcu_gp_end(struct srcu_struct *ss=
p, bool is_atomic, int ss_state)
> >  if (ss_state < 0)
> >  ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* Size-state pu=
blication. */
> >  if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
> > - srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
> > - cbdelay);
> > + sdp =3D per_cpu_ptr(ssp->sda, get_boot_cpu_id());
> > + cbs =3D true;
> > + /* Order the empty check after GP completion and against enqueue. */
> > + if (caller_small && raw_spin_trylock_irqsave_rcu_node(sdp, flags)) {
> > + cbs =3D rcu_segcblist_n_cbs(&sdp->srcu_cblist) !=3D 0;
> > + raw_spin_unlock_irqrestore_rcu_node(sdp, flags);
> > + }
> > + if (cbs)
> > + srcu_schedule_cbs_sdp(sdp, cbdelay);
> >  } else if (!is_atomic) {
> >  idx =3D rcu_seq_ctr(gpseq) % ARRAY_SIZE(snp->srcu_have_cbs);
> >  srcu_for_each_node_breadth_first(ssp, snp) {
> > @@ -1098,10 +1125,21 @@ static void __srcu_gp_end(struct srcu_struct *s=
sp, bool is_atomic, int ss_state)
> >
> >  static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
> >  {
> > - /* Prevent more than one additional grace period. */
> > - if (!is_atomic)
> > - mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
> > + struct completion *waiter =3D NULL;
> > + struct srcu_usage *sup =3D ssp->srcu_sup;
> > +
> > + if (!is_atomic) {
> > + lockdep_assert_held(&sup->srcu_gp_mutex);
> > + /* Prevent more than one additional grace period. */
> > + mutex_lock(&sup->srcu_cb_mutex);
> > + /* Detach the waiter before dropping srcu_gp_mutex. */
> > + waiter =3D sup->srcu_gp_waiter;
> > + if (waiter)
> > + sup->srcu_gp_waiter =3D NULL;
> > + }
> >  __srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
> > + if (waiter)
> > + complete(waiter);
> >  }
> >
> >  /*
> > @@ -1693,8 +1731,110 @@ void call_srcu(struct srcu_struct *ssp, struct =
rcu_head *rhp,
> >  EXPORT_SYMBOL_GPL(call_srcu);
> >
> >  /*
> > - * Helper function for synchronize_srcu() and synchronize_srcu_expedit=
ed().
> > + * Try to complete a reader-free GP in the caller. On a scan miss,
> > + * hand the started GP to the worker and wait for its completion.
> > + * Take both mutexes before GP start to exclude an older callback tail=
.
> > + * Disable preemption across both mutexes to keep the GP moving.
> >  */
> > +static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct co=
mpletion *completion)
> > +{
> > + unsigned long cookie, delay, flags;
> > + int cpu;
> > + int ss_state;
> > + struct srcu_usage *sup =3D ssp->srcu_sup;
> > +
> > + if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER_RUNNIN=
G ||
> > + (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
> > + return false;
> > +
> > + /* Pending callbacks are a hint to use the worker. */
> > + for_each_possible_cpu(cpu)
> > + if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
> > + return false;
> > +
> > + /* Reader hint. Ordered scans follow GP start. */
> > + if (srcu_readers_active(ssp))
> > + return false;
> > + cookie =3D get_state_synchronize_srcu(ssp);
> > +
> > + preempt_disable();
> > + if (!mutex_trylock(&sup->srcu_gp_mutex))
> > + goto out_preempt;
> > + if (!mutex_trylock(&sup->srcu_cb_mutex))
> > + goto out_gp;
> > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > + if (poll_state_synchronize_srcu(ssp, cookie)) {
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > + mutex_unlock(&sup->srcu_cb_mutex);
> > + mutex_unlock(&sup->srcu_gp_mutex);
> > + preempt_enable();
> > + return true;
> > + }
> > +
> > + ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See init_src=
u_struct_nodes(). */
> > + /* Keep per-CPU sequence maintenance in the normal driver. */
> > + if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE_IDLE |=
|
> > + ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> > + !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> > + (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG)) {
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > + goto out_cb;
> > + }
> > +
> > + smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_funn=
el_gp_start(). */
> > + WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> > + srcu_gp_start(ssp);
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > + /* Match the scan and flip order in srcu_advance_state(). */
> > + if (!srcu_readers_inactive_check(ssp))
> > + goto out_reschedule;
> > +
> > + srcu_flip(ssp);
> > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > + rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> > + sup->srcu_n_exp_nodelay =3D 0;
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > + if (!srcu_readers_inactive_check(ssp))
> > + goto out_reschedule;
> > +
> > + /*
> > + * Contention can set ALLOC during a SMALL GP. Both states queue
> > + * callbacks on the boot CPU. Leave allocation to the worker.
> > + */
> > + __srcu_gp_end(ssp, false, ss_state);
> > + preempt_enable();
> > + return poll_state_synchronize_srcu(ssp, cookie);
> > +
> > +out_reschedule:
> > + /* Only the caller that started this GP can register here. */
> > + init_completion(completion);
> > + sup->srcu_gp_waiter =3D completion;
> > + /*
> > + * Queue the work after dropping the domain's raw spinlock. Both
> > + * mutexes still protect the handoff. This avoids the irq_work
> > + * relay, which can wait for a tick on systems without a self-IPI.
> > + */
> > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > + delay =3D srcu_get_delay(ssp);
> > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > + queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
> > + mutex_unlock(&sup->srcu_cb_mutex);
> > + mutex_unlock(&sup->srcu_gp_mutex);
> > + preempt_enable();
> > + wait_for_completion(completion);
> > + return poll_state_synchronize_srcu(ssp, cookie);
> > +
> > +out_cb:
> > + mutex_unlock(&sup->srcu_cb_mutex);
> > +out_gp:
> > + mutex_unlock(&sup->srcu_gp_mutex);
> > +out_preempt:
> > + preempt_enable();
> > + return false;
>
> Do we also use 'return poll_state_synchronize_srcu(ssp, cookie)' instead =
of 'return false' here ?
>

Thanks Zqiang.

Paul, could you please fold this into 03/17 on your dev branch
and add Zqiang's Suggested-by tag? I can send a fixup if that's
easier.

Suggested-by: Zqiang <qiang.zhang@linux.dev>

 out_preempt:
        preempt_enable();
-       return false;
+       return poll_state_synchronize_srcu(ssp, cookie);
 }


Thanks,
Kunwu

> Thanks
> Zqiang
>
>
> > +}
> > +
> >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> >  {
> >  struct rcu_synchronize rcu;
> > @@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_struc=
t *ssp, bool do_norm)
> >  }
> >  might_sleep();
> >  check_init_srcu_struct(ssp, false);
> > +
> > + if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
> > + return;
> > +
> >  init_completion(&rcu.completion);
> >  init_rcu_head_on_stack(&rcu.head);
> >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > --
> > 2.43.0
> >
