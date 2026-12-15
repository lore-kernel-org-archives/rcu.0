Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295486;
	b=RpT7UoEABtbVHKB6smxfytbMtmfN+5iEKWD9Mr4/vzissMa8+Q3CR+ih8M3IeKw8LEo3
	 n3hXsPv6SDNg/Sg8eL7kY+yVhYzVnIBHi3oRclaPWwSPtALWHrWM3H5qbJZ6yW/6Duyf7
	 uXdgspZYRtlUOSLLc6fNtAvyQfAE0etcWPaIh8w39PlmcPFujDEndn08VItLaZcGJ5xt2
	 4TMoIXm8ldBncKk/quJu0TBKW5TMDYRJGjjN1j/+YxPT+afgxotbiHov/UPpIcyLIituE
	 UmfQ78iC422CYdsQnXrf8pW8sglmyViDYFjD3bqViyKWi4ETU4Bhr2S3yXaa2rVfZ9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295486;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJyN9yuYDzMnp4BdlmfgfXa8zTroOcFhxIBkLb0ePFs=;
	b=UWMiSWK/p2KbCyZ33FHw4iT6cPoSG3h9K87G1gVuOt+OXxTXGFFsNi0h7NOEFbzOdfLv
	 GGmoUoFL2otxiAZkEtNJ8/GiRbMT+lIdJUIOspwuoZPV0Z8zhNAJ7WJBxswgyDtSVO4zi
	 /AZ5wwPNSSDPWrVG54dJaNXXhB2Ftyw7MKekY3qajl7OX60H55dB27z8bHjepbS+llEyl
	 eIIWi/jrR3eECEujZGyF6ZMRIbHOAQcLunocCo9CYLKqr4y7Sgcoo8KS5hkJHeW6cihD7
	 Lf2YXvIhQSznT+158o126J9xi4iC1RsxOLQOPpLntgZbLo1+K5FdalF78lI8ySN8ryw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlWL3sLY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90635606A337
	for <rcu@vger.kernel.org>; Tue, 15 Dec 2026 00:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BlWL3sLY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6951F01573
	for <rcu@vger.kernel.org>; Tue, 15 Dec 2026 00:44:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295486;
	bh=HJyN9yuYDzMnp4BdlmfgfXa8zTroOcFhxIBkLb0ePFs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BlWL3sLYcysWApIaiagOLwttJHA4yyjTQ/3zf3xLxpsjHjqPiq0Ozk0pAHVtvD48d
	 nwA86ZEDSYv15yHgCGTqx19amtEzouxuKOQ3qVekBBnjKc9x964IZqXWnigTpqWHsr
	 PS4JHmvVzcser/8IbpWcvQEDbsZGDYVtWUAVE6MbYyBmZGqEmPrnA+lGr7m6Bk6zu2
	 nx8aK9d/ypz4f5No5V0UpXRikzaiD9eK1dlmgXwy7ES6ZlOgowsZ2PqjpIti5tyEzZ
	 Lx/BMdcvEZn3KEIZaPQzuwkgz8hPTUwjtiohuY7c1o/ciX5HifU3GjA0PCrRUIcqms
	 6hly0ElfDjO2g==
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94961ed97bcso22732285a.1
        for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 16:44:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHTg7R27U94GyxO/x7lYptKnUrWJx+fYnIOHHC8lOUPP59HJQxOtW/srcssDk7h9cHHhvs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+yr5wGxDmLaIATTJGX5Dh7sjsIm7Vi4g/2KSKt8sa/REurWZCO
	gPKQJfLqBRf5KMwaBGNNGhb0tIKrqhwTp6jPzHUTTbiXhoN01OvMaa8OpRTnHprS9N056fYRrKl
	Ln6QX6GGhDc9pZWDI8L/wwSQySun8KpY=
X-Received: by 2002:a05:620a:44d4:b0:94c:a6a7:6721 with SMTP id
 af79cd13be357-94caea1d272mr110980985a.48.1797295485748; Mon, 14 Dec 2026
 16:44:45 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <20261208212023.2149318-17-song@kernel.org>
 <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop> <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
In-Reply-To: <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:44:34 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com>
X-Gm-Features: Aa3M54qXY7vou4XdQkyiUIkfZ6Ks-6D5A-Rx_SiliKmjwFfHvytwiWMEs3aieKE
Message-ID: <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com>
Subject: Re: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching() __always_inline
To: paulmck@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, 
	kernel-team@meta.com, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 4:43=E2=80=AFPM Song Liu <song@kernel.org> wrote:
>
> Hi Paul,
>
> On Tue, Dec 8, 2026 at 3:57=E2=80=AFPM Paul E. McKenney <paulmck@kernel.o=
rg> wrote:
> >
> > On Tue, Dec 08, 2026 at 01:20:08PM -0800, Song Liu wrote:
> > > ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
> > > taken the recursion lock. The Tree RCU version is a notrace function,
> > > but the Tiny RCU version is a plain inline function. An out-of-line c=
opy
> > > of it is untraced only because inline implies notrace.
> > >
> > > Make it __always_inline, which implies notrace. No functional change.
> > >
> > > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> > > Cc: Frederic Weisbecker <frederic@kernel.org>
> > > Cc: rcu@vger.kernel.org
> > > Assisted-by: Claude:claude-opus-5
> > > Signed-off-by: Song Liu <song@kernel.org>
> >
> > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> >
> > For both of these, I am guessing that you want to keep them with the
> > other patches in the series.  However, if you would instead prefer that
> > they go via RCU, just let us know.
>
> As discussed in [1], we prefer to land these changes via subsystem trees.
> Could you please apply these two patches to RCU tree?

Forgot to add [1].

Thanks,
Song

[1] https://lore.kernel.org/live-patching/20261214152708.56270e66@gandalf.l=
ocal.home/
