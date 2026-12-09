Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838686;
	b=hYcu4nBe9qSKMrlZqlvS35up55rM8J9lDelgP7W0FtHSwasKHUzWT5okOu8bFutwyIBf
	 jURFwhU3lAol9Uhhw5ybtyLnZp2QNmP8mbzNw9JnKR6J6TNsS4zqU/rQRVRnKpjkbqIwp
	 7t+Xd4A1bueUDNZUOEE+5etov566EJDli+xhWCSio/YXijEA/DQts+HkrBdjws5hLyMuL
	 YpEDAhL/CudLOQ+TZznqhpEzuFDz+5Uh2rbD8GfkoicENwTZvKRX5jzW6ckzR3mqV1fs/
	 aVWbStngV0soTphGZgdZ0D2CYaD6SekqA8J45SQp/ABs20T2gjLkFxCN6Z+ixbQQaqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838686;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Mp4+kOI334UYxSjgPwu+tXLXlNgKlnBZ/0s6UDhLT0E=;
	b=Y8Ii3WWnCVELkDgyNpogMtUo5cTeByPevp1HX2UTatgp3xSx4QwpYb9DRzblLauDU/W/
	 ZBARGWxkS2YdV+ZbJdmIR9nN6SLbA+Sg7yUgNQ5L7XypQAyp8+V6xjWRejMhCN1z0XRR+
	 6uS1+UtsDL1WDbUW7OAAq1K0mGSol4hqO+TJqj8zANUJ3GwllZ1K8Ie8tbFT5yVY/9ilC
	 y8gvXkMpWXbjIsre43IMhhy7brzmN4LBKxacNAF8a97gpxGtlWvVlYMxqh/lEfGDC6DhR
	 BhxIJ7inP6xDn9P43AdVuXnvAGi1dmMiVHcqSNEJr3vRzEUoxNGb5EYt8qx92MOh5NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j7Wkx/zo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B946606A31A;
	Wed,  9 Dec 2026 17:51:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7Wkx/zo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 317141F0092B;
	Wed,  9 Dec 2026 17:51:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796838686;
	bh=Mp4+kOI334UYxSjgPwu+tXLXlNgKlnBZ/0s6UDhLT0E=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=j7Wkx/zoFnsuUjHi2FNO+joHT3u756RG45nf39JJHNHtkaK3ordZ19ySc6jZN/1jv
	 aOn00dnu/PRKFbfl/wCx+srzUwxd1in49jeze1l7FW3I+rHO3r0ORThJbHGmqMtQlu
	 hgBfHTY/1ECyEn0MxCjFbXIMu1/nDmJ2Fr141VrVYxvIzkm8u5/A1Lck1EsFowsJaa
	 Te5LasNE4TyrU0TGdlGsvzB7kM5KgEp0UiSWmyJNFjY28ZHqrqmnr2D33jq6+zYyux
	 b4JPCWWnT5fPAws9avRPW+u9vCqn9tvC6T3cXFTa2By5WtubN9C1xXaxsKQJp86d3R
	 BONLVUX9OcSiw==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id E1950CE054B; Wed,  9 Dec 2026 09:51:25 -0800 (PST)
Date: Wed, 9 Dec 2026 09:51:25 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: KunWu Chan <kunwu.chan@gmail.com>
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com,
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org,
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org,
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org,
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org,
	shuah@kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 11/17] rcutorture: Add consecutive expedited waits per
 writer iteration
Message-ID: <64380e5e-653a-4312-bbbd-4fa06117ee92@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-12-kunwu.chan@gmail.com>
 <74127970-f09f-4ec1-928c-299191ebc56a@paulmck-laptop>
 <CAN_Opa9=PsAZ0Di5DtJKFsGZieD-H05FdPGwuNmWSqi40NsvkQ@mail.gmail.com>
 <9667be50-a523-486b-bc77-b053d8dd6d80@paulmck-laptop>
 <CAN_Opa-MesChhfoDQRXXodkoQf+aHgCZiAtjNPAPAgFBYfi3jg@mail.gmail.com>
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
In-Reply-To: <CAN_Opa-MesChhfoDQRXXodkoQf+aHgCZiAtjNPAPAgFBYfi3jg@mail.gmail.com>

On Wed, Dec 09, 2026 at 05:39:00PM +0800, KunWu Chan wrote:
> On Wed, Dec 9, 2026 at 8:43 AM Paul E. McKenney <paulmck@kernel.org> wrote:
> >
> > On Tue, Dec 08, 2026 at 03:20:40PM +0800, KunWu Chan wrote:
> > > On Tue, Dec 8, 2026 at 2:55 AM Paul E. McKenney <paulmck@kernel.org> wrote:
> > > >
> > > > On Wed, Dec 02, 2026 at 12:18:09AM +0800, Kunwu Chan wrote:
> > > > > The writer normally delays and publishes a new object between
> > > > > expedited waits. Allow multiple waits per iteration, defaulting to
> > > > > one. Advance the retired-object pipeline after every wait.
> > > >
> > > > This looks like it does what it says, but the commit log doesn't tell
> > > > use *why* it is doing what it says.  My guess it that you are looking
> > > > to get better test coverage on your new SRCU fastpath, but the commit
> > > > log should explicitly state this.  Especially if my guess is wrong!  ;-)
> > > >
> > > > Even if my guess is correct, I am missing how this completely tests
> > > > the interactions between the grace periods and the readers, given that
> > > > the readers get the benefit of more than one grace period, which makes
> > > > it less likely that a too-short-grace-period bug in the new fastpath
> > > > would be detected.
> > > >
> > > > Or am I missing something subtle here?
> > > >
> > >
> > > I had the idle SRCU fastpath in mind. You're right about the extra
> > > waits. After the first wait returns, the writer advances the object it
> > > just retired, so a reader still holding it can see its pipe count reach
> > > 2. The extra waits don't retire another object.
> > >
> > > If we keep one object replacement per burst, I'd use the following
> > > commit log in v2.
> > >
> > >     Exercise the idle SRCU expedited fastpath with back-to-back waits
> > >     from the same torture writer. Add gp_exp_burst so the writer can
> > >     issue these waits without the usual delay and object replacement
> > >     between calls. Keep the default at one wait per iteration.
> > >
> > >     Advance the retired-object pipeline after each wait. The current
> > >     object's pipe count stays at zero throughout the burst. If an extra
> > >     wait returns too early for a reader already holding that object,
> > >     the reader can exit during a later wait without the pipe-count
> > >     check detecting the short GP.
> > >
> > > Would you prefer that I publish a new object before each wait in the
> > > burst and skip only the usual writer delays? That would give each wait
> > > a freshly retired object for readers to check.
> >
> > Or randomly choose the burst size, ranging from zero to the specified
> > size, which would permit one run to test both extremes.
> 
> I went with that for v2. The writer still does the first wait before
> adding the old object to the retirement pipeline. I kept gp_exp_burst
> as the cap on the total, so with gp_exp_burst=64 the writer randomly
> picks 0 to 63 extra waits.
> 
> In one SMALL KVM run with that setting, 133 iterations did just one
> wait and 140 did all 64.

Sounds good, thank you!

							Thanx, Paul

> Thanks,
> Kunwu
> 
> >
> >                                                         Thanx, Paul
> >
> > > Thanks,
> > > Kunwu
> > >
> > > >                                                         Thanx, Paul
> > > >
> > > > > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > > > ---
> > > > >  Documentation/admin-guide/kernel-parameters.txt |  5 +++++
> > > > >  kernel/rcu/rcutorture.c                         | 14 ++++++++++----
> > > > >  2 files changed, 15 insertions(+), 4 deletions(-)
> > > > >
> > > > > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> > > > > index a49523c52c75..b30a473a35a6 100644
> > > > > --- a/Documentation/admin-guide/kernel-parameters.txt
> > > > > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > > > > @@ -6148,6 +6148,11 @@ Kernel parameters
> > > > >       rcutorture.gp_exp= [KNL]
> > > > >                       Use expedited update-side primitives, if available.
> > > > >
> > > > > +     rcutorture.gp_exp_burst= [KNL]
> > > > > +                     Number of consecutive synchronous expedited waits
> > > > > +                     per writer iteration.  Defaults to one; values below
> > > > > +                     one also perform one update.
> > > > > +
> > > > >       rcutorture.gp_normal= [KNL]
> > > > >                       Use normal (non-expedited) asynchronous
> > > > >                       update-side primitives, if available.
> > > > > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > > > > index 3b01c2e5bb5a..8905abe8725e 100644
> > > > > --- a/kernel/rcu/rcutorture.c
> > > > > +++ b/kernel/rcu/rcutorture.c
> > > > > @@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / HZ,
> > > > >  torture_param(int, gp_cond_wi_exp, 128,
> > > > >                  "Wait interval for expedited conditional grace periods, us (default 128 us)");
> > > > >  torture_param(bool, gp_exp, false, "Use expedited GP wait primitives");
> > > > > +torture_param(int, gp_exp_burst, 1, "Number of consecutive expedited waits (minimum 1)");
> > > > >  torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP wait primitives");
> > > > >  torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
> > > > >  torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait primitives");
> > > > > @@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
> > > > >                               break;
> > > > >                       case RTWS_EXP_SYNC:
> > > > >                               rcu_torture_writer_state = RTWS_EXP_SYNC;
> > > > > +                             /* Retire the old object even at shutdown. */
> > > > >                               do_rtws_sync(&rand, cur_ops->exp_sync);
> > > > >                               rcu_torture_pipe_update(old_rp);
> > > > > +                             for (i = 1; i < gp_exp_burst && !torture_must_stop(); i++) {
> > > > > +                                     cond_resched();
> > > > > +                                     do_rtws_sync(&rand, cur_ops->exp_sync);
> > > > > +                                     rcu_torture_pipe_update(NULL);
> > > > > +                             }
> > > > >                               break;
> > > > >                       case RTWS_COND_GET:
> > > > >                               rcu_torture_writer_state = RTWS_COND_GET;
> > > > > @@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
> > > > >  static void
> > > > >  rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
> > > > >  {
> > > > > -     pr_alert("%s" TORTURE_FLAG
> > > > > -              "--- %s: nreaders=%d nwriters=%d nfakewriters=%d "
> > > > > +     pr_alert("%s%s--- %s: nreaders=%d nwriters=%d nfakewriters=%d gp_exp_burst=%d "
> > > > >                "stat_interval=%d verbose=%d test_no_idle_hz=%d "
> > > > >                "shuffle_interval=%d stutter=%d irqreader=%d "
> > > > >                "fqs_duration=%d fqs_holdoff=%d fqs_stutter=%d "
> > > > > @@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
> > > > >                "nocbs_nthreads=%d nocbs_toggle=%d "
> > > > >                "test_nmis=%d nmi_calls=%d "
> > > > >                "preempt_duration=%d preempt_interval=%d n_up_down=%d\n",
> > > > > -              torture_type, tag, nrealreaders, nwriters, nrealfakewriters,
> > > > > -              stat_interval, verbose, test_no_idle_hz, shuffle_interval,
> > > > > +              torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters, nrealfakewriters,
> > > > > +              gp_exp_burst, stat_interval, verbose, test_no_idle_hz, shuffle_interval,
> > > > >                stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutter,
> > > > >                test_boost, cur_ops->can_boost,
> > > > >                test_boost_interval, test_boost_duration, test_boost_holdoff, shutdown_secs,
> > > > > --
> > > > > 2.43.0
> > > > >
> > >
