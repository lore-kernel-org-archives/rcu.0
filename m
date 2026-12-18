Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604115;
	b=bFpHIhUgtfpX5QtQabrdFcUpkfp/1p5yfdmNY5ffPQjABFlKZbpbdc5vd/9CwLLkoWUh
	 znQ36rjOIU5l1cYL2skZJ3k4Z88SrPn8bH82SbqWLLdYzKIGb806AlEKrgVTFWdigE0QZ
	 LblsnmrhYtvErpLc0k4dhnWuNuHxW/76A1tf6JoVmcQweCAL4KHMwOVj1t6qgP4opB99K
	 a/MKBroDSonXkscg1mDj9hTANI5Frd7UAMnwmhg4JfsWhJhOUqBdjSn3aexGCAoAYlChH
	 rWI00+nFUCbps3v7bImKLp9ZdfCP/37/QhybIKacsu62+A/ZB5DuT3Ti6CtG4cLZ1jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604115;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
	b=h4p9cv9b5u9lP9IbTs6/Gm73mDS+3fxyRrV8JXH8M/PCgerzvOrUw5O/cGQzb8hYULGR
	 avqBMLZisXVbpB9TuvCvEZK7K7Pz91NPNcF9KfKkZu930UVt8fmUHHsCXaDiO1aIfbzHn
	 7606yL0/JDoVv0fblfIlv99u6VJaSdE7HzEcFUE/KfO+eTLrc6lRwAMN0iy4wg19CYb9l
	 2o9bQw+LP6bGwTJuQgt5nWlVjonqIpakIMP5dVIwnuJJs8J/ZYQclvg0HtYNOQvjeNACf
	 iCTkd0g4CtOofVO59jEXpGxgN5/lPg4RK0dA+y/PhC5Kf5zf3iQ+x/XD6l/txZgqK2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P9oVMFBn;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I8YOkTix;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB58606A336
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 14:28:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BB58606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P9oVMFBn;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=I8YOkTix
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797604114;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
	b=P9oVMFBnyn+wJnPEajwygINWQTl8x9BZ4A403HfbVx9J6qiDr09iV9bEyAbCei2dQN8chy
	qXpN0ExEiv1LsmH3B0LaBn5Na3S/ja2Q2BIAIJEBrFdxSz6KzyZ/WTiSq53Kk8AyguI8oe
	EDwOuic2SSPw56b1KZv8NCqE3ROym2I=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-v56qkK1cNhamnPNYEhHQ0g-1; Fri, 18 Dec 2026 14:28:32 +0000
X-MC-Unique: v56qkK1cNhamnPNYEhHQ0g-1
X-Mimecast-MFC-AGG-ID: v56qkK1cNhamnPNYEhHQ0g_1797604111
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so18081585e9.0
        for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 06:28:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797604111; x=1798208911; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
        b=I8YOkTixqKgq2+kSBCLysASN9DRxbaAMAvSECI2ccL5edRGbDtGo7yQJbTrOxlufEv
         xzPXwFhjbX6YG8ob+f2zhsrzfeSkm67Ep3Tgl6oGT1si6uK3dfQzpD5sZGSwYtGc/Pdl
         ZnJwHNRs539sRGBFBtePkMfakU/daPoUgTwzhVIBLABMx6bsNKCYCj2JN6HuXSDyMyO3
         BZnfqboGDxRDyO8muEuYg4px05DDxEJNVNhQgQOnKCw3RqgrHI2FkHTO4fLvyW7+8pKR
         M4x4suZvZidFz3QFPyHZDqaGUXrB5lAfXr5ow2vgPvwsfGd+gMCp7mCsRd+gQux7K1qL
         VAUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604111; x=1798208911;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2/Uvo052Ghm9aSbGHv71ODS4h97BdWd2sbt3AMJagH0=;
        b=odPoUNJ3P9NJWYBQFO2Cer7KX2XcIbqrea0L63+qjCgg3rKYCI1sr5fDxSUWvnCfxg
         KzIYpbWcOsi08dWneo8D3p++PhlvpQt60wlaaaed5qgEEzxpwRKvNS/9ckJzTZl6uHVg
         xBDUPvsdQKB45vjHW1aIslLSvU79wg8/QGRXGy2cZ0Mnye2JdhfL4LIeO9d6p7yPVjlu
         MyOwH2rGn8dyoLAVpT2rnYvHDC4YZzv2bfWaCDadQxbwaVt9V1G25VrpzJiwYz7jx4l5
         qtLiEGfNm7LJqSQdoa67Yclj4PgRXuxGvZSwaiJp+wCf/MEFGvz8GH1AMYJUrFItmavo
         ti7g==
X-Forwarded-Encrypted: i=1; AL+hErGvOFlrS793XVIOMQXD6LCRclkskf2JigTp5G5BVEDCVnThKmRaHbZ5B9mOhhR7Pc1z4rM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRJBv++/x5XPeEIw3v9pdUiuiBFssqG+qQYn/tkHojBSKulxdS
	5jwp9cG0umIB1Xb5YJ9Ggxo3XrYctHvgJTfutxHHegQqTky6H7FIZpWLHN6ScPag4uEU3gfiazw
	92B9wx735+zJ8vKJTSH0LXZ3E4l4wNjUJBDNOS8oA4Pi7C0lSWmXxyQ==
X-Gm-Gg: AZFdTZc8zaYmLcFK4uIJkqpcnQk5xhnJS1eQvRDT+u4ZFFEkOpvLtyUY3F8odLL9GwH
	6Pp4AfkT2GXCZjjdVhwMld+Af9OUNaEMf5qYjasQMcWY5Z+UgKVrSq7m0spvZKlmNXgX7ovlcXO
	X1drjRRoSPwMU9hacdFC7WyTxYBKORNSSGH52v/wnK5Yxt7d/uNRkNCkFRywzJbzpZlzcT0BQHF
	raHmi1Kes67tK5qPN8rtExUVzUDzV2WCeAPsfmkAUv4/GYzLV99O2sYIfDYcQH58DAg5mmCOqGe
	5ovEGBsOoKWwrc4WLkzA8gHWg0o3nYWfLLutcv0siYwifTF/yb6NaS5GwpbeNyxa9lV+ZELshUg
	MwHtHy3fRq7MYfrm11LZbQgdUsebeO2FXYK7/DF6cx8fhENgcgy9kUAEs1KUgD4k0SF3y0haBkA
	44jIzj0aJAizg4QA==
X-Received: by 2002:a05:600c:37c9:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bd9e0de91bmr83617155e9.28.1797604111325;
        Fri, 18 Dec 2026 06:28:31 -0800 (PST)
X-Received: by 2002:a05:600c:37c9:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bd9e0de91bmr83615355e9.28.1797604109893;
        Fri, 18 Dec 2026 06:28:29 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm19249253f8f.43.2026.12.18.06.28.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:28:28 -0800 (PST)
Date: Fri, 18 Dec 2026 15:28:26 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Matteo Martelli <matteo.martelli@codethink.co.uk>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v8 1/6] sched: Mark RT_GROUP_SCHED broken
Message-ID: <ayVDCmjSHEyViP3M@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de>
 <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb>
 <bca333612357088af0bbb46c53cbd9af@codethink.co.uk>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bca333612357088af0bbb46c53cbd9af@codethink.co.uk>

On 18/12/26 15:20, Matteo Martelli wrote:
> 
> On Fri, 18 Dec 2026 13:34:45 +0100, Juri Lelli <juri.lelli@redhat.com> wrote:
> > Hello,
> > 
> > On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> > 
> > ...
> > 
> > >  The default values for sched_rt_period_us (1000000 or 1s) and
> > > -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> > > +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
> > >  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
> > >  real-time tasks will not lock up the machine but leave a little time to recover
> > >  it.  By setting runtime to -1 you'd get the old behaviour back.
> > 
> > Read on its own, this now says SCHED_OTHER gets nothing and nothing
> > protects it from run-away RT tasks, which isn't the case. The fair
> > server is set up per-rq whatever RT_GROUP_SCHED is, so fair tasks still
> > get their 5% (50ms/1s by default) also with RT_GROUP_SCHED enabled, in
> > root and child groups alike. So I believe I agree with Matteo's v7
> > comment. can't we say something like the following?
> > 
> >   The default values for sched_rt_period_us (1000000 or 1s) and
> >   sched_rt_runtime_us (1000000 or 1s) don't throttle RT tasks at the
> >   group level. Starvation of SCHED_OTHER tasks is prevented by the fair
> >   server, which reserves 5% of each CPU for them by default, see
> >   Documentation/scheduler/sched-deadline.rst.
> 
> +1 on this. It would also make sense with the rest of the sentence: "These
> defaults were chosen so that a run-away real-time tasks will not lock up the
> machine but leave a little time to recover it."
> 
> Otherwise that should probably be removed.

I'd remove it. It explained the old 950000 default; now the time to
recover comes from the fair server, not from these defaults.

> While at it, it might be better to clarify this too:
> "By setting runtime to -1 you'd get the old behaviour back."
> 
> It's not very clear what's the "old" behaviour at this point, maybe it'd just be
> better to say that -1 disables the throttling behaviour? If that's the case.

It is, plus SCHED_DEADLINE admission control, which shares the knob.
Something like:

  Setting sched_rt_runtime_us to -1 disables RT group throttling and
  SCHED_DEADLINE admission control. The fair server is not affected.

Thanks,
Juri
