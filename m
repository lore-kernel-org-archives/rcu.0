Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796693281;
	b=skxf0KYnkI+/xDbOl71Bl9JPVyEkSHc9dSdJW3iR6uLaaVk4zdZiuJE1UX5jKtAA7e4W
	 g8/a7B87UhgineNl3dwedPLUHFBi5HO8Q791I3O8JHcfAmYzBAshNjdgJhRcgymrcjYsU
	 1NKeL0owtwuTegRU+UMmoY8sHTl37tTzsmdTUlqJ2UTrGVlzdDxP6GDhw+y95UJZB9QLY
	 v4vxuaCVUMwP5AkvKjM8cZx8hT7R8jfvxiV1/OMPhWh36ZTTfnl9fSDXlivGcnHOoRkA0
	 pgcFGFKR2tLx63FmQcCpNIpSYWyMqhbkf78dLSwl1DDV80T6cvWjqTOKIp/8xCAcgGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693281;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=0cH1965mAr+GZhaPwxBSOhM2V+z+w1kNVzLBWOtLVMc=;
	b=11D5LXx/O6ANtVjd7p1IxCaZ9MinF2yejOT+Y+gxrA0eNel9uR7TIg5wsjbi1n1L5kCe
	 31fczCXkh2tzhn/ahLj/4UPrja0d17n9DPXA5LA1hgPTcTe9llr+246Pe/C07dKCvp/7J
	 QtJrxcZJGWr0NMJXkwLsKkhwwSTz870jHVjqRlFCF9CJOFcf9sLlwVcJ9xURbJa52wjWl
	 F7mMfc4EJ5plShRslUyAwmfnmwwNWjFIENx3VndxBgVCEC9rAcRyHG52cRshoqCEQEcUg
	 UseKu0eEEmmPMirV0ghQ0rBFrLqecxPhKX/B9eHlWqIutEoditI2IKtGduWskVViZoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tuAFSJYr;
	arc=none smtp.remote-ip=91.218.175.51
Received: from mta0.migadu.com (out-51.mta0.migadu.com [91.218.175.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9620606A32F
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 01:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9620606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tuAFSJYr
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=GSNvBqt6Uj5q5IFLJInIMezJaE6Tt7CkDr0IAeB8qrM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796693277; v=1; x=1797298077;
 b=tuAFSJYrD6I7QnoN2rWpAyYc0mnxGtlH2NBDbQdKhEIU9AZKntwYWzZ1ZURa2zHAaOu3kNiw
 FJzF2N8Ilgb79M8O9djU3GbHD783G1171jqvSdKyuUqv1p32gusY9bcwtNOUZhkxZsgcwjkviEX
 gbtYgEGnWtBOmI+u2UG9C1gs=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b565806476eb4211;
	Tue, 08 Dec 2026 01:27:57 +0000
X-Mizu-Trace-ID: b565806476eb4211
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 01:27:55 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Zqiang" <qiang.zhang@linux.dev>
Message-ID: <d672ccf1b72ce44a74cf689fc2db9f08166b55f8@linux.dev>
TLS-Required: No
Subject: Re: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
To: paulmck@kernel.org, "Kunwu Chan" <kunwu.chan@gmail.com>
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com,
 josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org,
 mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
 frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
 urezki@gmail.com, puranjay@kernel.org, shuah@kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
In-Reply-To: <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-4-kunwu.chan@gmail.com>
 <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>

>=20
>=20On Wed, Dec 02, 2026 at 12:18:01AM +0800, Kunwu Chan wrote:
>=20
>=20>=20
>=20> Avoid the completion callback round trip for expedited GPs that can
> >  finish in the caller. If the cookie is already complete after taking
> >  the locks, return. When starting a GP, scan each retired rank once
> >  and use normal GP completion. The fastpath preserves the guarantee
> >  that a cookie obtained before synchronize_srcu_expedited() polls
> >  complete after it returns.
> >=20=20
>=20>  Disable preemption before taking either mutex. On a scan miss, que=
ue
> >  irq_work before unlocking because the fallback callback may need a
> >  later GP.
> >=20=20
>=20>  Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> >=20
>=20This generally looks good, but could you please take a look at Sashik=
o's
> feedback for this patch?
>=20
>=20https://sashiko.dev/#/patchset/20261201161815.1637481-1-kunwu.chan%40=
gmail.com
>=20
>=20 Thanx, Paul
>=20
>=20>=20
>=20> ---
> >  kernel/rcu/srcutree.c | 113 ++++++++++++++++++++++++++++++++++++++++=
+-
> >  1 file changed, 112 insertions(+), 1 deletion(-)
> >=20=20
>=20>  diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> >  index 16b1a6b677e1..d7773825e814 100644
> >  --- a/kernel/rcu/srcutree.c
> >  +++ b/kernel/rcu/srcutree.c
> >  @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(st=
ruct srcu_struct *ssp, int idx, u
> >  return sum;
> >  }
> >=20=20
>=20>  +/*
> >  + * Check the inactive rank once under srcu_gp_mutex. Retirement lim=
its
> >  + * late increments for the wrap bound in srcu_readers_active_idx_ch=
eck().
> >  + * Reject SLOWGP even without PROVE_RCU.
> >  + */
> >  +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> >  +{
> >  + int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> >  + unsigned long rdm;
> >  + unsigned long unlocks;
> >  +
> >  + lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> >  + unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> >  + if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> >  + return false;
> >  + smp_mb(); /* A, pairs with the readers' B and C. */
> >  + return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> >  +}
> >  +
> >  /*
> >  * Return true if the number of pre-existing readers is determined to
> >  * be zero.
> >  @@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struc=
t rcu_head *rhp,
> >  EXPORT_SYMBOL_GPL(call_srcu);
> >=20=20
>=20>  /*
> >  - * Helper function for synchronize_srcu() and synchronize_srcu_expe=
dited().
> >  + * Try one reader-free GP without waiting for mutexes or readers.
> >  + * Take both mutexes before GP start to exclude an older callback t=
ail.
> >  + * Disable preemption across both mutexes to keep the GP moving.
> >  */
> >  +static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
> >  +{
> >  + unsigned long cookie, flags;
> >  + int cpu;
> >  + int ss_state;
> >  + struct srcu_usage *sup =3D ssp->srcu_sup;
> >  +
> >  + if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER_RUN=
NING ||
> >  + (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
> >  + return false;
> >  +
> >  + /* Pending callbacks are a hint to use the worker. */
> >  + for_each_possible_cpu(cpu)
> >  + if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
> >  + return false;
> >  +
> >  + /* Reader hint. Ordered scans follow GP start. */
> >  + if (srcu_readers_active(ssp))
> >  + return false;
> >  + cookie =3D get_state_synchronize_srcu(ssp);
> >  +
> >  + preempt_disable();
> >  + if (!mutex_trylock(&sup->srcu_gp_mutex))
> >  + goto out_preempt;
> >  + if (!mutex_trylock(&sup->srcu_cb_mutex))
> >  + goto out_gp;
> >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> >  + if (poll_state_synchronize_srcu(ssp, cookie)) {
> >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> >  + mutex_unlock(&sup->srcu_cb_mutex);
> >  + mutex_unlock(&sup->srcu_gp_mutex);
> >  + preempt_enable();
> >  + return true;
> >  + }
> >  +
> >  + ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See init_=
srcu_struct_nodes(). */
> >  + /* Keep per-CPU sequence maintenance in the normal driver. */
> >  + if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE_IDL=
E ||
> >  + ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> >  + !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> >  + (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG)) {
> >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> >  + goto out_cb;
> >  + }
> >  +
> >  + smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_f=
unnel_gp_start(). */
> >  + WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> >  + srcu_gp_start(ssp);
> >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> >  +
> >  + /* Match the scan and flip order in srcu_advance_state(). */
> >  + if (!srcu_readers_inactive_check(ssp))
> >  + goto out_reschedule;
> >  +
> >  + srcu_flip(ssp);
> >  + raw_spin_lock_irqsave_rcu_node(sup, flags);
> >  + rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> >  + sup->srcu_n_exp_nodelay =3D 0;
> >  + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> >  +
> >  + if (!srcu_readers_inactive_check(ssp))
> >  + goto out_reschedule;
> >  +
> >  + /*
> >  + * Contention can set ALLOC during a SMALL GP. Both states queue
> >  + * callbacks on the boot CPU. Leave allocation to the worker.
> >  + */
> >  + __srcu_gp_end(ssp, false, ss_state);
> >  + preempt_enable();
> >  + return poll_state_synchronize_srcu(ssp, cookie);
> >  +
> >  +out_reschedule:
> >  + /*
> >  + * Hand off this GP before unlocking. The caller's callback
> >  + * may need another GP.
> >  + */
> >  + irq_work_queue(&sup->irq_work);
> >  +out_cb:
> >  + mutex_unlock(&sup->srcu_cb_mutex);
> >  +out_gp:
> >  + mutex_unlock(&sup->srcu_gp_mutex);
> >  +out_preempt:
> >  + preempt_enable();
> >  + return false;
> >  +}

If srcu_expedited_fastpath return false due to srcu_readers_inactive_chec=
k()
return false, the synchronize_srcu() need wait for at least two SRCU GP.

Thanks
Zqiang

> >  +
> >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm=
)
> >  {
> >  struct rcu_synchronize rcu;
> >  @@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_st=
ruct *ssp, bool do_norm)
> >  }
> >  might_sleep();
> >  check_init_srcu_struct(ssp, false);
> >  +
> >  + if (!do_norm && srcu_expedited_fastpath(ssp))
> >  + return;
> >  +
> >  init_completion(&rcu.completion);
> >  init_rcu_head_on_stack(&rcu.head);
> >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> >  --=20
>=20>  2.43.0
> >
>
