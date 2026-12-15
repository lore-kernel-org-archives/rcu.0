Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355641;
	b=BUbT/HCceFvxFSADUNvw9BV4DcU5H4w5vGBumT1uLcfXo4c1xntQdunKCGwqVfOhzAaL
	 zxZqn/Jh+55c6ZW77Vc7DiMm9lGmUyHMGBDLX+Mwr7cr5LbkVlAirVBZVO7mapWP0I0Ed
	 3QxBlEyffeszbZUeOu1dD1LA1WomhFgYgzFNrH71KsS3nmS3O1ABcOonOdb4e1TWJISpB
	 peWMdEoWoYmV1Uj8xV44baT8RrEjJHkooXEoWqug1CFp+CG8xQ3/TbtEYbykqI7e3HxHh
	 qysW9DKcLhVmByVlVmFp2P805EJ38ZzrbhCA3cfWnBr+JHclS/U5xBii2f2y4P+QjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355641;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=A/ODOspoKP/15PYx4fif5lFHfdrfpCg/XTLqZde0/4E=;
	b=uBJkki0Dx0tySPuPqRSuwuRxe8KQ2kpwbx0aG+RKRi8Z5DCtMfiuwfNDJdBeWPtxHejg
	 gwLocrg8WYu1AeLW+i+brorXSqRQDOLcr+b+sT15ChUtDACe/KAXssSNMAD2VeippY8xC
	 KzaCxzijl9Zdq0OV5i1Mxqrds0nC5E8ou9bSKB71AS02FuotkD0EHwwBl1Yx00zn9RnUn
	 4axof3EH+fA6dSHQbiAoqhdzElHgM2sf6fl9l3C5ysSsVfDEQUyeFfdgAuJVar1JtZElT
	 ulK0KoOe6WkK06rT5pRUF1ArE0d/ECLqIph9O+3XYrp87T1fUJ97mIrFlkhMdsjgTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3sRlMot;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3BF606A31F;
	Tue, 15 Dec 2026 17:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O3sRlMot
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F52B1F01564;
	Tue, 15 Dec 2026 17:27:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355641;
	bh=A/ODOspoKP/15PYx4fif5lFHfdrfpCg/XTLqZde0/4E=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=O3sRlMotq/zfFZXgjKOh1q5LzqfG6E7x3W6VYDRjyFxEFjQBeTxSVUYUeGVg9weGz
	 NQnNgScj7Nulh3mwKquMImtA79lejtOH9jKBq5j9UPA93SKUCYxQDGKwrIDjRIQbrj
	 uOI1Ut1Bvwg0Rc3K4vdSvlG7SITJqxpGfbo4+C3IVa7/2BCxsKlQ7K9+79JVooJBN+
	 ZVwtd6RzwIel0SN6JMM1XFoYit+HleoSm1KCwC/A6qimyNlXEto18XoyQHcVBc9d0t
	 sHOSP1xrMkdrSYUk3El/bLZJOnX6sdmHsOWV0dhQhcAjhWr3ZSCKJgkfDk49lfq/V5
	 BWDHYZNVSFO1A==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 191E1CE0B98; Tue, 15 Dec 2026 09:27:21 -0800 (PST)
Date: Tue, 15 Dec 2026 09:27:21 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
	peterz@infradead.org, ojeda@kernel.org,
	david.laight.linux@gmail.com, kernel-team@meta.com,
	Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org
Subject: Re: [PATCH v4 16/31] rcu: Make the Tiny RCU rcu_is_watching()
 __always_inline
Message-ID: <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-17-song@kernel.org>
 <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop>
 <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
 <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com>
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
In-Reply-To: <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com>

On Mon, Dec 14, 2026 at 04:44:34PM -0800, Song Liu wrote:
> On Mon, Dec 14, 2026 at 4:43 PM Song Liu <song@kernel.org> wrote:
> >
> > Hi Paul,
> >
> > On Tue, Dec 8, 2026 at 3:57 PM Paul E. McKenney <paulmck@kernel.org> wrote:
> > >
> > > On Tue, Dec 08, 2026 at 01:20:08PM -0800, Song Liu wrote:
> > > > ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
> > > > taken the recursion lock. The Tree RCU version is a notrace function,
> > > > but the Tiny RCU version is a plain inline function. An out-of-line copy
> > > > of it is untraced only because inline implies notrace.
> > > >
> > > > Make it __always_inline, which implies notrace. No functional change.
> > > >
> > > > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> > > > Cc: Frederic Weisbecker <frederic@kernel.org>
> > > > Cc: rcu@vger.kernel.org
> > > > Assisted-by: Claude:claude-opus-5
> > > > Signed-off-by: Song Liu <song@kernel.org>
> > >
> > > Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
> > >
> > > For both of these, I am guessing that you want to keep them with the
> > > other patches in the series.  However, if you would instead prefer that
> > > they go via RCU, just let us know.
> >
> > As discussed in [1], we prefer to land these changes via subsystem trees.
> > Could you please apply these two patches to RCU tree?
> 
> Forgot to add [1].
> 
> Thanks,
> Song
> 
> [1] https://lore.kernel.org/live-patching/20261214152708.56270e66@gandalf.local.home/

Just to make sure we are in sync, these two patches are to go via RCU,
correct?  If not, please point me in the right direction.

https://lore.kernel.org/all/20261208212023.2149318-13-song@kernel.org/
https://lore.kernel.org/all/20261208212023.2149318-17-song@kernel.org/

							Thanx, Paul
