Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361143;
	b=CcmrXNq1UEhyIFOfCnF1vNcJVdZ0nLga052xYm9DM13TO0Sg9MpqKK0CvjIuJ8aWpmXV
	 c+gE7B+6hl2c/PhTigWXOeZNgz3Tn8CmE57aStX2w/TytMRySYJO25vtv6POEP7BZVtmd
	 D07jC0ut4HKs3W7XdecmfNukHRFRTMb6t0ucuoq6mo+VYHQ8/C53013kXtnkjtc49SZoi
	 B/0LtGpWWhpkP3L3TJ936RFaF01Tdd/ozfptq5gUCytMqlTjLEP4BxzVZO+PHro6IW+eJ
	 Ra8GuTNTUy9nHZDv6n/RBn1O9YD+qO6zVJ0emqI153v590xWptvWSNIc0jVB+0eUoig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361143;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=W2BjayVUqznk5B2XfxGSUoDofe/Zi8w8XNw8J4C6kA4=;
	b=rYuziZtIHhLdWDvKrdDgoQCcPmIB5jT/51Fwn6KEXUBVI7sxV7LaNNAtf4CnZMJh/bUj
	 4toIZt4XNnRZ1pI6azU4CJ6A7zgYnGizNEx/mbAFLJHFrjqoeYbubKD4D2z1pFUyYR7fT
	 mBsuHMXXBFCvG4oBjf19D/PYYNosPT8YTHOdTwZNunrBZLlAYO/ASi0dBG1UtJOURYu6D
	 bqlAca3fW2j3Dq1WnpT66GwQgSVZ1ADURGh4RACNpS59X/lAIcbiOmveb7eJEmO6sKfOA
	 M1Bl+1gndeqYyZKoTJ73CFkEApF4WfBYRpBQ/WU8NEBXQcachemBVtq/KA6QKupZs6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFlCJbAg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7AC606A31D;
	Tue, 15 Dec 2026 18:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFlCJbAg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520F41F00936;
	Tue, 15 Dec 2026 18:59:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361143;
	bh=W2BjayVUqznk5B2XfxGSUoDofe/Zi8w8XNw8J4C6kA4=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=ZFlCJbAg6jCrjN+WKnFw/quT0VigpcGF1/H+GSl1ArdcGeXyC+uO56iT4jyOb8b3D
	 jPXvYHBpzDYocCvOp6VWxaawsSGAuqb1h1O3/d6u93h7B7bqts0Gdjzl9lE1kntD14
	 DcExRSS3NiAZxzNc07MPkFJYg4XCsPpR82Bklc6zI4zIGWcptvsRXgIstbFdBwFRvj
	 t0nqTTSbkd9rYrUuv+Wna2VpgXlKhRenU0+GRWpO0xd4B9dLRgK5YPwKk2bVY1NJ40
	 AncdrACTcs+lZ4hjSfus/ZbhOcX87nxm9UFog/kuciM94aVZMpEtDZnnX8msZ2LkvC
	 Qm4zLcH3iA7Xw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id F2B40CE0C3B; Tue, 15 Dec 2026 10:59:02 -0800 (PST)
Date: Tue, 15 Dec 2026 10:59:02 -0800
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
Message-ID: <4b104298-2f63-42a3-8231-b982b0e36b60@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-17-song@kernel.org>
 <af934a96-156f-4d6e-9a4e-44e79d4af21c@paulmck-laptop>
 <CAPhsuW62u8YpFYpmd0oKoua911i2853YS0G=ocdFkp=BXDrYig@mail.gmail.com>
 <CAPhsuW5QUCO=+yxdEgKW56Bz81TyxP9hrL7kGidnY5RXgLQ5=g@mail.gmail.com>
 <3b87cdba-5f41-48f1-b8d7-a9825026979c@paulmck-laptop>
 <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>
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
In-Reply-To: <CAPhsuW5TVhuOSme0f+wbfoJPj0y3GdB_RgtMHpu38r_q7_aozw@mail.gmail.com>

On Tue, Dec 15, 2026 at 09:54:53AM -0800, Song Liu wrote:
> Hi Paul,
> 
> On Tue, Dec 15, 2026 at 9:27 AM Paul E. McKenney <paulmck@kernel.org> wrote:
> >
> [...]
> > >
> > > [1] https://lore.kernel.org/live-patching/20261214152708.56270e66@gandalf.local.home/
> >
> > Just to make sure we are in sync, these two patches are to go via RCU,
> > correct?  If not, please point me in the right direction.
> >
> > https://lore.kernel.org/all/20261208212023.2149318-13-song@kernel.org/
> > https://lore.kernel.org/all/20261208212023.2149318-17-song@kernel.org/
> 
> Yes, these patches should go via RCU.

Thank you for the confirmation.  I have pulled them into my local -rcu
tree for testing.  If that goes well, I will reassert my RB and let Joel
and/or Boqun take things from there.

							Thanx, Paul
