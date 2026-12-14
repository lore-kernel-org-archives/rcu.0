Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267011;
	b=HIkOn6e0QUUeg7lm2Allc3NL91nckZq2sCo/hh0NCeIdZl5hJoWdNhYKFCFkMVN0qHNV
	 mDLBY24nE50Mle3fUzdoWkWTZRTCBQ/bp5othQpR36zDECwS8ENn2I6zPm6G3MizQD33j
	 O7+2rlbzEfG4LEaOdIrt/KzN/uhXb40qz5xuxBJ+56yPOwIzhFGgiLlvqq9ah7YL6T8XM
	 rtkizDqo8ViKwy0iJ1ek8vhqahPBJhsa0H2qrHvLqXJbvjaSZIlnfyac8fu7hhWr+dby2
	 ucgzB+umM2xYVUYH9544xaIlil8q4+d2kpnh+RkbOtyk5yd5S+fQ7lDK80Xp5iQzWAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267011;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=8IN2iOHZwBDTY9FFNQ5zfTMtmk35gjEYT7JfpvFyoGg=;
	b=O5nzE24ZjLksaeWuj5OdE8KikuG824EltOkYphQD0c+kFMUJMHTRTh9X58cVHFpD8ud1
	 TEPhM/hjwhbVZqNNyVPqf349ZSb82JouRdytMV3Sth7drGvZPMzA+iUvjmLY6J92jEfxT
	 xUy0j6xoBn11DEV38Gc+QquDoKOCw8oKq9cvPubgMLUTRKmADtj0fMTyJbbQ7aDYvHkV3
	 +dsOeQGueYEZcfb1kZ0n4TIDVEJ7sh9mo0U1P1xzswJ4InkF5pnQfa2c+/370/q0157sj
	 UqU2dWxiojKx9Maqs/IML9aNo3mv7RRd+xCDtB+jKa4VxN48QzetYlTvamRunj8Ui8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLKxRBpc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3D3A606A684;
	Mon, 14 Dec 2026 16:50:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kLKxRBpc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 586BF1F00936;
	Mon, 14 Dec 2026 16:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267011;
	bh=8IN2iOHZwBDTY9FFNQ5zfTMtmk35gjEYT7JfpvFyoGg=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=kLKxRBpcPe578KR+5H+HCMzvoz8M4G1nefX6lsaQ3j4O1x3yYHG14YzBqNTerf9mK
	 WUYZTvkxeKm9bOVeC+m3Mw0H/+LW1fzof1RjLBm++T/tKvEfPT24+DwHdsW7sCTZhg
	 XQD15DycXd+7Ol0+9DtVsDERZr/kNd4DP8i/tO2/zvGJWvYp5a4D7XFz/LlVJcxhnh
	 mDPzuhDUdt4r4aWRSyJvBZp26rwldQWYxIiLewmEyBwZiYN9Hdx0n6qA/D/Gu1aE1r
	 aS2BVqfXFIC86A+V55augKXoEZzbn89wK/aDSuH3cZsLXwwXwYfuYQRvPgPG65Atq1
	 iJLZ1f3VnYOTg==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 1CECBCE0A73; Mon, 14 Dec 2026 08:50:11 -0800 (PST)
Date: Mon, 14 Dec 2026 08:50:11 -0800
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
Message-ID: <cd090c71-29e4-42dd-a4a7-9f82f6e89b65@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261211135630.1294602-1-kunwu.chan@gmail.com>
 <20261211135630.1294602-4-kunwu.chan@gmail.com>
 <2faeb458ba11ed1e4434eb2d26bd946b3a81ce51@linux.dev>
 <CAN_Opa8iGu-LY+-u8HC-9ub0YKkCitR=ZTj0qfd-ZAL4UU6-Qw@mail.gmail.com>
 <9b10384c-21c3-420e-b1de-4f2697188c19@paulmck-laptop>
 <CAN_Opa9atQrSWXwNgAhehtbFjm8=tHKrTqXK6+HkhLujYmffog@mail.gmail.com>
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
In-Reply-To: <CAN_Opa9atQrSWXwNgAhehtbFjm8=tHKrTqXK6+HkhLujYmffog@mail.gmail.com>

On Mon, Dec 14, 2026 at 02:16:52PM +0800, KunWu Chan wrote:
> On Mon, Dec 14, 2026 at 11:59 AM Paul E. McKenney <paulmck@kernel.org> wrote:
> >
> > On Mon, Dec 14, 2026 at 10:28:14AM +0800, KunWu Chan wrote:
> > > On Sat, Dec 12, 2026 at 11:15 AM Zqiang <qiang.zhang@linux.dev> wrote:
> >
> > [ . . . ]
> >
> > > > > +out_reschedule:
> > > > > + /* Only the caller that started this GP can register here. */
> > > > > + init_completion(completion);
> > > > > + sup->srcu_gp_waiter = completion;
> > > > > + /*
> > > > > + * Queue the work after dropping the domain's raw spinlock. Both
> > > > > + * mutexes still protect the handoff. This avoids the irq_work
> > > > > + * relay, which can wait for a tick on systems without a self-IPI.
> > > > > + */
> > > > > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > > > > + delay = srcu_get_delay(ssp);
> > > > > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > > > + queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
> > > > > + mutex_unlock(&sup->srcu_cb_mutex);
> > > > > + mutex_unlock(&sup->srcu_gp_mutex);
> > > > > + preempt_enable();
> > > > > + wait_for_completion(completion);
> > > > > + return poll_state_synchronize_srcu(ssp, cookie);
> > > > > +
> > > > > +out_cb:
> > > > > + mutex_unlock(&sup->srcu_cb_mutex);
> > > > > +out_gp:
> > > > > + mutex_unlock(&sup->srcu_gp_mutex);
> > > > > +out_preempt:
> > > > > + preempt_enable();
> > > > > + return false;
> > > >
> > > > Do we also use 'return poll_state_synchronize_srcu(ssp, cookie)' instead of 'return false' here ?
> > >
> > > Thanks Zqiang.
> >
> > What Kunwu said, nice catch!!!
> >
> > > Paul, could you please fold this into 03/17 on your dev branch
> > > and add Zqiang's Suggested-by tag? I can send a fixup if that's
> > > easier.
> > >
> > > Suggested-by: Zqiang <qiang.zhang@linux.dev>
> > >
> > >  out_preempt:
> > >         preempt_enable();
> > > -       return false;
> > > +       return poll_state_synchronize_srcu(ssp, cookie);
> > >  }
> >
> > I am curious to see if my testing will cause Zqiang's bug to happen,
> > so please fold it in and send it in a new version of the full series,
> > along with whatever else shows up in the meantime.
> >
> > We have plenty of time, given that Joel has already sent the pull
> > request for the upcoming merge window.
> >
> 
> Thanks, Paul. I'll leave some time for testing before sending
> the full v3 series.
> 
> In the meantime, I'll fold the cookie recheck into 03/17 with
> Zqiang's Suggested-by, test the change here, and address any
> other issues that come up.

Sounds good, thank you!

							Thanx, Paul

> Thanks , Kunwu
> 
> >                                                         Thanx, Paul
> >
> > > Thanks,
> > > Kunwu
> > >
> > > > Thanks
> > > > Zqiang
> > > >
> > > >
> > > > > +}
> > > > > +
> > > > >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> > > > >  {
> > > > >  struct rcu_synchronize rcu;
> > > > > @@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_struct *ssp, bool do_norm)
> > > > >  }
> > > > >  might_sleep();
> > > > >  check_init_srcu_struct(ssp, false);
> > > > > +
> > > > > + if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
> > > > > + return;
> > > > > +
> > > > >  init_completion(&rcu.completion);
> > > > >  init_rcu_head_on_stack(&rcu.head);
> > > > >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > > > > --
> > > > > 2.43.0
> > > > >
