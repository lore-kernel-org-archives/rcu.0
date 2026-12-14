Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797220758;
	b=pKV6S1DCg62cEWduZXXGtsSaOeE16oGe9XjvxTqm1GKiSfI2x0eWh7BXTSl/Ole8BHBs
	 WDeR20FzcmZ4TEGuf26K8nV1nvLGOFv+fBzNGJ1d9P4qMWNNHnzeaZQyKO+oavItAwrFX
	 pp7RrmdD9P2bN7QX+21XCGTeuwcc9tPgEPOtS3wj2MlpjkIFgLFTrMFYFK7rbHgFZhLUc
	 gSeGl2kVD+UBvbWr+wJwVROv9GR4paADQtalwHVwX/zsZCjid9ZPrrjEkpP4a+LBM8XUp
	 krZCIKIbKy3kKPx8Y72zgWz4U4PxYuGa9thGdSfapVylplizCYpkFD9Moao6pLLfhaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220758;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=gQOrAXAULRt4AsMRpsrygGdRYG8m7ebekbBQSES46vQ=;
	b=bzw5x+Wu5FADtn1wNMELDaxw45MOcfmwN2rJy0oSKMr0uZ64+OZbKmED3Yi9N3GyoW7C
	 U1Tdk2n+uDGoLz+q+dXaw85g1sVoR6D+kIVDdP9nhPIRdp8mjLU1LKYozlQCk8/EptZhQ
	 zPxZWmOsR/BiUrnFlUA95Fdtkf7e8nqfBF2uLVg+hc3GMX0ukNAksV4G9U+WA9Q0agISr
	 r6r5ZAX/6z0DG3NzhUTojlvgfraHiWDkrENsAaq6IkEbJJe+hJ2kngud2tw/OmmJbBO5K
	 8Q6mMj5BzmGJHQnQGyYU2Wbroql5Qgm8fAuwkO7wO1CGOeYIx/k7QTBw0oRfJw2xnuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBZKzoBz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E998C606A31D;
	Mon, 14 Dec 2026 03:59:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MBZKzoBz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81B1C1F01563;
	Mon, 14 Dec 2026 03:59:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220757;
	bh=gQOrAXAULRt4AsMRpsrygGdRYG8m7ebekbBQSES46vQ=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=MBZKzoBznRUmSUIkk/qXWBuH+ZoFTkp4g7YC2X6ttBD/3/jlhPWDYs4au9nJ9Hjc9
	 RLi1t9E1xbuM1e1F4/Q629NJFS9/Pxh9kyW7+0Zq/xCyNfR8HFqf5asbcTqqIAb+HF
	 ZlsoqXUAOTJpMt10LbnBY+hU5SG6zcA+6fXSfS4/l9u8LtmBp6bik3aC+XhxgtjzDm
	 1s6Z0pZtZ2SAsRS790xJyIIrjZliv4U7lqXWg6XakaKbXZOyd6IaLLEoFCgE5hzgnd
	 Knn5u4JjywDiC90hslKjyc+kuh/LjKxNzPu7e8GaRfiCAvnoxrcX52bZeBHzwvZ5f2
	 mUnIkzmdxBZkw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 3E385CE08E8; Sun, 13 Dec 2026 19:59:17 -0800 (PST)
Date: Sun, 13 Dec 2026 19:59:17 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: KunWu Chan <kunwu.chan@gmail.com>
Cc: Zqiang <qiang.zhang@linux.dev>, dave@stgolabs.net,
	josh@joshtriplett.org, frederic@kernel.org,
	neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, boqun@kernel.org,
	urezki@gmail.com, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, jiangshanlai@gmail.com,
	linux-kernel@vger.kernel.org, rcu@vger.kernel.org,
	dwmw2@infradead.org
Subject: Re: [PATCH v2 03/17] srcu: Try idle expedited GPs in the caller
Message-ID: <9b10384c-21c3-420e-b1de-4f2697188c19@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
 <20261211135630.1294602-4-kunwu.chan@gmail.com>
 <2faeb458ba11ed1e4434eb2d26bd946b3a81ce51@linux.dev>
 <CAN_Opa8iGu-LY+-u8HC-9ub0YKkCitR=ZTj0qfd-ZAL4UU6-Qw@mail.gmail.com>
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
In-Reply-To: <CAN_Opa8iGu-LY+-u8HC-9ub0YKkCitR=ZTj0qfd-ZAL4UU6-Qw@mail.gmail.com>

On Mon, Dec 14, 2026 at 10:28:14AM +0800, KunWu Chan wrote:
> On Sat, Dec 12, 2026 at 11:15 AM Zqiang <qiang.zhang@linux.dev> wrote:

[ . . . ]

> > > +out_reschedule:
> > > + /* Only the caller that started this GP can register here. */
> > > + init_completion(completion);
> > > + sup->srcu_gp_waiter = completion;
> > > + /*
> > > + * Queue the work after dropping the domain's raw spinlock. Both
> > > + * mutexes still protect the handoff. This avoids the irq_work
> > > + * relay, which can wait for a tick on systems without a self-IPI.
> > > + */
> > > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > > + delay = srcu_get_delay(ssp);
> > > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > + queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
> > > + mutex_unlock(&sup->srcu_cb_mutex);
> > > + mutex_unlock(&sup->srcu_gp_mutex);
> > > + preempt_enable();
> > > + wait_for_completion(completion);
> > > + return poll_state_synchronize_srcu(ssp, cookie);
> > > +
> > > +out_cb:
> > > + mutex_unlock(&sup->srcu_cb_mutex);
> > > +out_gp:
> > > + mutex_unlock(&sup->srcu_gp_mutex);
> > > +out_preempt:
> > > + preempt_enable();
> > > + return false;
> >
> > Do we also use 'return poll_state_synchronize_srcu(ssp, cookie)' instead of 'return false' here ?
> 
> Thanks Zqiang.

What Kunwu said, nice catch!!!

> Paul, could you please fold this into 03/17 on your dev branch
> and add Zqiang's Suggested-by tag? I can send a fixup if that's
> easier.
> 
> Suggested-by: Zqiang <qiang.zhang@linux.dev>
> 
>  out_preempt:
>         preempt_enable();
> -       return false;
> +       return poll_state_synchronize_srcu(ssp, cookie);
>  }

I am curious to see if my testing will cause Zqiang's bug to happen,
so please fold it in and send it in a new version of the full series,
along with whatever else shows up in the meantime.

We have plenty of time, given that Joel has already sent the pull
request for the upcoming merge window.

							Thanx, Paul

> Thanks,
> Kunwu
> 
> > Thanks
> > Zqiang
> >
> >
> > > +}
> > > +
> > >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> > >  {
> > >  struct rcu_synchronize rcu;
> > > @@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> > >  }
> > >  might_sleep();
> > >  check_init_srcu_struct(ssp, false);
> > > +
> > > + if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
> > > + return;
> > > +
> > >  init_completion(&rcu.completion);
> > >  init_rcu_head_on_stack(&rcu.head);
> > >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > > --
> > > 2.43.0
> > >
