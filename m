Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796777027;
	b=w3eHkZAohCHidJ+Ddg4RuSpystgsIGn8dtbYPGUSgNtcy3kfRpwx/BhzbaVnfF0ZdshV
	 ydHgWc6ICASr8eCuR48aZSzoNsB2VD97Jddnb/F1d2l7TEE1ePHefMOrW5AyAfrMh8sy0
	 lSb8HdUNrKIc20gotZap2xuY02jeruL8QbZadbpHBg8/2ReLf5Vm4PhuXlGTjrzleYpbR
	 VKihgKagP/Zyl6fV+lVoN/IgUveIiRStvbHDLe87TK8XCgaJx1VUVfHj5GPWodKNCyPBo
	 35tRLy/gxa5dSWktBWF1/qq3QtcqZ1gQKoPVmvUEDNzx1CDhrbMSEudKBAZrBlaTB1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796777027;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+Jvw5D372ZjcStk+8ZHWQPhjovla20ollDD//u9agVk=;
	b=E4duilQF+yr0jOvRYQwMHpA6wDA8/ln9g0CZJW50YgZp2ZcaErU/80N7a3tBtVJvWm6j
	 1Txp0Oz2bMN3G56WvBKOjbizpYgZ/gqO7ViL3uSzsObpCQ82Ow88f9ZoA7mOzwOCUFysl
	 5uYbb766VX7ZMuKeCitCRqTqi6HfTvcaoSlBmeZ2QiIWCkyGJDCbaeN2cccbFDEBQYF25
	 i2XGwie42QSTLwmOvLJ84Bmlhn4qHje0ELCADAPa83nQ+o6syVl1WXJEO3Zet4YUT2Jbq
	 IM+FTR2QCAe34ladTsZ8+PkMP6ZOC27EBiFDQ/T61eDJyGCZal1tTeWlUTIrBJ28rnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2XJUhG1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF307606A31D;
	Wed,  9 Dec 2026 00:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R2XJUhG1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2631F0092B;
	Wed,  9 Dec 2026 00:43:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796777027;
	bh=+Jvw5D372ZjcStk+8ZHWQPhjovla20ollDD//u9agVk=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=R2XJUhG1K0K9w12IRDh3bKoRyS8frgdlC6Kqy2j82VkYTagxbI5ay1OHYA2TaRGUZ
	 CbwRikg5eV5pwPZjjQZhB3xT8/7LV5IDNqS3p17lze9OfsIue5+8Ktv871oNNPXiqK
	 nX0/P+84LhjaV03p6Omjzsmv8YMoBSndoPc5bhOXQpxHfU9nd3RY6aNzUXoKBhrS8M
	 4igdQ4m7vM+vWHt/2ULKt0CX7JqxNi+D9piWECYcBSoKvstJQpopSRR9acLpGAiX3F
	 HVrFTZNK7R5ONi0mN+WH5j+CByumhE7W0iN67XMZjQPa2NQGJmlfu2/NYpbdVrfMTB
	 ge8dAQtKhZo+Q==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 14FE9CE0503; Tue,  8 Dec 2026 16:43:47 -0800 (PST)
Date: Tue, 8 Dec 2026 16:43:47 -0800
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
Message-ID: <9667be50-a523-486b-bc77-b053d8dd6d80@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-12-kunwu.chan@gmail.com>
 <74127970-f09f-4ec1-928c-299191ebc56a@paulmck-laptop>
 <CAN_Opa9=PsAZ0Di5DtJKFsGZieD-H05FdPGwuNmWSqi40NsvkQ@mail.gmail.com>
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
In-Reply-To: <CAN_Opa9=PsAZ0Di5DtJKFsGZieD-H05FdPGwuNmWSqi40NsvkQ@mail.gmail.com>

On Tue, Dec 08, 2026 at 03:20:40PM +0800, KunWu Chan wrote:
> On Tue, Dec 8, 2026 at 2:55 AM Paul E. McKenney <paulmck@kernel.org> wrote:
> >
> > On Wed, Dec 02, 2026 at 12:18:09AM +0800, Kunwu Chan wrote:
> > > The writer normally delays and publishes a new object between
> > > expedited waits. Allow multiple waits per iteration, defaulting to
> > > one. Advance the retired-object pipeline after every wait.
> >
> > This looks like it does what it says, but the commit log doesn't tell
> > use *why* it is doing what it says.  My guess it that you are looking
> > to get better test coverage on your new SRCU fastpath, but the commit
> > log should explicitly state this.  Especially if my guess is wrong!  ;-)
> >
> > Even if my guess is correct, I am missing how this completely tests
> > the interactions between the grace periods and the readers, given that
> > the readers get the benefit of more than one grace period, which makes
> > it less likely that a too-short-grace-period bug in the new fastpath
> > would be detected.
> >
> > Or am I missing something subtle here?
> >
> 
> I had the idle SRCU fastpath in mind. You're right about the extra
> waits. After the first wait returns, the writer advances the object it
> just retired, so a reader still holding it can see its pipe count reach
> 2. The extra waits don't retire another object.
> 
> If we keep one object replacement per burst, I'd use the following
> commit log in v2.
> 
>     Exercise the idle SRCU expedited fastpath with back-to-back waits
>     from the same torture writer. Add gp_exp_burst so the writer can
>     issue these waits without the usual delay and object replacement
>     between calls. Keep the default at one wait per iteration.
> 
>     Advance the retired-object pipeline after each wait. The current
>     object's pipe count stays at zero throughout the burst. If an extra
>     wait returns too early for a reader already holding that object,
>     the reader can exit during a later wait without the pipe-count
>     check detecting the short GP.
> 
> Would you prefer that I publish a new object before each wait in the
> burst and skip only the usual writer delays? That would give each wait
> a freshly retired object for readers to check.

Or randomly choose the burst size, ranging from zero to the specified
size, which would permit one run to test both extremes.

							Thanx, Paul

> Thanks,
> Kunwu
> 
> >                                                         Thanx, Paul
> >
> > > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > ---
> > >  Documentation/admin-guide/kernel-parameters.txt |  5 +++++
> > >  kernel/rcu/rcutorture.c                         | 14 ++++++++++----
> > >  2 files changed, 15 insertions(+), 4 deletions(-)
> > >
> > > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> > > index a49523c52c75..b30a473a35a6 100644
> > > --- a/Documentation/admin-guide/kernel-parameters.txt
> > > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > > @@ -6148,6 +6148,11 @@ Kernel parameters
> > >       rcutorture.gp_exp= [KNL]
> > >                       Use expedited update-side primitives, if available.
> > >
> > > +     rcutorture.gp_exp_burst= [KNL]
> > > +                     Number of consecutive synchronous expedited waits
> > > +                     per writer iteration.  Defaults to one; values below
> > > +                     one also perform one update.
> > > +
> > >       rcutorture.gp_normal= [KNL]
> > >                       Use normal (non-expedited) asynchronous
> > >                       update-side primitives, if available.
> > > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > > index 3b01c2e5bb5a..8905abe8725e 100644
> > > --- a/kernel/rcu/rcutorture.c
> > > +++ b/kernel/rcu/rcutorture.c
> > > @@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / HZ,
> > >  torture_param(int, gp_cond_wi_exp, 128,
> > >                  "Wait interval for expedited conditional grace periods, us (default 128 us)");
> > >  torture_param(bool, gp_exp, false, "Use expedited GP wait primitives");
> > > +torture_param(int, gp_exp_burst, 1, "Number of consecutive expedited waits (minimum 1)");
> > >  torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP wait primitives");
> > >  torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
> > >  torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait primitives");
> > > @@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
> > >                               break;
> > >                       case RTWS_EXP_SYNC:
> > >                               rcu_torture_writer_state = RTWS_EXP_SYNC;
> > > +                             /* Retire the old object even at shutdown. */
> > >                               do_rtws_sync(&rand, cur_ops->exp_sync);
> > >                               rcu_torture_pipe_update(old_rp);
> > > +                             for (i = 1; i < gp_exp_burst && !torture_must_stop(); i++) {
> > > +                                     cond_resched();
> > > +                                     do_rtws_sync(&rand, cur_ops->exp_sync);
> > > +                                     rcu_torture_pipe_update(NULL);
> > > +                             }
> > >                               break;
> > >                       case RTWS_COND_GET:
> > >                               rcu_torture_writer_state = RTWS_COND_GET;
> > > @@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
> > >  static void
> > >  rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
> > >  {
> > > -     pr_alert("%s" TORTURE_FLAG
> > > -              "--- %s: nreaders=%d nwriters=%d nfakewriters=%d "
> > > +     pr_alert("%s%s--- %s: nreaders=%d nwriters=%d nfakewriters=%d gp_exp_burst=%d "
> > >                "stat_interval=%d verbose=%d test_no_idle_hz=%d "
> > >                "shuffle_interval=%d stutter=%d irqreader=%d "
> > >                "fqs_duration=%d fqs_holdoff=%d fqs_stutter=%d "
> > > @@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const char *tag)
> > >                "nocbs_nthreads=%d nocbs_toggle=%d "
> > >                "test_nmis=%d nmi_calls=%d "
> > >                "preempt_duration=%d preempt_interval=%d n_up_down=%d\n",
> > > -              torture_type, tag, nrealreaders, nwriters, nrealfakewriters,
> > > -              stat_interval, verbose, test_no_idle_hz, shuffle_interval,
> > > +              torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters, nrealfakewriters,
> > > +              gp_exp_burst, stat_interval, verbose, test_no_idle_hz, shuffle_interval,
> > >                stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutter,
> > >                test_boost, cur_ops->can_boost,
> > >                test_boost_interval, test_boost_duration, test_boost_holdoff, shutdown_secs,
> > > --
> > > 2.43.0
> > >
> 
