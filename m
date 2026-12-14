Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797229025;
	b=b+cg0NWyjwkcAj4nJ/Lj8PW9WlVyPz6/N8xEb0KUMisDJZO6MtF4+FwX7k537NgTxjHg
	 R5uqp+2edQSRfrBP13aeiNpCj9KOPihjjJPJRp/gX7xXesElLKt1CECwBUKinfEdeLb+0
	 azF8dARh/hZetKNiMwICwXWlIhERRmMQP3zV5K0mggSEibPWvL6iQDRZ9dX7/hfqiQ8cK
	 BnICRbQoLtqaoRDpMvjBzgE8ewrFuPFAfiH9qXqEF9xtUdIZJwJFdHbM/fqvn1uz22bB1
	 zcA2osd4rYT6fweEk8rB2UJIkTjZuoW09lB4ZIISw4DiS/YmraN59gIVC0bfwcVbnEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YftcfzRXl95h3DlO6gmBsZhN/FlLZjYAncDRC5nu6r8=;
	b=GiRQquDyHgOYxEuH18NDVFrcde/7d7kh2g/PNzfzGL20A2e+nROc/Wp0k3g+3ADB+/N0
	 RKw6ZF2Z5d8JlQNUeeJcUQhiPqE/NuRgUq+u1HynMyen9RDiyTwwgzaOdaLYItb95/P8U
	 1tb/bQxu4PBUQhyqJ+yotMPjg8fRn6heJwjF7JKayafTqxBZx4r/XCWf+dxcSYMgVUPDS
	 6IWxFKRpGCV1kROnmB1WP/dVWJyJUTLsIXCjj3dS6R30+3lTK4lRvFH9CyIdoD0QwYqCu
	 WKXAKCe2wxSIq9ROpw+p5XGE/dT7kb6QOhCJoXQpqMBMJfmNmXJDJ8ZBL+cQzsC1Mrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMk0a5Sc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52D0606A327
	for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 06:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMk0a5Sc
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd84544573so3188135e9.0
        for <rcu@vger.kernel.org>; Sun, 13 Dec 2026 22:17:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797229023; cv=none;
        d=google.com; s=arc-20260327;
        b=M5AH8DSiLf0nBSWTQR5z0x3e8Sz0Sn7NdL/yJsBDiJm9U6oJtULTpm9gWoqB2yhAqr
         Dz+o7Un1c8GdV6NJjsU33i4ue4GeaX75hYtth9DqZpWdBkoMc/wyiBasnyCvvKfbf0j+
         +hZB0P2O2AE5rwL1QZqjyEVwvv6f3igOUJmMfOYam9o+8Y2L6xb8kI28HSCC6vvijCFA
         2bQsR+A0HcdmFdp4mwcE7uHGNTaNdK47ZmeznS0wM0aapYpEWRp3565hxcN1KtUfX/ar
         FdL6Z+w34Hihz7llYHZbdr8A5Hnz+47DC2yWybeca7mPJJdP9P3YBx/RgC3FjIGkACI3
         VKbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YftcfzRXl95h3DlO6gmBsZhN/FlLZjYAncDRC5nu6r8=;
        fh=xmXq6O2HdJ2COINRxrHQ2naS9Gnb374K8k7049NueoY=;
        b=QdlY4d0I4QbPkb0TPQAiLvm8RwCrPn34MUbdpOe4O2nq7cHnYLmutHQIguSPqYJXs9
         zLKGmzwF4aGsKCiwzcIwwVRxJcrL9cFxiofnaSnQSmUFfIWAjwyCEUSgr4LrCQKHG4Vb
         DCoiet/Mjdd52uypUp3wrEQE1ree8JZ6+WAWoWZKGZvCuWQmSN6Pu887zJMj4+UKxONz
         G2jHzJNVwQLugACtTthD8UdNYcgFN7qJSRqtD4w9KOZVlX7t+WoJri1EDaEyVBHIBhWp
         Uq4xvdKfhEpqR0uOdeXNmY5+RXJIWBb2WT6N8mHZA0AVGWl5zwLkNhNJQKiLewWgo0k4
         Y/RQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797229023; x=1797833823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YftcfzRXl95h3DlO6gmBsZhN/FlLZjYAncDRC5nu6r8=;
        b=LMk0a5Sc9wwrdJ1v6uWJyXW0G8Dj04wxnkS81vbiCsiH+QxG/NXEy8KeJJ44FG14Nf
         +rG482aoTxquuoehEeKvWmMDfVgJ8PQesVSDFlyOw5ym1vPxP0c8NXKvRGZjvp/RArwb
         Cdju9X8PWaX6J8QnQki6NFRr3pd2EwxB5KvpeuVMEUB571Y4HoRhjj+BO0RaZe13pbeZ
         bFI7xQ1bET77yitKYg4TtEPcVm2Y41b79fHcC/dY04Xl15//ZmAOrQnUglWvIhgIYIAB
         lPW7/Lxs7xugptUt5/FDfxU6LAjFvqO4IQLbgLmGZbP8Pn2DCr3qKD43AiF0sc2o4q4k
         tBQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797229023; x=1797833823;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YftcfzRXl95h3DlO6gmBsZhN/FlLZjYAncDRC5nu6r8=;
        b=Jx2rkpBAi/r649lz3SI4jJSa/lLGcr0Fk/8ql6sAOfcTZzsgcJFpjGUokDYFkfrATT
         Fi/tty0t4qchYPdNRCW8Ir3qL9e1yaTwTVPhQKsq69a+uRUap4AUrRb++RU+6ph+4oVQ
         pFKmW40jsPsBXHIYJO0Pzu3R4eOSKTHuAWOa2hsuL/LT7oGFN2beAI0k57N3gtl2wszi
         mkXfecvLsfYjF2W/6euF5DtYUZDLXqGmeGh3mXpsmN9XVElO25xTiUtBqexZRxj/emgd
         R1Sd7S8SMWDYBk+QaW2nglR0AwYeN4zR11oascnxSnG+uqSxA+Fhftzmc9Fu2YcYhvx4
         Cslw==
X-Forwarded-Encrypted: i=1; AL+hErE44mT7CvkszZcrYTwNmbW8DRddJOOMZlMSHN7kbrGMVDbLhgjQdZ6jJfe2BNlzmeY+uQA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1HGxwocxOUiQD4e9j8qsHIBMWBe1pW3zX3oL3ovfjSgfh8HHw
	eC5rDqw44AHaGRHoEuEFDPnufjqWWqL97tdmdrYV9nqqfygLoSN7kKS6+9QlwdH9T7LnlMKtLLj
	949mk7huAOtI1+2C69PFBgEqwFmyGNQrmLuxK
X-Gm-Gg: AZFdTZfRjd3iAiZAdk2Bae269OzuP5efQsnkXpRzF/dyEz/HqU9PnAdR6ZLA+s6aP6A
	363jF/IP9ISTtWldKXz6RKEzog1LPS1h6pZosoYFB2s02mS581TfgaoKC57MMy34a1c7MMIoOgo
	02hPU9yMl1vBjKV7QDH8P0vElmrlzmBpO/SEM8HbVYYg3keiPbVgMorOY2WIf7HeSwsWUw+avPl
	a2zIMpKl7kqJmER4dODs858PisTcmjWu2U+KdZCLJLj0ih/e/P3dAG0yEKpYD+pQVuvR7mQ6Nu7
	rsbGr9z0rPzqD4M17vq/WQd8OG6YhTp3dFLWl/Q0nH8+ADPOl0gR34/rr+fk4186NSjv3BZpDP1
	p/yZPaYkvhdfCPinMEhA6UcKH80O0oBWCmUCQnTREb7kqrUja1FVi+SAnNE9nG1wfi+CGvA1kFd
	d+kwr2a0AIy0l8kObFqtCSOyoRP0741xDzr24eImCNNdwoZqDc6OJb3h8MsBgz8HEeEMdKPA+Fb
	lNeHEJwui6xgrBe4PwymNJSqA3rbGmUpq1hIww=
X-Received: by 2002:a05:600c:310f:b0:4bb:d58e:eaa8 with SMTP id
 5b1f17b1804b1-4bc34cb7b7cmr106644835e9.1.1797229023061; Sun, 13 Dec 2026
 22:17:03 -0800 (PST)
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
 <CAN_Opa8iGu-LY+-u8HC-9ub0YKkCitR=ZTj0qfd-ZAL4UU6-Qw@mail.gmail.com> <9b10384c-21c3-420e-b1de-4f2697188c19@paulmck-laptop>
In-Reply-To: <9b10384c-21c3-420e-b1de-4f2697188c19@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Mon, 14 Dec 2026 14:16:52 +0800
X-Gm-Features: Aa3M54ohPTzxIKiIn19jWN32gvDg5zcsQ_TJp45gZqGprvdVQXKb0DwIy6Km2Zw
Message-ID: <CAN_Opa9atQrSWXwNgAhehtbFjm8=tHKrTqXK6+HkhLujYmffog@mail.gmail.com>
Subject: Re: [PATCH v2 03/17] srcu: Try idle expedited GPs in the caller
To: paulmck@kernel.org
Cc: Zqiang <qiang.zhang@linux.dev>, dave@stgolabs.net, josh@joshtriplett.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, 
	boqun@kernel.org, urezki@gmail.com, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, jiangshanlai@gmail.com, 
	linux-kernel@vger.kernel.org, rcu@vger.kernel.org, dwmw2@infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:59=E2=80=AFAM Paul E. McKenney <paulmck@kernel.o=
rg> wrote:
>
> On Mon, Dec 14, 2026 at 10:28:14AM +0800, KunWu Chan wrote:
> > On Sat, Dec 12, 2026 at 11:15=E2=80=AFAM Zqiang <qiang.zhang@linux.dev>=
 wrote:
>
> [ . . . ]
>
> > > > +out_reschedule:
> > > > + /* Only the caller that started this GP can register here. */
> > > > + init_completion(completion);
> > > > + sup->srcu_gp_waiter =3D completion;
> > > > + /*
> > > > + * Queue the work after dropping the domain's raw spinlock. Both
> > > > + * mutexes still protect the handoff. This avoids the irq_work
> > > > + * relay, which can wait for a tick on systems without a self-IPI.
> > > > + */
> > > > + raw_spin_lock_irqsave_rcu_node(sup, flags);
> > > > + delay =3D srcu_get_delay(ssp);
> > > > + raw_spin_unlock_irqrestore_rcu_node(sup, flags);
> > > > + queue_delayed_work(rcu_gp_wq, &sup->work, !!delay);
> > > > + mutex_unlock(&sup->srcu_cb_mutex);
> > > > + mutex_unlock(&sup->srcu_gp_mutex);
> > > > + preempt_enable();
> > > > + wait_for_completion(completion);
> > > > + return poll_state_synchronize_srcu(ssp, cookie);
> > > > +
> > > > +out_cb:
> > > > + mutex_unlock(&sup->srcu_cb_mutex);
> > > > +out_gp:
> > > > + mutex_unlock(&sup->srcu_gp_mutex);
> > > > +out_preempt:
> > > > + preempt_enable();
> > > > + return false;
> > >
> > > Do we also use 'return poll_state_synchronize_srcu(ssp, cookie)' inst=
ead of 'return false' here ?
> >
> > Thanks Zqiang.
>
> What Kunwu said, nice catch!!!
>
> > Paul, could you please fold this into 03/17 on your dev branch
> > and add Zqiang's Suggested-by tag? I can send a fixup if that's
> > easier.
> >
> > Suggested-by: Zqiang <qiang.zhang@linux.dev>
> >
> >  out_preempt:
> >         preempt_enable();
> > -       return false;
> > +       return poll_state_synchronize_srcu(ssp, cookie);
> >  }
>
> I am curious to see if my testing will cause Zqiang's bug to happen,
> so please fold it in and send it in a new version of the full series,
> along with whatever else shows up in the meantime.
>
> We have plenty of time, given that Joel has already sent the pull
> request for the upcoming merge window.
>

Thanks, Paul. I'll leave some time for testing before sending
the full v3 series.

In the meantime, I'll fold the cookie recheck into 03/17 with
Zqiang's Suggested-by, test the change here, and address any
other issues that come up.

Thanks , Kunwu

>                                                         Thanx, Paul
>
> > Thanks,
> > Kunwu
> >
> > > Thanks
> > > Zqiang
> > >
> > >
> > > > +}
> > > > +
> > > >  static void __synchronize_srcu(struct srcu_struct *ssp, bool do_no=
rm)
> > > >  {
> > > >  struct rcu_synchronize rcu;
> > > > @@ -1716,6 +1856,10 @@ static void __synchronize_srcu(struct srcu_s=
truct *ssp, bool do_norm)
> > > >  }
> > > >  might_sleep();
> > > >  check_init_srcu_struct(ssp, false);
> > > > +
> > > > + if (!do_norm && srcu_expedited_fastpath(ssp, &rcu.completion))
> > > > + return;
> > > > +
> > > >  init_completion(&rcu.completion);
> > > >  init_rcu_head_on_stack(&rcu.head);
> > > >  __call_srcu(ssp, &rcu.head, wakeme_after_rcu, do_norm);
> > > > --
> > > > 2.43.0
> > > >
