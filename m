Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798049007;
	b=gFOwRCxu8g7xzd256+5bLIfiOCS9vpb+oUy0D4O7wMqmgBJyzSBj0XiosPvNlzRaTvcH
	 c9msIoz5Bu+WA3GC6rFqzsU4ZhRo/YHB4uF6Gv2TWhvR4b2ApJEhDvfIQGqjGgfTbM8Oy
	 oYe7eRgIsWGJOoJbFeSVluf2P31hJ+XTfLHh3wbgasqiHfRcJBGU8ycnLPpNVoStwqEm/
	 TR7g2olXafgB5/dbljf7OWSSupzKNNLHFNbCQivdVNUBQuis7MmgpQm03w1ZdQP5GOlYe
	 naySCjGx6DYV7Mwh6opwP9L9vCVB/6CLc3p0YZlsPK9I3Kqx346LbvtbCFynxs7+4mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798049007;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=TaBlT8Vf48mZUS0N7P+HdE3QF1vqfJsmZYyYnFjWA6k=;
	b=XI1uB6cvqUvPuTYHJkLpfz9rbuApYqB3xPJcW9HuKf6ue8PeguKaB3uKcxqb3WGnpWRL
	 EUi/XGMlnQUQoTSUb8Tp9pOojz1PqXuejs12YHOW0Out2qqUmDqj5OJFxsm/ZXF7b+wv+
	 X2baBrh3/njfavrG7jw1lr12/lhDtgZoL9r9b671VOuMZs5rP1FhUBrtTEyXojRcdeKVz
	 Mp5AzfJit7f3kl636uiQbxWGFOiQjk8rQyqOzAOvsqy23JWKtaKhM6lBydYBcg8xa3qlp
	 7G+aL2DNV3NWNam2+L1/1S1EWHw3Jlg0nXfdVX5nUvfxI2RyR6HygS3XBLbpbOQC/Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpQhbjTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1665F606A31A;
	Wed, 23 Dec 2026 18:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CpQhbjTw
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 7C56C1F000D9;
	Wed, 23 Dec 2026 18:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798049006;
	bh=TaBlT8Vf48mZUS0N7P+HdE3QF1vqfJsmZYyYnFjWA6k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CpQhbjTw+hVGswhGf0yVJVktxoXFBB+EmmdCkJGBLq3fjCZ6gnGesJ57lA8gZ7XOF
	 XC0YjYHDtqUMJFgrVcN9whZJXyRzA67qcCMkF93EMRFMIX9SX97kQspCEFS/7a+tjR
	 xBV+NHIxq5jkqYaL8UMWq8shM/byGQnXeu/ou6ir+lP6/TL61hhsRl9mpBgcHldogM
	 ZX/cH+QCwesB7/TR+gBNYJYc0i1F1zwvdqBOwIxl6UrjrIVvPh9mCMcoyzAbwGB8Fm
	 ViCre/CEoBp3cfILvkpC0jJNnW1f6BTDbQnTu7IeazhKBC2v00lO0CLnG4GhXKlC5u
	 3YDgCaZ3M7ZUA==
Date: Wed, 23 Dec 2026 13:03:25 -0500
From: Joel Fernandes <jfern@kernel.org>
To: Puranjay Mohan <puranjay12@gmail.com>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, rcu@vger.kernel.org,
	paulmck@kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH rcu] srcu: Don't take debugobjects locks before
 call_srcu() defers
Message-ID: <20261223180325.GB4165027@joelbox>
References: <20261223030007.4162006-1-alexei.starovoitov@gmail.com>
 <CANk7y0iqTBgp5TL-d1GLutWXPpbUqjMzpMkdf=nXqNQDVwtSLQ@mail.gmail.com>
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
In-Reply-To: <CANk7y0iqTBgp5TL-d1GLutWXPpbUqjMzpMkdf=nXqNQDVwtSLQ@mail.gmail.com>

On 12/23, Puranjay Mohan <puranjay12@gmail.com> wrote:
> On Wed, Dec 23, 2026 at 3:00 AM Alexei Starovoitov
> <alexei.starovoitov@gmail.com> wrote:
> >
> > From: Alexei Starovoitov <ast@kernel.org>
> >
> > call_srcu() can be called from any context. BPF relies on that when it
> > calls call_rcu_tasks_trace() from NMI and from tracing progs. When irqs
> > are disabled call_srcu() adds the callback to an llist and leaves all
> > locking to irq_work.
> [...]
> 
> rcutorture's nmi_calls hits the same lockdep report for srcu, srcud
> and tasks-tracing, and it's gone with this patch. A deferred duplicate
> can corrupt the callback list again, as in v7.4, so I'll follow up
> with staging entries for SRCU like my call_rcu() series [1] does.
>

Awesome, to make it easy to apply, you can combine that other series with your
upcoming SRCU series as well and apply Alexey's patch in the same series and
send it all together since it's all related to debug objects. I will review all
of them together when you do.

Reviewed-by: Joel Fernandes <jfern@kernel.org>

thanks,

Joel Fernandes



> Reviewed-by: Puranjay Mohan <puranjay@kernel.org>
> Tested-by: Puranjay Mohan <puranjay@kernel.org>
> 
> [1] https://lore.kernel.org/all/20261221145459.1796926-1-puranjay@kernel.org/
