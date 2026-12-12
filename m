Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045361;
	b=Ei8j9W9xB100TLN9KzTbmtfkw5PAQTfJwnZ4e1jS6W7Big6VCMGBknaRj5fexe3/5KZ9
	 eZQ9y7Qw/3ebtFzHacTbtqri74KRzLv68Gxo/GGVqYGBJ1V7l/9XlJDcgMBpTWNanVehx
	 ehoKcJ5Iir4fkbkMsV2962YgE2A11jtP8hf7C07EilqsiRxu60E+WB7QRLD7yo+gXHyj9
	 zPwPe/1xMoV1rMwW+zf5E59tif3ELCGYEGrI7I/6NytFG+7PZCPGVC2feKD71zA/Nb+iB
	 QipmCtwH5vWQ2SsKaaQOQ9LuCHU6xYuLowUKdNcdiJ3D7O6iEGRB7gIp5k7YURbvqVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045361;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=w0ZyaAEnTqAjDSPCJrl0b7rXABGNW8uUFVg1WkIsWYQ=;
	b=n10GzKa3p/9/6Cn1/U9yXN8zrQ+Fo8JBox644xv2QTnujFyuN91d7bL7Rvlz5eO84L6T
	 uHxxI+q9JelacG+7wnxPYrYugDUrY/lgw/hCgpA8PfA9ljmW2CwNSfp9nFZGTltQX2laR
	 /uj5rDanUyXIHcxJ0V7D5Kq6BIc+zh/ngbQrV2OmAaA2nb05xHaj0994uMSYMaoBeNgG1
	 EaTANFvXx6cqmlcirGaJND8RG91soIAYkxR+NLlHCeiGgth6jnfWXssVVdEXkQ5Sv5LlU
	 /pQAyPNd9PuS23zJ1YMt0cH3hREUOXe/KuDOmZF/bW/JID2Omd/GBo45A0OgE3fk0Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VUt0ki9V;
	arc=none smtp.remote-ip=95.215.58.53
Received: from mta1.migadu.com (out-53.mta1.migadu.com [95.215.58.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62E18606A31A
	for <rcu@vger.kernel.org>; Sat, 12 Dec 2026 03:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62E18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=VUt0ki9V
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/24zQtyLZwXghCoeVflLuBfceTmo7jFw7+szzJMp0I0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797045358; v=1; x=1797650158;
 b=VUt0ki9VF0ZTwuOzQCvHqBDQgRV37ptYjr/1/jyh3qA1GcOd69bGS9i02JvG68EGMS6eLy5d
 o5nv3YRpsNCxUBsdMXP/Pg2sJa0ouay7jrhaHGhpS6533l0I37zTeOT23RdOW/sLiqgdfihj7tc
 D4MsVYLZHdaO0HfKOtkW5/i4=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c70ad410d964db5b;
	Sat, 12 Dec 2026 03:15:58 +0000
X-Mizu-Trace-ID: c70ad410d964db5b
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
Date: Sat, 12 Dec 2026 03:15:57 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Zqiang" <qiang.zhang@linux.dev>
Message-ID: <2faeb458ba11ed1e4434eb2d26bd946b3a81ce51@linux.dev>
TLS-Required: No
Subject: Re: [PATCH v2 03/17] srcu: Try idle expedited GPs in the caller
To: "Kunwu Chan" <kunwu.chan@gmail.com>, dave@stgolabs.net,
 paulmck@kernel.org, josh@joshtriplett.org, frederic@kernel.org,
 neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, boqun@kernel.org,
 urezki@gmail.com
Cc: rostedt@goodmis.org, mathieu.desnoyers@efficios.com,
 jiangshanlai@gmail.com, linux-kernel@vger.kernel.org,
 rcu@vger.kernel.org, dwmw2@infradead.org, "Kunwu Chan"
 <kunwu.chan@gmail.com>
In-Reply-To: <20261211135630.1294602-4-kunwu.chan@gmail.com>
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
 <20261211135630.1294602-4-kunwu.chan@gmail.com>

>=20
>=20Avoid the completion callback round trip for expedited GPs that can
> finish in the caller. Disable preemption before trying either mutex.
> If the cookie is already complete after taking the locks, return.
> Otherwise start the GP, scan each retired rank once and use normal GP
> completion. A cookie taken before synchronize_srcu_expedited() must
> poll complete when the call returns.
>=20
>=20If either scan misses, the caller has already started a GP. Register
> the caller's completion under srcu_gp_mutex before handing that GP to
> the worker. Drop the domain's raw spinlock before queueing the work,
> while both mutexes still serialize the handoff. This avoids the
> irq_work relay, which can wait for a tick on systems without a
> self-IPI. The worker takes the completion under srcu_gp_mutex and
> signals it after GP-end processing. The caller checks its original
> cookie without queueing a callback that needs a later GP.
>=20
>=20When the caller completes a SMALL GP, try to lock the boot CPU's
> callback list. Skip queueing callback work only if the trylock
> succeeds and the callback count is zero.
>=20
>=20Suggested-by: Paul E. McKenney <paulmck@kernel.org>
> Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> ---
> Changes in v2
>  - On a scan miss, queue the GP worker directly and wait for the
>  original GP.
>  - After a caller-completed SMALL GP, skip callback work only if
>  the caller gets the boot CPU's callback lock and finds the list empty
>=20
>=20 include/linux/srcutree.h | 1 +
>  kernel/rcu/srcutree.c | 156 +++++++++++++++++++++++++++++++++++++--
>  2 files changed, 151 insertions(+), 6 deletions(-)
>=20
>=20diff --git a/include/linux/srcutree.h b/include/linux/srcutree.h
> index 332d228da2700..cd2cdb79ffeee 100644
> --- a/include/linux/srcutree.h
> +++ b/include/linux/srcutree.h
> @@ -81,6 +81,7 @@ struct srcu_usage {
>  struct mutex srcu_cb_mutex; /* Serialize CB preparation. */
>  raw_spinlock_t __private lock; /* Protect counters and size state. */
>  struct mutex srcu_gp_mutex; /* Serialize GP work. */
> + struct completion *srcu_gp_waiter; /* Handoff waiter, under GP mutex.=
 */
>  atomic_t srcu_atomic_gp_flag; /* Serialize atomic GP work. */
>  unsigned long srcu_gp_seq; /* Grace-period seq #. */
>  unsigned long srcu_gp_seq_needed; /* Latest gp_seq needed. */
> diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> index 16b1a6b677e13..ba379545023df 100644
> --- a/kernel/rcu/srcutree.c
> +++ b/kernel/rcu/srcutree.c
> @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struc=
t srcu_struct *ssp, int idx, u
>  return sum;
>  }
>=20=20
>=20+/*
> + * Check the inactive rank once under srcu_gp_mutex. Retirement limits
> + * late increments for the wrap bound in srcu_readers_active_idx_check=
().
> + * Reject SLOWGP even without PROVE_RCU.
> + */
> +static bool srcu_readers_inactive_check(struct srcu_struct *ssp)
> +{
> + int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> + unsigned long rdm;
> + unsigned long unlocks;
> +
> + lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> + unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> + if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> + return false;
> + smp_mb(); /* A, pairs with the readers' B and C. */
> + return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> +}
> +
>  /*
>  * Return true if the number of pre-existing readers is determined to
>  * be zero.
> @@ -992,6 +1011,7 @@ static void srcu_schedule_cbs_snp(struct srcu_stru=
ct *ssp, struct srcu_node *snp
>  static void __srcu_gp_end(struct srcu_struct *ssp, bool is_atomic, int=
 ss_state)
>  {
>  unsigned long cbdelay =3D 1;
> + bool caller_small =3D ss_state =3D=3D SRCU_SIZE_SMALL;
>  bool cbs;
>  bool last_lvl;
>  int cpu;
> @@ -1030,8 +1050,15 @@ static void __srcu_gp_end(struct srcu_struct *ss=
p, bool is_atomic, int ss_state)
>  if (ss_state < 0)
>  ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* Size-state pu=
blication. */
>  if (!is_atomic && ss_state < SRCU_SIZE_WAIT_BARRIER) {
> - srcu_schedule_cbs_sdp(per_cpu_ptr(ssp->sda, get_boot_cpu_id()),
> - cbdelay);
> + sdp =3D per_cpu_ptr(ssp->sda, get_boot_cpu_id());
> + cbs =3D true;
> + /* Order the empty check after GP completion and against enqueue. */
> + if (caller_small && raw_spin_trylock_irqsave_rcu_node(sdp, flags)) {
> + cbs =3D rcu_segcblist_n_cbs(&sdp->srcu_cblist) !=3D 0;
> + raw_spin_unlock_irqrestore_rcu_node(sdp, flags);
> + }
> + if (cbs)
> + srcu_schedule_cbs_sdp(sdp, cbdelay);
>  } else if (!is_atomic) {
>  idx =3D rcu_seq_ctr(gpseq) % ARRAY_SIZE(snp->srcu_have_cbs);
>  srcu_for_each_node_breadth_first(ssp, snp) {
> @@ -1098,10 +1125,21 @@ static void __srcu_gp_end(struct srcu_struct *s=
sp, bool is_atomic, int ss_state)
>=20=20
>=20 static void srcu_gp_end(struct srcu_struct *ssp, bool is_atomic)
>  {
> - /* Prevent more than one additional grace period. */
> - if (!is_atomic)
> - mutex_lock(&ssp->srcu_sup->srcu_cb_mutex);
> + struct completion *waiter =3D NULL;
> + struct srcu_usage *sup =3D ssp->srcu_sup;
> +
> + if (!is_atomic) {
> + lockdep_assert_held(&sup->srcu_gp_mutex);
> + /* Prevent more than one additional grace period. */
> + mutex_lock(&sup->srcu_cb_mutex);
> + /* Detach the waiter before dropping srcu_gp_mutex. */
> + waiter =3D sup->srcu_gp_waiter;
> + if (waiter)
> + sup->srcu_gp_waiter =3D NULL;
> + }
>  __srcu_gp_end(ssp, is_atomic, SRCU_GP_END_CURRENT_SIZE);
> + if (waiter)
> + complete(waiter);
>  }
>=20=20
>=20 /*
> @@ -1693,8 +1731,110 @@ void call_srcu(struct srcu_struct *ssp, struct =
rcu_head *rhp,
>  EXPORT_SYMBOL_GPL(call_srcu);
>=20=20
>=20 /*
> - * Helper function for synchronize_srcu() and synchronize_srcu_expedit=
ed().
> + * Try to complete a reader-free GP in the caller. On a scan miss,
> + * hand the started GP to the worker and wait for its completion.
> + * Take both mutexes before GP start to exclude an older callback tail=
.
> + * Disable preemption across both mutexes to keep the GP moving.
>  */
> +static bool srcu_expedited_fastpath(struct srcu_struct *ssp, struct co=
mpletion *completion)
> +{
> + unsigned long cookie, delay, flags;
> + int cpu;
> + int ss_state;
> + struct srcu_usage *sup =3D ssp->srcu_sup;
> +
> + if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER_RUNNIN=
G ||
> + (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP))
> + return false;
> +
> + /* Pending callbacks are a hint to use the worker. */
> + for_each_possible_cpu(cpu)
> + if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu_cblist))
> + return false;
> +
> + /* Reader hint. Ordered scans follow GP start. */
> + if (srcu_readers_active(ssp))
> + return false;
> + cookie =3D get_state_synchronize_srcu(ssp);
> +
> + preempt_disable();
> + if (!mutex_trylock(&sup->srcu_gp_mutex))
> + goto out_preempt;
> + if (!mutex_trylock(&sup->srcu_cb_mutex))
> + goto out_gp;
> + raw_spin_lock_irqsave_rcu_node(sup, flags);
> + if (poll_state_synchronize_srcu(ssp, cookie)) {
> + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> + mutex_unlock(&sup->srcu_cb_mutex);
> + mutex_unlock(&sup->srcu_gp_mutex);
> + preempt_enable();
> + return true;
> + }
> +
> + ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See init_src=
u_struct_nodes(). */
> + /* Keep per-CPU sequence maintenance in the normal driver. */
> + if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE_IDLE |=
|
> + ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> + !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> + (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG)) {
> + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> + goto out_cb;
> + }
> +
> + smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_funn=
el_gp_start(). */
> + WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> + srcu_gp_start(ssp);
> + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> +
> + /* Match the scan and flip order in srcu_advance_state(). */
> + if (!srcu_readers_inactive_check(ssp))
> + goto out_reschedule;
> +
> + srcu_flip(ssp);
> + raw_spin_lock_irqsave_rcu_node(sup, flags);
> + rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> + sup->srcu_n_exp_nodelay =3D 0;
> + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> +
> + if (!srcu_readers_inactive_check(ssp))
> + goto out_reschedule;
> +
> + /*
> + * Contention can set ALLOC during a SMALL GP. Both states queue
> + * callbacks on the boot CPU. Leave allocation to the worker.
> + */
> + __srcu_gp_end(ssp, false, ss_state);
> + preempt_enable();
> + return poll_state_synchronize_srcu(ssp, cookie);
> +
> +out_reschedule:
> + /* Only the caller that started this GP can register here. */
> + init_completion(completion);
> + sup->srcu_gp_waiter =3D completion;
> + /*
> + * Queue the work after dropping the domain's raw spinlock. Both
> + * mutexes still protect the handoff. This avoids the irq_work
> + * relay, which can wait for a tick on systems without a self-IPI.
> + */
> + raw_spin_lock_irqsave_rcu_node(sup, flags);
> + delay =3D srcu_get_delay(ssp);
> + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> + queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
> + mutex_unlock(&sup->srcu_cb_mutex);
> + mutex_unlock(&sup->srcu_gp_mutex);
> + preempt_enable();
> + wait_for_completion(completion);
> + return poll_state_synchronize_srcu(ssp, cookie);
> +
> +out_cb:
> + mutex_unlock(&sup->srcu_cb_mutex);
> +out_gp:
> + mutex_unlock(&sup->srcu_gp_mutex);
> +out_preempt:
> + preempt_enable();
> + return false;

Do we also use 'return poll_state_synchronize_srcu(ssp, cookie)' instead =
of 'return false' here ?

Thanks
Zqiang


> +}
> +
>  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
>  {
>  struct rcu_synchronize rcu;
> @@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_struc=
t *ssp, bool do_norm)
>  }
>  might_sleep();
>  check_init_srcu_struct(ssp, false);
> +
> + if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
> + return;
> +
>  init_completion(&rcu.completion);
>  init_rcu_head_on_stack(&rcu.head);
>  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> --=20
>=202.43.0
>
