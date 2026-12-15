Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295425;
	b=dVIrYvOdK+Hry5t+uGzkvrSsjlKROqGEfz0UVPjDXqc7+Iv4p96Hj4vpdPhKfK6gGd/L
	 MokaeisjEe1Afo+AmxKVaXfCa+CcH0lhVFRDsMYMuF40zDT6y4PBbpQg/UlYS46HEfp41
	 hYjhLGQfJNibkLdO1KfknJEdPRjhLeqxlY4YtJ0S4xqzNJQflBd7Uo84PATPbqHUYUeTX
	 l5+WQTxTpPAb8oNUYyxwIJRx0gtJQw7WHZMP80G9zZ1msiNzRTbL7oZKqy3sATa5r7UL5
	 IzXDPXR6Foz8W5mfgFHf2oX6vb2wxEFdS2RhVaJPVXorJJsQD81bhUh77q4BaypOvNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295425;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g3rQmHhoaRuCNKbhM/pJNb3KDx/GEjeiF643F+XtGvM=;
	b=NQgVy1uziiztkU3Z0S4IFzTjf2NiULhTjvibCGcilfmXcUh2zTuPrwIFqEsvvknj0kPY
	 3ruG3rEE2zr+SxIh2DN/eryuBUqHO9vWsvLz6KSJCZWJyHptkP3fdD+qO4+rQVCy7y1WQ
	 vd3Y1pVJqRiRZAxdw/+P20RcMeaYQTlMiDDDKFK2xifFb15WzIn8LmCzlZH4P+hjsZVv7
	 3k32+XMG55aqhse4TrVihnJ9HpopCZ3cJUoJdCiivRptluBUxvdUkSM4a/nUS2WePvk3C
	 bv72CybJP5IlNCu+qPThecnh5zuj3D6FtFGhcsgbMEIP1YS8tI8AJBWWx2O4Eqd2FJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e14BC3G0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FC1B606A326
	for <rcu@vger.kernel.org>; Tue, 15 Dec 2026 00:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e14BC3G0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B73531F0156B
	for <rcu@vger.kernel.org>; Tue, 15 Dec 2026 00:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295424;
	bh=g3rQmHhoaRuCNKbhM/pJNb3KDx/GEjeiF643F+XtGvM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=e14BC3G0qvBw+AFpIODvxkPCXm6iz/lobRzR4iAx+ebBha/PXwcIae/bUNmTQO7tH
	 LwHyYh1ujLYbCQCVxqjPTvp0KNwp2Ys0fghkminK655Y9BXPIILXZMecTn+J39ou2A
	 D+IdifZqkbM4OMXHkdYSFLaCz5a7ugh1t+YBLOQ9acURz2NQMr9p9Vlw7uv6cnjQkW
	 U4xFeAgnCrjNmiGLctX7cxvZIPhVQCwWp5wgmCID5laqgPCiTbGfzGvL9keCvqWOMG
	 t873DtSumPr94Nv/2LLe4yAzT40ewLiSA3SLuHmj8Jm9XxzgDu5bHFNdm2HcbM9/ZA
	 tK7pF3ZTxDJtA==
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c3441515fso24070885a.0
        for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 16:43:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE8zaSTL4XYJVZEglzcW6w3WPMKSubim4wXwVwDci+yg+8RbaWW7xP6Zyk3Ywlvn1F9A68=@vger.kernel.org
X-Gm-Message-State: APuU4Z9X0y7DrMYpXdauIi6etRg8i62f4bmQEZ6oFNSAPwUsz+mui4m1
	O7Cu2hIF90HUErdLFIjORz6obwujfDGJb3yIoFpceJlM9X8HLK8uzRp7+CXeClzPtC7OtbA9nah
	57K8fbn3KCDnclTvbZGxF59wYa+TfMh8=
X-Received: by 2002:a05:620a:7081:b0:94b:4fb:d1b0 with SMTP id
 af79cd13be357-94ca9355a6cmr333439685a.29.1797295424038; Mon, 14 Dec 2026
 16:43:44 -0800 (PST)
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
 <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop>
In-Reply-To: <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:43:32 -0800
X-Gmail-Original-Message-ID: <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
X-Gm-Features: Aa3M54oQvguFs5hFLGD08tCXvAGNCFKzUz-6xXwm1Mqwqm4-2JtIbJF5z133W_M
Message-ID: <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
Subject: Re: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching() __always_inline
To: paulmck@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com, 
	peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com, 
	kernel-team@meta.com, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul,

On Tue, Dec 8, 2026 at 3:57=E2=80=AFPM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 01:20:08PM -0800, Song Liu wrote:
> > ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
> > taken the recursion lock. The Tree RCU version is a notrace function,
> > but the Tiny RCU version is a plain inline function. An out-of-line cop=
y
> > of it is untraced only because inline implies notrace.
> >
> > Make it __always_inline, which implies notrace. No functional change.
> >
> > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> > Cc: Frederic Weisbecker <frederic@kernel.org>
> > Cc: rcu@vger.kernel.org
> > Assisted-by: Claude:claude-opus-5
> > Signed-off-by: Song Liu <song@kernel.org>
>
> Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
>
> For both of these, I am guessing that you want to keep them with the
> other patches in the series.  However, if you would instead prefer that
> they go via RCU, just let us know.

As discussed in [1], we prefer to land these changes via subsystem trees.
Could you please apply these two patches to RCU tree?

Thanks,
Song
