Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796714455;
	b=K3BswFat6pGT37R22dgYn2BVa/o4mqQyIoK+SyjsPT/cjBCPyids6JtsJ8iDsQHXrmPy
	 +9GVnGIpT52m/iL85uYj0/CD2GnZM4+RLIHx3Vk3TTAhDCVKrU2zetOlw51aG1pPFOb+p
	 FMK9OcDnvsAPeZR5nyTht3LNJgIpIRoy5U/PG0NhWxUf4XCnTmy/5TpvqS3A6vf4rCRsg
	 9hHvsokBSqREUSXrErv78ZKyYvik65ylH/KWNmOfVbu9moTqul5ns24H98dBEOOQOoU7w
	 QSIQ1Yg3JzJcHAJEuKd3Sj5Ycb+2nr6S6JBW/jfqwiF4Wv9CYX79+iowkmd4CM8Xx9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
	b=l9aFLaZ/iBlLu9pPk2oqK4Vax8ZvvtZLVDJmDJZ5kafA6iaYjXhYWzF4gqmTj+GAvdo8
	 trPM76DZjzIkrhO0INhGXc21xtCd51da6UyBlzwmLWml7A/mGJUVu6nMggngWIOOF74wk
	 XQbV5vrtMmckY3nkPkr6NRZjpL24CpzbxUN/1YjckRUZT19yOgtR+4cVnRDsapnKon/V9
	 sNeam6p2wJnrxuyYJAhrYhTXiy1PiDy5B2bcTDBbH/ux9onp7JTp3ok8KP0Bw8PniFhev
	 cEe3PQnALWguZiyDBGbaM/rDSy/n/9hXKdc5YbL6DjyQglJBcXvagtMJsIwfmLwG6IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeZqTfQj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61781606A32D
	for <rcu@vger.kernel.org>; Tue,  8 Dec 2026 07:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61781606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeZqTfQj
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc08ef4666so2292675e9.0
        for <rcu@vger.kernel.org>; Mon, 07 Dec 2026 23:20:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796714453; cv=none;
        d=google.com; s=arc-20260327;
        b=Nr46ffsytc3GilEbvQmJIiXWQhTknIgj5ypLq1U0XKpPbe1KdFaNt/1rNHVXmZOvCl
         xvij8/rYTwgyVYdw12Ds9dPu5U4PVImDM6KLTn7UyEsAPlcAT6Uy9Em+FT6OV1o7K0mK
         QHN313DS33TjGrPDE3oNES1acD3dXur+xnEoy/5JQTQCnRKomPFbyTcesy6MagrraukN
         0nCiM7jUOliPHWGBwufuS9rgEbtYge7KFdFGaZZVUsh6M4/U6tcbvaPOsApFANbKeULO
         7MHRM+VH3oVWhULMIEPEjCIWOAtR3OYsswyEgtak+YdlNGcAKTi29DgRq2hlPqvGZnov
         aijw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
        fh=wB3XFr+xEagbeDlNhYLWxKwELtqo1Ndj/zj3LcPiL+Y=;
        b=TWugOjYA0bQuhhLu8QPHgFdUOLX/ib5CritqF47ndSL8Cth/l/CHz/G2vWXsvdZdkM
         x9s2Dg6LVnIoOPrOT9NHV9qQYZYH5PND4XcrUlPOycj4JRsaVqVmGWH1ihAE2pvat8CK
         cj1mJQcXN9eV/TdAwoECHj7wEDelq8JUSH1zMHqrx6tCio3J+q4rdhIeXLBJDquS+dxy
         Simro/uF2hlj4PPPtEmus1JKiS5xCVKJWIeE9SbqhXH7NBr6zaeSu640KMgQZAq+UAkQ
         rSpGr3rh1cRlHPHKCaxXjmkdPxtiWoYFoO+Xd0GiexKn1i8pjyllgY9+ivx2JXTnOE85
         kMIg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796714453; x=1797319253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
        b=eeZqTfQj9hzQfwX6wXgbeJWLhuMUbvSkhQjq3WpFSxtFSvLrcKUPBFmvf8EDnrqR5d
         3fE9h3+MSHVgAgjtMbaL8Mzvd75P/QcU7owcw8XJyCmx/kKLlzDQLRhWiQGLq6hiVZuk
         7B+VsDacf/r3qH1Y6ih6rbbsw3tII/c+zCgZi/jW1jldrs00jtuqY7dYmGFFHCYGbd5P
         frd9kx1O+q1kSCYTa+uYi5TBh5y3y7dOPq99EKrBl/1UK1P5FqzSFonNNeFXB6rkZgu3
         d+qIOi33ykKklbF0UQf7UnvRvSwMZi0bizFwunO0zxujUa4ntXHVErQuFuSg60zkWDzf
         IBpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796714453; x=1797319253;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsgAkoazatUhd//JIgsd/vlMEIE8AZ8weqxVO5G7QqQ=;
        b=JMXjWtPSgDTzs3xHn5byI3LvDU3kvT/ihMSAC8frbPez4KcPYQgIvnKSpAr9CmH9aH
         9U5bwguHODH4GhAKfScP6cpY6avwyqUObuWrQlb1RLgPJrkTYW+aMSmlGiUdEAMk0FjB
         Y5nlQRQtAs3kJxa6n0mn7tSGHue7ndldIEkg/UkRY3cMJQFsqh/l/2MFQsGiQg4FVyIM
         akq9qNcDrXjDHiibo4lfutuDSaFykYDdh8e+ry8JNfkkCn/dPlBi3FWCdE4DkhFzv5/7
         Jgd5aOYB3/YBinUvXHfB3Ry7cc0aIS7/WK5hCaxGl0jFxyQYs63gsnLdHyPlxwyrRx2K
         fPSA==
X-Gm-Message-State: APuU4Z9SBhMUUw000f2OdThGQ6bFVjdG6MqWLYPU9SJI5A2YqdDHv5Ae
	ZC96Ew1S2rV4GFJbX/TOw4BFrXQH44w90D5GG+5d5HxMum0l/ZWTe+gjEghU1K1VbyjkETU5z9L
	rRuw9s/WRkyK2rJkChOlsoafgjuupvn4=
X-Gm-Gg: AZFdTZdrK6MC9iwB7jYVINS6w1p7J+FFaWahaRm0obrcnlOS1/iyvPKSCpUfglO6z+h
	AoaBLtx8R/OiQTu9XYUk+Z5wbEowgjjck/LyOUOrZMUDtkUO8oUPkqeO2mg2ZNtkOXZBAk902aK
	ubo3wp9UBDeuv11ydSTdQCoiLdGtds2PgxT3PEFqLfIg0Zfu4t/9lUiu1zgyiHmmzPb827wRMJW
	5pnRp9AZlBzpxX7K5ozxKFDvNxZHOitu0rUxxnnKVZ9eBhU+mK3g/1uCUCz4/6PsU/tL7RSgyqG
	UdjUEkGVYZpr7GKY5HAam6aWwnwE1+IkOiCNdZAbl5dg1huc64C+FfbMJIeRvbPP62JrawghmAx
	DDGjg9SN1fLCUjjFa7ZPv18ALN2ZGuC+4r7isY7BaOke1yekrVzf2fYnJBum/issws7SLNyw+pc
	YY/aDhpSzfCASL5IxmgEetcgKW4Cnd0tcjbydT2xA=
X-Received: by 2002:a05:600c:a51:b0:4a2:526b:d40f with SMTP id
 5b1f17b1804b1-4bc06b422abmr39693295e9.0.1796714452044; Mon, 07 Dec 2026
 23:20:52 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201161815.1637481-1-kunwu.chan@gmail.com>
 <20261201161815.1637481-12-kunwu.chan@gmail.com> <74127970-f09f-4ec1-928c-299191ebc56a@paulmck-laptop>
In-Reply-To: <74127970-f09f-4ec1-928c-299191ebc56a@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Tue, 8 Dec 2026 15:20:40 +0800
X-Gm-Features: Aa3M54qTkDNzLL6CHlHULHq7e7HmMMwb0axK16D0FCsT9Z6e0y3FTuEdPahrIUM
Message-ID: <CAN_Opa9=PsAZ0Di5DtJKFsGZieD-H05FdPGwuNmWSqi40NsvkQ@mail.gmail.com>
Subject: Re: [PATCH 11/17] rcutorture: Add consecutive expedited waits per
 writer iteration
To: paulmck@kernel.org
Cc: rcu@vger.kernel.org, dwmw2@infradead.org, jiangshanlai@gmail.com, 
	josh@joshtriplett.org, work@onurozkan.dev, rostedt@goodmis.org, 
	mathieu.desnoyers@efficios.com, dave@stgolabs.net, jfern@kernel.org, 
	frederic@kernel.org, neeraj.upadhyay@kernel.org, boqun@kernel.org, 
	urezki@gmail.com, qiang.zhang@linux.dev, puranjay@kernel.org, 
	shuah@kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 2:55=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Wed, Dec 02, 2026 at 12:18:09AM +0800, Kunwu Chan wrote:
> > The writer normally delays and publishes a new object between
> > expedited waits. Allow multiple waits per iteration, defaulting to
> > one. Advance the retired-object pipeline after every wait.
>
> This looks like it does what it says, but the commit log doesn't tell
> use *why* it is doing what it says.  My guess it that you are looking
> to get better test coverage on your new SRCU fastpath, but the commit
> log should explicitly state this.  Especially if my guess is wrong!  ;-)
>
> Even if my guess is correct, I am missing how this completely tests
> the interactions between the grace periods and the readers, given that
> the readers get the benefit of more than one grace period, which makes
> it less likely that a too-short-grace-period bug in the new fastpath
> would be detected.
>
> Or am I missing something subtle here?
>

I had the idle SRCU fastpath in mind. You're right about the extra
waits. After the first wait returns, the writer advances the object it
just retired, so a reader still holding it can see its pipe count reach
2. The extra waits don't retire another object.

If we keep one object replacement per burst, I'd use the following
commit log in v2.

    Exercise the idle SRCU expedited fastpath with back-to-back waits
    from the same torture writer. Add gp_exp_burst so the writer can
    issue these waits without the usual delay and object replacement
    between calls. Keep the default at one wait per iteration.

    Advance the retired-object pipeline after each wait. The current
    object's pipe count stays at zero throughout the burst. If an extra
    wait returns too early for a reader already holding that object,
    the reader can exit during a later wait without the pipe-count
    check detecting the short GP.

Would you prefer that I publish a new object before each wait in the
burst and skip only the usual writer delays? That would give each wait
a freshly retired object for readers to check.

Thanks,
Kunwu

>                                                         Thanx, Paul
>
> > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > ---
> >  Documentation/admin-guide/kernel-parameters.txt |  5 +++++
> >  kernel/rcu/rcutorture.c                         | 14 ++++++++++----
> >  2 files changed, 15 insertions(+), 4 deletions(-)
> >
> > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Document=
ation/admin-guide/kernel-parameters.txt
> > index a49523c52c75..b30a473a35a6 100644
> > --- a/Documentation/admin-guide/kernel-parameters.txt
> > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > @@ -6148,6 +6148,11 @@ Kernel parameters
> >       rcutorture.gp_exp=3D [KNL]
> >                       Use expedited update-side primitives, if availabl=
e.
> >
> > +     rcutorture.gp_exp_burst=3D [KNL]
> > +                     Number of consecutive synchronous expedited waits
> > +                     per writer iteration.  Defaults to one; values be=
low
> > +                     one also perform one update.
> > +
> >       rcutorture.gp_normal=3D [KNL]
> >                       Use normal (non-expedited) asynchronous
> >                       update-side primitives, if available.
> > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > index 3b01c2e5bb5a..8905abe8725e 100644
> > --- a/kernel/rcu/rcutorture.c
> > +++ b/kernel/rcu/rcutorture.c
> > @@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SEC / =
HZ,
> >  torture_param(int, gp_cond_wi_exp, 128,
> >                  "Wait interval for expedited conditional grace periods=
, us (default 128 us)");
> >  torture_param(bool, gp_exp, false, "Use expedited GP wait primitives")=
;
> > +torture_param(int, gp_exp_burst, 1, "Number of consecutive expedited w=
aits (minimum 1)");
> >  torture_param(bool, gp_normal, false, "Use normal (non-expedited) GP w=
ait primitives");
> >  torture_param(bool, gp_poll, false, "Use polling GP wait primitives");
> >  torture_param(bool, gp_poll_exp, false, "Use polling expedited GP wait=
 primitives");
> > @@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
> >                               break;
> >                       case RTWS_EXP_SYNC:
> >                               rcu_torture_writer_state =3D RTWS_EXP_SYN=
C;
> > +                             /* Retire the old object even at shutdown=
. */
> >                               do_rtws_sync(&rand, cur_ops->exp_sync);
> >                               rcu_torture_pipe_update(old_rp);
> > +                             for (i =3D 1; i < gp_exp_burst && !tortur=
e_must_stop(); i++) {
> > +                                     cond_resched();
> > +                                     do_rtws_sync(&rand, cur_ops->exp_=
sync);
> > +                                     rcu_torture_pipe_update(NULL);
> > +                             }
> >                               break;
> >                       case RTWS_COND_GET:
> >                               rcu_torture_writer_state =3D RTWS_COND_GE=
T;
> > @@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
> >  static void
> >  rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, const =
char *tag)
> >  {
> > -     pr_alert("%s" TORTURE_FLAG
> > -              "--- %s: nreaders=3D%d nwriters=3D%d nfakewriters=3D%d "
> > +     pr_alert("%s%s--- %s: nreaders=3D%d nwriters=3D%d nfakewriters=3D=
%d gp_exp_burst=3D%d "
> >                "stat_interval=3D%d verbose=3D%d test_no_idle_hz=3D%d "
> >                "shuffle_interval=3D%d stutter=3D%d irqreader=3D%d "
> >                "fqs_duration=3D%d fqs_holdoff=3D%d fqs_stutter=3D%d "
> > @@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_torture=
_ops *cur_ops, const char *tag)
> >                "nocbs_nthreads=3D%d nocbs_toggle=3D%d "
> >                "test_nmis=3D%d nmi_calls=3D%d "
> >                "preempt_duration=3D%d preempt_interval=3D%d n_up_down=
=3D%d\n",
> > -              torture_type, tag, nrealreaders, nwriters, nrealfakewrit=
ers,
> > -              stat_interval, verbose, test_no_idle_hz, shuffle_interva=
l,
> > +              torture_type, TORTURE_FLAG, tag, nrealreaders, nwriters,=
 nrealfakewriters,
> > +              gp_exp_burst, stat_interval, verbose, test_no_idle_hz, s=
huffle_interval,
> >                stutter, irqreader, fqs_duration, fqs_holdoff, fqs_stutt=
er,
> >                test_boost, cur_ops->can_boost,
> >                test_boost_interval, test_boost_duration, test_boost_hol=
doff, shutdown_secs,
> > --
> > 2.43.0
> >
