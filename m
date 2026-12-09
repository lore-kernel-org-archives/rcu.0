Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796809156;
	b=tA7To1j9PG5V9rcJMwxGpub4m7yDvEon8fD6ZB3OddqhD4JZ7nOoAL2TR5iCl2R+SXp/
	 SiHRSCYj3GMYLLSTLuCV+tND/4q6kvhq1hln4fp3HuT4JCfJOI3JJmnUezHIauXF9O2HA
	 M5axETdxVtmhaok8JrKktUkWZysiAp//ZlitWXlmmxvV5EYr/2qYBlCnIj6zvE7V1Jjtw
	 R6gK2Q9AnGHctfnfxjXHxzxCJ0QQ4XF1Mpii50FGQr2C4T8v2kYjtq3CATyZ6BFlq1+b6
	 Iu4Nc9skgDiEyRgOqSupdEz5k7VRH0H27OvsRH9KyOffhGyhLTKZocmF0vR35whYp3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
	b=fXWt8YzA7QQ5letUoE5yuiNMg80TzHYQFICq1D8WPeKKwtTKi5Q9XhotJPCccr70Bl7k
	 o+VOkDefLzt/PZ1dmpTU5+c+ibNCeJMi2CuyIPv177+MbD014ppEvlirFqXg4Sus/E6SG
	 JnOtdQoFn0ePqZaY4vi8XCmt5P0i1C43JtxQlKXGHRr9B1CpsYfLsPF/vIVLvIW+8+rj/
	 HsUNyeLoTwncKeDiw1RN2pDcU/SsRpEZOOvkWjmhTbq6wvLGT+bMG+JtUDt7psCgZCUW6
	 AxdaGp9yQtdaknht/NVPJgJ6mMKzTn2rVRffr6f4Hew3VPZK966cnA0/O3Mv1nGFYYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyBJquKu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD33A606A32D
	for <rcu@vger.kernel.org>; Wed,  9 Dec 2026 09:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD33A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyBJquKu
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so3358725e9.3
        for <rcu@vger.kernel.org>; Wed, 09 Dec 2026 01:39:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796809154; cv=none;
        d=google.com; s=arc-20260327;
        b=dHHw8zaGe7YwGM38OpOdQt2kFNGpuiExqFu0cEh1ba8oNxOglquF4h/FRQV2cen0oi
         4lbb8hRyUhLAaeAC3cyUn0+MK43eweOcYo/Il7v1FWsOl5wxLW7iEuV253lZtfXMzLfl
         mCV56AKg1Z29KVgt437kP6N4880QRKjlne2lXLFPOFCkwX505cGUpQgh5yWSlgYnr7P6
         gPeGJLjkGiTsnz99Pop9bDZsog4lyQsbPqzU+0P1hoi4rYPh4Og3E3+cdCAuSWgmAX5t
         ynUBlqKy6/yto6DM4uVxe5GJ/9mbFdGk+WlC5g2b/1oXJnWpOxy3jcdHQSfscTKBxLYm
         9t6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
        fh=wB3XFr+xEagbeDlNhYLWxKwELtqo1Ndj/zj3LcPiL+Y=;
        b=UBqIqn0nOGOMc6SEeHQcUggS1kIPcqUWLqVDvbc/mkMzVHRjK1DvXfvLu1EqbOkdYz
         2e55Jhz89+mzJTxJWS6mdpcde4No8Onv4QBuDfxpBFm5Le7lN6rh9WSMs9woc9uh571Z
         6CkPjgXm/Dz3Jms6L3C3luB/dOwy1i6n8xAfPLNA6CLe1NIGWxAz7h0szaig1yp6+g9W
         wH/2JM1heFW5eUcTAla+F+SswPItZL65+pd+WzCIpa0DI50OLtZ5xbGMaV49kaU3bb3N
         CjBLRLcyZHXN7CvICbrYxGBa8A0GgJKV4MFPjwEPDV5yfRIKhcnrBCx/UQaAoq92lDuI
         swmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796809154; x=1797413954; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
        b=dyBJquKuBDlCmLT4y6WSJMNMYdJKVmQt1DhSQLLAJapq9jAJOMvS7qpow/Dgj28CcE
         umHGgwYBE2uEGg7uTYVFkr+fkl4LuYjfAOcqsB+FAinpc/oTD2xqoIDwMUm6ZAKwnra3
         jOVuZKgn4swStdVzz5oxIwsL4H9zbqF2wv3pf4zxEqY3+V5pmIVVKmyshpO0Rat4iVgJ
         ll5kwadSObNWLe6Ev9CQA0bOFwElL2YHhjErsW3pKRb6V4P8bKwG7PENTlGxMFaZuW1l
         BkaRSD4DbaikUl8xvHdbzcxHacVg+YbkvD4RNl8pf0CJIkoU3ZN2LxbmTxLZKdL8qBbY
         Quvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809154; x=1797413954;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CGFo+RmexO/ZD7VkIirLSFhFCDymICVsMHYvzhNswfM=;
        b=s2KotTE3GxwAOFonUTWTxtCDuc1QemCbMnZVLqamy3cP41y9BTaB72od2P7aDTdKTo
         /qdURVFUTMmJRNGbiD6aaYXIEAzLx0rvL2SF4Iv9m1i6iTkbGkq2UwoZGW5FnZQXwF/q
         wnmNXdaKKB3d5riuie+/Vfl0y6mtIawgr0cJsTpPC8NrsFClq2RGOWMizvp4McGV3EN8
         0z3GuVpEGqoPqsoRQ7hurRDbv4kUArz2JtcAT8U76taWcOkcNAEVGTRTfa6OXu7o18bi
         C2S1Lo89b8inPrTuXAGp82XB9LS8/NLKKIA7mh2j0vhMxJ1sqarNnnjxokgLTVRdGowu
         tKeQ==
X-Gm-Message-State: APuU4Z+PmnCHCTaiJjlbkxYB2n2s/OuXxPAY2CoXTYb+yIkVFVJtT3qu
	xsWI3HzxyN20R9pwgqebK6tZNwAlvOVaFNqdRUsIHSMKsUhA+xtnKzOZLPBjTOZdvHv3Yy0p3oJ
	c2PA8Flz8tHLLNx5Q4oRKTS+OUTw2NzfwEr4HCps=
X-Gm-Gg: AZFdTZe9PvylDK6SV6l9EnvdU/TDJk/16R087vJyTjhAEDji13T8DXyxKr+s08iuVur
	3IR6/kFeQcxSGehzcbJh1izPX2wAFnyPAcZ2aIg4N1tsieIlduqjcJOAblxftDOxPVWZG6cbRtz
	8gek4NxKDmvmKG42G9yS4ZlpILt219HjU65p9NZ80lpj1RMLXwDc+/Cq849vX20Q2EQBELcyg13
	BWWQhEe700ioNx+rfirSZGkd1LA7OkPD0QKfsIIL4li0L9uGiW5Kj2vbHtIB5Lo244Gydhnxf6I
	T3p5G+bNK9V4kwFePoSA+Mpwr/Qp/f/LvMnGO7TM/eMcpySnERYPYlrB/Y3VeEgfzuJtnFCkBiM
	gZHv0zsTGgtTNtELxsRAU16wSAP6yDoBWiNEG8ls/isd1QxG7gBihkYA+8kQi46bE2nrMtVPIJl
	s6RWHBXdm9KFNM6vZTbS527yK3WHWBkbV2GgA2WGC0GA9bpnte+Dcg7g==
X-Received: by 2002:a05:600c:8b10:b0:4a3:59c9:a754 with SMTP id
 5b1f17b1804b1-4bc0ed294d9mr41900095e9.22.1796809153328; Wed, 09 Dec 2026
 01:39:13 -0800 (PST)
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
 <CAN_Opa9=PsAZ0Di5DtJKFsGZieD-H05FdPGwuNmWSqi40NsvkQ@mail.gmail.com> <9667be50-a523-486b-bc77-b053d8dd6d80@paulmck-laptop>
In-Reply-To: <9667be50-a523-486b-bc77-b053d8dd6d80@paulmck-laptop>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Wed, 9 Dec 2026 17:39:00 +0800
X-Gm-Features: Aa3M54p7ofLpX_xbHDVr9PY2HjNZ0ebBpL2n30D965mlQ6ax_rusjtfWvtjr89s
Message-ID: <CAN_Opa-MesChhfoDQRXXodkoQf+aHgCZiAtjNPAPAgFBYfi3jg@mail.gmail.com>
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

On Wed, Dec 9, 2026 at 8:43=E2=80=AFAM Paul E. McKenney <paulmck@kernel.org=
> wrote:
>
> On Tue, Dec 08, 2026 at 03:20:40PM +0800, KunWu Chan wrote:
> > On Tue, Dec 8, 2026 at 2:55=E2=80=AFAM Paul E. McKenney <paulmck@kernel=
.org> wrote:
> > >
> > > On Wed, Dec 02, 2026 at 12:18:09AM +0800, Kunwu Chan wrote:
> > > > The writer normally delays and publishes a new object between
> > > > expedited waits. Allow multiple waits per iteration, defaulting to
> > > > one. Advance the retired-object pipeline after every wait.
> > >
> > > This looks like it does what it says, but the commit log doesn't tell
> > > use *why* it is doing what it says.  My guess it that you are looking
> > > to get better test coverage on your new SRCU fastpath, but the commit
> > > log should explicitly state this.  Especially if my guess is wrong!  =
;-)
> > >
> > > Even if my guess is correct, I am missing how this completely tests
> > > the interactions between the grace periods and the readers, given tha=
t
> > > the readers get the benefit of more than one grace period, which make=
s
> > > it less likely that a too-short-grace-period bug in the new fastpath
> > > would be detected.
> > >
> > > Or am I missing something subtle here?
> > >
> >
> > I had the idle SRCU fastpath in mind. You're right about the extra
> > waits. After the first wait returns, the writer advances the object it
> > just retired, so a reader still holding it can see its pipe count reach
> > 2. The extra waits don't retire another object.
> >
> > If we keep one object replacement per burst, I'd use the following
> > commit log in v2.
> >
> >     Exercise the idle SRCU expedited fastpath with back-to-back waits
> >     from the same torture writer. Add gp_exp_burst so the writer can
> >     issue these waits without the usual delay and object replacement
> >     between calls. Keep the default at one wait per iteration.
> >
> >     Advance the retired-object pipeline after each wait. The current
> >     object's pipe count stays at zero throughout the burst. If an extra
> >     wait returns too early for a reader already holding that object,
> >     the reader can exit during a later wait without the pipe-count
> >     check detecting the short GP.
> >
> > Would you prefer that I publish a new object before each wait in the
> > burst and skip only the usual writer delays? That would give each wait
> > a freshly retired object for readers to check.
>
> Or randomly choose the burst size, ranging from zero to the specified
> size, which would permit one run to test both extremes.

I went with that for v2. The writer still does the first wait before
adding the old object to the retirement pipeline. I kept gp_exp_burst
as the cap on the total, so with gp_exp_burst=3D64 the writer randomly
picks 0 to 63 extra waits.

In one SMALL KVM run with that setting, 133 iterations did just one
wait and 140 did all 64.

Thanks,
Kunwu

>
>                                                         Thanx, Paul
>
> > Thanks,
> > Kunwu
> >
> > >                                                         Thanx, Paul
> > >
> > > > Signed-off-by: Kunwu Chan <kunwu.chan@gmail.com>
> > > > ---
> > > >  Documentation/admin-guide/kernel-parameters.txt |  5 +++++
> > > >  kernel/rcu/rcutorture.c                         | 14 ++++++++++---=
-
> > > >  2 files changed, 15 insertions(+), 4 deletions(-)
> > > >
> > > > diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Docu=
mentation/admin-guide/kernel-parameters.txt
> > > > index a49523c52c75..b30a473a35a6 100644
> > > > --- a/Documentation/admin-guide/kernel-parameters.txt
> > > > +++ b/Documentation/admin-guide/kernel-parameters.txt
> > > > @@ -6148,6 +6148,11 @@ Kernel parameters
> > > >       rcutorture.gp_exp=3D [KNL]
> > > >                       Use expedited update-side primitives, if avai=
lable.
> > > >
> > > > +     rcutorture.gp_exp_burst=3D [KNL]
> > > > +                     Number of consecutive synchronous expedited w=
aits
> > > > +                     per writer iteration.  Defaults to one; value=
s below
> > > > +                     one also perform one update.
> > > > +
> > > >       rcutorture.gp_normal=3D [KNL]
> > > >                       Use normal (non-expedited) asynchronous
> > > >                       update-side primitives, if available.
> > > > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > > > index 3b01c2e5bb5a..8905abe8725e 100644
> > > > --- a/kernel/rcu/rcutorture.c
> > > > +++ b/kernel/rcu/rcutorture.c
> > > > @@ -102,6 +102,7 @@ torture_param(int, gp_cond_wi, 16 * USEC_PER_SE=
C / HZ,
> > > >  torture_param(int, gp_cond_wi_exp, 128,
> > > >                  "Wait interval for expedited conditional grace per=
iods, us (default 128 us)");
> > > >  torture_param(bool, gp_exp, false, "Use expedited GP wait primitiv=
es");
> > > > +torture_param(int, gp_exp_burst, 1, "Number of consecutive expedit=
ed waits (minimum 1)");
> > > >  torture_param(bool, gp_normal, false, "Use normal (non-expedited) =
GP wait primitives");
> > > >  torture_param(bool, gp_poll, false, "Use polling GP wait primitive=
s");
> > > >  torture_param(bool, gp_poll_exp, false, "Use polling expedited GP =
wait primitives");
> > > > @@ -1963,8 +1964,14 @@ rcu_torture_writer(void *arg)
> > > >                               break;
> > > >                       case RTWS_EXP_SYNC:
> > > >                               rcu_torture_writer_state =3D RTWS_EXP=
_SYNC;
> > > > +                             /* Retire the old object even at shut=
down. */
> > > >                               do_rtws_sync(&rand, cur_ops->exp_sync=
);
> > > >                               rcu_torture_pipe_update(old_rp);
> > > > +                             for (i =3D 1; i < gp_exp_burst && !to=
rture_must_stop(); i++) {
> > > > +                                     cond_resched();
> > > > +                                     do_rtws_sync(&rand, cur_ops->=
exp_sync);
> > > > +                                     rcu_torture_pipe_update(NULL)=
;
> > > > +                             }
> > > >                               break;
> > > >                       case RTWS_COND_GET:
> > > >                               rcu_torture_writer_state =3D RTWS_CON=
D_GET;
> > > > @@ -3531,8 +3538,7 @@ static void rcu_torture_mem_dump_obj(void)
> > > >  static void
> > > >  rcu_torture_print_module_parms(struct rcu_torture_ops *cur_ops, co=
nst char *tag)
> > > >  {
> > > > -     pr_alert("%s" TORTURE_FLAG
> > > > -              "--- %s: nreaders=3D%d nwriters=3D%d nfakewriters=3D=
%d "
> > > > +     pr_alert("%s%s--- %s: nreaders=3D%d nwriters=3D%d nfakewriter=
s=3D%d gp_exp_burst=3D%d "
> > > >                "stat_interval=3D%d verbose=3D%d test_no_idle_hz=3D%=
d "
> > > >                "shuffle_interval=3D%d stutter=3D%d irqreader=3D%d "
> > > >                "fqs_duration=3D%d fqs_holdoff=3D%d fqs_stutter=3D%d=
 "
> > > > @@ -3547,8 +3553,8 @@ rcu_torture_print_module_parms(struct rcu_tor=
ture_ops *cur_ops, const char *tag)
> > > >                "nocbs_nthreads=3D%d nocbs_toggle=3D%d "
> > > >                "test_nmis=3D%d nmi_calls=3D%d "
> > > >                "preempt_duration=3D%d preempt_interval=3D%d n_up_do=
wn=3D%d\n",
> > > > -              torture_type, tag, nrealreaders, nwriters, nrealfake=
writers,
> > > > -              stat_interval, verbose, test_no_idle_hz, shuffle_int=
erval,
> > > > +              torture_type, TORTURE_FLAG, tag, nrealreaders, nwrit=
ers, nrealfakewriters,
> > > > +              gp_exp_burst, stat_interval, verbose, test_no_idle_h=
z, shuffle_interval,
> > > >                stutter, irqreader, fqs_duration, fqs_holdoff, fqs_s=
tutter,
> > > >                test_boost, cur_ops->can_boost,
> > > >                test_boost_interval, test_boost_duration, test_boost=
_holdoff, shutdown_secs,
> > > > --
> > > > 2.43.0
> > > >
> >
