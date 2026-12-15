Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357307;
	b=ViDsi6IOqwRkZ131IP1G/vRKtWokB6cXGUsBBwu0ld8K/2RogMEIfurV1snqJ5+JZuyN
	 IiazCPjDu18+w++Wme4QI6wdQcKd5qFRvcF+6nOb5MgoDecSFBvj5CpKj6q/8Ni8V/qAi
	 HwbHdMZ646RxmyXdwQV1P6vDUYKr01QC3OsPKIjrucd/VkW46Ktzj2jL4BHgp015tqDFq
	 3Uj0Ug/d4/M8Gt4RSiFWy72ylUewBzTynRI9vKbaqGL9s00uSp1buWybMpYiolfacqAjr
	 1x+wxox37fxSi/KOb3Mzvqh5/BDDyran0dskXZxO/pOHBaA+Ag2OkjtoulxXDZjPJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357307;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UZ1kCRChQoq94Cm5oI+crrH031INtYO81oFt6IsQ6iU=;
	b=R0gBTsghfC+hgAotx2ao/9nYQay+OM4BcoGZmSnlZHiICFkDs5ZUGucGVlI2BP31mpxQ
	 NqyZAqivL34JAVRHJuk/QhXWDxYBTi/+EpsORmNf5e2Ic6dM2aJEjZ8xmz/VPlQBmQbk9
	 QeLh2OqpyhiwiAOj5dob9FLbvh2QXl5YOwWnSfax43I2h0LMon70ONykA+MCgRICyLfQB
	 YoEBWesTiIYHoy3ObkAZWUdcnyXlbed6ljpK5Sp57BlXh50LExnncxepCD/6PBlARpKw7
	 cbfMd2sbG95wBsSSL+qfXI9/1IkbshrhcR7tG930X67XSxGZN2kJE5S8OLn1JN4NZVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fm09wM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05E5C606A31F
	for <rcu@vger.kernel.org>; Tue, 15 Dec 2026 17:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y1fm09wM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1E831F0156F
	for <rcu@vger.kernel.org>; Tue, 15 Dec 2026 17:55:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357306;
	bh=UZ1kCRChQoq94Cm5oI+crrH031INtYO81oFt6IsQ6iU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Y1fm09wMzitA+6oid3ywoOauO31ioX8G5rLNNDWwxOwcA1Owaz2z9R64k5GVaec9e
	 2U6vv6HUxQ8Lzaef30OmcQxFWoEykQ1xzrvcU1o5Xgqx1ub2UkC1dxLglsFFSFTLVw
	 a5lWF+5zNZxwaY/Z/ZaZgAl7VLIw/h+8ZU/hNic1UTxIFW48WgygEg/kxJDw1YC4rf
	 QGNWZy0lHRfJ1Js11X81BTP67S7HgyQWltKbWcw7mdKLW09tIYylcTwWKAGH06CYxk
	 jtxFuXPmZwaZPM0G19z+pWj+TIc+E21dCp83bHfKt5uafX/5SOwEyNKELh+YlqBmtp
	 NN9xakGM3YWLw==
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-92125687442so9398136d6.2
        for <rcu@vger.kernel.org>; Tue, 15 Dec 2026 09:55:06 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFY9ztpwroXr4GlIaHDQlvwGen3bO7W55qJWnTDo4GU6498jt1AsBHL1AaB1/Eh1M126s4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZNpu0ov/US1M5AebQIBZIXsXm37/GzN4zqZXhaPa9wmNAihzy
	USHfH+b59ufT0HcOVR7zbJfjIDEpceabvfkuoqXrO1juP0WGD92hRMw/DsDeniQPCHzKqYlahuB
	Wq2hJGWi7rlyPFgrVdXpn2wp0C2gD10Y=
X-Received: by 2002:a05:620a:1a08:b0:94a:7e2d:e0bb with SMTP id
 af79cd13be357-94b003638b9mr1992318785a.40.1797357306062; Tue, 15 Dec 2026
 09:55:06 -0800 (PST)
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
 <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com> <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
In-Reply-To: <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
From: Song Liu <song@kernel.org>
Date: Tue, 15 Dec 2026 09:54:53 -0800
X-Gmail-Original-Message-ID: <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>
X-Gm-Features: Aa3M54pz5kgyj4yLAZ1WiEj5iW0W6qJsJEnPTymtdEVm6LWT5E4VBH86_wGMGpQ
Message-ID: <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>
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

On Tue, Dec 15, 2026 at 9:27=E2=80=AFAM Paul E. McKenney <paulmck@kernel.or=
g> wrote:
>
[...]
> >
> > [1] https://lore.kernel.org/live-patching/20261214152708.56270e66@ganda=
lf.local.home/
>
> Just to make sure we are in sync, these two patches are to go via RCU,
> correct?  If not, please point me in the right direction.
>
> https://lore.kernel.org/all/20261208212023.2149318-13-song@kernel.org/
> https://lore.kernel.org/all/20261208212023.2149318-17-song@kernel.org/

Yes, these patches should go via RCU.

Thanks!
Song
