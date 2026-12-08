Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796693073;
	b=HbDs5j4GMoi0TykGoIrVGF6bBtNvh+tdIFBICtNVgpOi/NDdH2xSACWQPS+k9NwraTu/
	 Ew0g8r0pwksR/DQJ954Mg6sJmGDPV7lCvukLfkXANmpJwUqQTPvlZRBDpCfT39JXYySGh
	 HPaSAcWNXKaXFNGhJbABAV6CrtvwEaBHMacwmmbiuKth23vyxBLuB555PCsfVw2p4U4oW
	 IUgS7MXOEs17H8a9sxtm5GnB2594uNYYucxME02ctZD5Ao29W3QmMCLgt6xs0kTd5L+2n
	 Ofl+0+qHZMp0nBWByvto3IWWl0RB87eDKmfn1gaVh6RLN8si5Mdb+UfkPcl0Eutk9Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796693073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
	b=uBl5DRNufiOOeOYxJwXZIH4nEnQNCY2BL9oPog8E/XO32xdKN2J0Up70S9Pv7LRkyqm2
	 CmLHvRiz3SXqVkRaLlyXY8z7urGf35jrJIEmiT+V269npKvMggHDtHyklqH7e8ig/kIvt
	 dufbR0rOpCx0cVmmhaNlIUbjT8JWdw9/Pp8GXtnmuoUlV9oXQbyoKq9hcK4orNyTpN4ZN
	 M/NeY+3neF4rEJN0peBLKdz0PeBjYiz+d7gvlslSk2vY2Fn8OwsKKTzzl07WQK01EVzlx
	 CJlKETP647pfH3fErQ4R4nyRPMk6KzWfF7gPwRAUsLl9Uf6RZo3JIgCJJOm5p3wZhog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajC17Vb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF37606A32F
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 01:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF37606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajC17Vb+
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so39572555e9.2
        for <rcu@vger.kernel.org>; Mon, 07 Dec 2026 17:24:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796693072; cv=none;
        d=google.com; s=arc-20260327;
        b=oyoXt2kG1wzbLIfj18gXH8xOFzx7WXVaNtx/IxoxAMgZkJdFJP00ih86XvJnF1eRg/
         0miDycYYTDMbCnIQtdOFJvj4+Cjm/VmcuJF+75LmqXXSrer4cZ4PVcf+fT5dIqGK+Aj8
         sHbDfUhWuEFqE2GeLj/0gmpcpKSnNILI9R7q5Wy7afcvc0DXjx6g75I75U6dENJ3e8kS
         hJz1r2Sh32m2hWCm9riEuXbkAnHnY7i4r43VxfPFe9kBejHbqaJHPH6X03bA4167xy4a
         qjl6Fxl5Ctg7XS55+QQXSW/xsua8k4eh00xbT5RAdCmzBWZrgKaqAC9FfR+EyZFQr6Tv
         8zZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
        fh=wB3XFr+xEagbeDlNhYLWxKwELtqo1Ndj/zj3LcPiL+Y=;
        b=THTEMGeFe+Q517hva48Q17SEmJzOsDAekXRw32KzCw/o3zZlk1wEYGOYFdq7hIOUR2
         gtA9xh9Eg59QMjsj9cJaoA8BbFOYuM80fu5/0kPNW8ZAEjZakQZVpo5/3P7fMDnj1/Ak
         HkDKLm1YUvRvhYgZ0gEEkGwOxvxJ8i4T3Hy9JwDgiSN3b3zstBP1d6+2tpEDPpV1Z4vM
         nZd1v6ijhpFzjn0tEmhezhEaKz8us1WYxmjvzDJYl/Ztwya0frd7v6n7uaJCDexuoTdY
         yq9kDqp4jyN/tLGlYG6j3mp/NbXUt69db4ncgQog5zZlfNCuATiHiotdqKzNosK/VkWg
         sdzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796693072; x=1797297872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
        b=ajC17Vb+o/T3od0DyQvQgVzOPhN4qmFca1ZFTuTSBhfSprROKr0S0ABCg4GyH7Cful
         PT4VHw1JBp4u9LljrH9MWCF06vlhwxBgrMxFpholSjwwwNE09wVjpsmiu8StmHGOxcHv
         /oVUPD5KO1TUIL2lCzcDi8zAf5z/hhUQga9FuxHPE9KVegKgybcTyp5cx7lIiU5676cB
         iM5aTIMwi218AxElWzsox5BA0lVbuGE8Gk08faN80lTjRf8fk7qgrdCzL3yW4sMroJ7O
         HpfC5el0V9w/Wo37YcpAdl3M6EX/GvGpduxrdU90KIsZrJ2gE7w9vPJsp9UVUmVndpxb
         rwzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796693072; x=1797297872;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Izt461sluhB1yz6Tww9KagXFr3a/YYW9/gbyfM0Hq3M=;
        b=kcKR0Ea/ExAYDaCFMRqKH0WFlPZo3SW5ahOoIraLw9UZ5RaJ3Ld+SpWk7caMDbW0bZ
         QENiFDDs2lsPhz0+iK2DhfWIQzkRMRtCT8hmpYLn/pH1WMq9dU7PCDIioYpSh/xqaCDw
         jPx1AAsef70ujUIeGK/5b+a3hjlGziKkDk/pn6HD3ePDpLYI1Nymsxx1ossdkTDDIKUX
         U02ybzxgGBc49T7BSXsiQSRjETzdV4EOn0Ie8HfjzkA5tPT/7kkjFUjjQ7dIhy7nj8Ll
         NtQHCLVbO3bgeG8XybRFwCo9P2b/8NUSeprs2hAXv3iH4BWrdblnTH9lJvSVijnNuFYG
         2saQ==
X-Gm-Message-State: APuU4Z8CWoCm6AWesMEl7zPPOqrB49q8U2TuLyk6/Mjze3X9thL0RsOG
	cT6JzLnPTOffZM/OczE3ssrSHMYBsivZggRRGO6RI8cfcUqVkcvaOJ6zsfI+erjdw+LupXuz5cJ
	mJnCyMRxEThdWvzGoJQus1eQUPGTZg3I=
X-Gm-Gg: AZFdTZfq/fo+G6XH1QnN2xueqnG119gSo4gf9yH9Pj3fJVLDN+mHOv/glMz3ZkfQaWg
	Gsc8TKtEteoM57hMIYSSxrRDYT4vDHVmBCwqP/h8Kv/jmVaGALzfLCsrpxf8DE2sD4pEwJcm7Vt
	HdpSXonTNkQlm1MYLnPpDwK2N/Ia8FaW+djJUIaJf38R33KZMd4hfoAha7bvicVaytZHhWq0ZXY
	RCUsPKAnYWZcBmPH4+h8TaWXsQtROf8e4uDNnxQv2y0YfiAOZF3hWjJBI8WBAu/mVegZWZuaPzY
	yKbj/X+8/+gimsDa6vgCnVyn/UmF+s52IAFqr+yWfE9RU2kf/m35QyBT/KXibNjIl6c6ir1D4rD
	ZTD4Qm/XSaqikjMP1h8i8s0RK14zLxS/3HZjLDA8SE3cPCAoI1LmewOkS1hv2MFCo/rWokEbc5G
	sOiAZC7jeShvgUaFYIoQ==
X-Received: by 2002:a05:600c:4595:b0:4a1:e00b:a10b with SMTP id
 5b1f17b1804b1-4bbeb851335mr228819865e9.7.1796693070639; Mon, 07 Dec 2026
 17:24:30 -0800 (PST)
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
In-Reply-To: <3586a02b-90b6-4327-a7a1-b570e4b9bf99@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 09:24:19 +0800
X-Gm-Features: Aa3M54rJ4dHUSdOPvFA2DL6X3cs1o_r5sLTzBqY9FN4gp_P2GNjYyczmAZg2yaI
Message-ID: <CAN_Opa9vK8V2CeVLK7L7RDcoFKsrgqgV3biv9OT7KA-8tDrn7Q@mail.gmail.com>
Subject: Re: [PATCH 03/17] srcu: Try idle expedited GPs in the caller
To: paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org, 
	shuah@kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:45=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:01AM +0800, Kunwu Chan wrote:
> > Avoid the completion callback round trip for expedited GPs that can
> > finish in the caller. If the cookie is already complete after taking
> > the locks, return. When starting a GP, scan each retired rank once
> > and use normal GP completion. The fastpath preserves the guarantee
> > that a cookie obtained before synchronize_srcu_expedited() polls
> > complete after it returns.
> >
> > Disable preemption before taking either mutex. On a scan miss, queue
> > irq_work before unlocking because the fallback callback may need a
> > later GP.
> >
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
>
> This generally looks good, but could you please take a look at Sashiko's
> feedback for this patch?
>

Thanks Paul, I'll take a look.

> https://sashiko.dev/#/patchset/20261201161815.1637481-1-kunwu.chan%40gmai=
l.com
>
>                                                         Thanx, Paul
>
> > ---
> >  kernel/rcu/srcutree.c | 113 +++++++++++++++++++++++++++++++++++++++++-
> >  1 file changed, 112 insertions(+), 1 deletion(-)
> >
> > diff --git a/kernel/rcu/srcutree.c b/kernel/rcu/srcutree.c
> > index 16b1a6b677e1..d7773825e814 100644
> > --- a/kernel/rcu/srcutree.c
> > +++ b/kernel/rcu/srcutree.c
> > @@ -588,6 +588,25 @@ static unsigned long srcu_readers_unlock_idx(struc=
t srcu_struct *ssp, int idx, u
> >       return sum;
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
> > +     int idx =3D !(ssp->srcu_ctrp - &ssp->sda->srcu_ctrs[0]);
> > +     unsigned long rdm;
> > +     unsigned long unlocks;
> > +
> > +     lockdep_assert_held(&ssp->srcu_sup->srcu_gp_mutex);
> > +     unlocks =3D srcu_readers_unlock_idx(ssp, idx, &rdm);
> > +     if (rdm & SRCU_READ_FLAVOR_SLOWGP)
> > +             return false;
> > +     smp_mb(); /* A, pairs with the readers' B and C. */
> > +     return srcu_readers_lock_idx(ssp, idx, false, unlocks);
> > +}
> > +
> >  /*
> >   * Return true if the number of pre-existing readers is determined to
> >   * be zero.
> > @@ -1693,8 +1712,96 @@ void call_srcu(struct srcu_struct *ssp, struct r=
cu_head *rhp,
> >  EXPORT_SYMBOL_GPL(call_srcu);
> >
> >  /*
> > - * Helper function for synchronize_srcu() and synchronize_srcu_expedit=
ed().
> > + * Try one reader-free GP without waiting for mutexes or readers.
> > + * Take both mutexes before GP start to exclude an older callback tail=
.
> > + * Disable preemption across both mutexes to keep the GP moving.
> >   */
> > +static bool srcu_expedited_fastpath(struct srcu_struct *ssp)
> > +{
> > +     unsigned long cookie, flags;
> > +     int cpu;
> > +     int ss_state;
> > +     struct srcu_usage *sup =3D ssp->srcu_sup;
> > +
> > +     if (!srcu_init_done || rcu_scheduler_active !=3D RCU_SCHEDULER_RU=
NNING ||
> > +         (READ_ONCE(ssp->srcu_reader_flavor) & SRCU_READ_FLAVOR_SLOWGP=
))
> > +             return false;
> > +
> > +     /* Pending callbacks are a hint to use the worker. */
> > +     for_each_possible_cpu(cpu)
> > +             if (rcu_segcblist_n_cbs(&per_cpu_ptr(ssp->sda, cpu)->srcu=
_cblist))
> > +                     return false;
> > +
> > +     /* Reader hint. Ordered scans follow GP start. */
> > +     if (srcu_readers_active(ssp))
> > +             return false;
> > +     cookie =3D get_state_synchronize_srcu(ssp);
> > +
> > +     preempt_disable();
> > +     if (!mutex_trylock(&sup->srcu_gp_mutex))
> > +             goto out_preempt;
> > +     if (!mutex_trylock(&sup->srcu_cb_mutex))
> > +             goto out_gp;
> > +     raw_spin_lock_irqsave_rcu_node(sup, flags);
> > +     if (poll_state_synchronize_srcu(ssp, cookie)) {
> > +             raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +             mutex_unlock(&sup->srcu_cb_mutex);
> > +             mutex_unlock(&sup->srcu_gp_mutex);
> > +             preempt_enable();
> > +             return true;
> > +     }
> > +
> > +     ss_state =3D smp_load_acquire(&sup->srcu_size_state); /* See init=
_srcu_struct_nodes(). */
> > +     /* Keep per-CPU sequence maintenance in the normal driver. */
> > +     if (rcu_seq_state(READ_ONCE(sup->srcu_gp_seq)) !=3D SRCU_STATE_ID=
LE ||
> > +         ULONG_CMP_LT(sup->srcu_gp_seq, sup->srcu_gp_seq_needed) ||
> > +         !((sup->srcu_gp_seq + RCU_SEQ_GP) & counter_wrap_check) ||
> > +         (ss_state !=3D SRCU_SIZE_SMALL && ss_state !=3D SRCU_SIZE_BIG=
)) {
> > +             raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +             goto out_cb;
> > +     }
> > +
> > +     smp_store_release(&sup->srcu_gp_seq_needed, cookie); /* See srcu_=
funnel_gp_start(). */
> > +     WRITE_ONCE(sup->srcu_gp_seq_needed_exp, cookie);
> > +     srcu_gp_start(ssp);
> > +     raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > +     /* Match the scan and flip order in srcu_advance_state(). */
> > +     if (!srcu_readers_inactive_check(ssp))
> > +             goto out_reschedule;
> > +
> > +     srcu_flip(ssp);
> > +     raw_spin_lock_irqsave_rcu_node(sup, flags);
> > +     rcu_seq_set_state(&sup->srcu_gp_seq, SRCU_STATE_SCAN2);
> > +     sup->srcu_n_exp_nodelay =3D 0;
> > +     raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > +
> > +     if (!srcu_readers_inactive_check(ssp))
> > +             goto out_reschedule;
> > +
> > +     /*
> > +      * Contention can set ALLOC during a SMALL GP. Both states queue
> > +      * callbacks on the boot CPU. Leave allocation to the worker.
> > +      */
> > +     __srcu_gp_end(ssp, false, ss_state);
> > +     preempt_enable();
> > +     return poll_state_synchronize_srcu(ssp, cookie);
> > +
> > +out_reschedule:
> > +     /*
> > +      * Hand off this GP before unlocking. The caller's callback
> > +      * may need another GP.
> > +      */
> > +     irq_work_queue(&sup->irq_work);
> > +out_cb:
> > +     mutex_unlock(&sup->srcu_cb_mutex);
> > +out_gp:
> > +     mutex_unlock(&sup->srcu_gp_mutex);
> > +out_preempt:
> > +     preempt_enable();
> > +     return false;
> > +}
> > +
> >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> >  {
> >       struct rcu_synchronize rcu;
> > @@ -1716,6 +1823,10 @@ static void __synchronize_srcu(struct srcu_struc=
t *ssp, bool do_norm)
> >       }
> >       might_sleep();
> >       check_init_srcu_struct(ssp, false);
> > +
> > +     if (!do_norm && srcu_expedited_fastpath(ssp))
> > +             return;
> > +
> >       init_completion(&rcu.completion);
> >       init_rcu_head_on_stack(&rcu.head);
> >       __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > --
> > 2.43.0
> >
