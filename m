Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.208
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817958;
	b=LNeMMqeD1d1TbdnmIdAOiuRt5P90OeQGYTfYV/qheUY4yoTanqxYYJCDqWCSUaFVUG4T
	 U6dBzFpicvAGMcH8Jn7pelqzqi0ETL0M5Pq6/e93wjbeIwhzeP0+IELnx14Sk732FpuJK
	 WrPCARdZnmbJmHGMKP3CDyXb4B24itYUQ9BJKBqDq1duNRuhf7zhXnlOSUe44LIH90PlW
	 Gqt6ahKMOkNiiP371FVgsZjyP7MJqz4qmEqnK+FC2MDb6cJcHmfe9w23YJ+pODTaOt3n8
	 hofxo3dyBovjDDEoEf/w5bh1Byr6LBjqAAQ2RaOr8pd6r5CHnCSq8sn1/OjpPN0qqOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817958;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=s+12L5JjdiIH4JG7YEv326rkiq3b3AW4kBGAhEoIrJI=;
	b=bnv2yDWOVVonuRqMzc4vwuDZ09THXRNpM60FuQVtoPoKOEbvrs6sMsJOztsJWoKvSi9X
	 C8eY/d/hkCapZJCRdQlWi3W5Awr8Z/kbJ3hOgVx/JnTf7PlS0DJlmVlUd3i/oiqvxWGjy
	 z85ZKYvTMA3+RSSanFHKrXzdlK27/o4fBNhJUgnP/I/1gUGNZKWRWutKHjpjQeyVSdFwa
	 GWL/WDNgH13Py6M6FdtYqsrxcSc/ZkGV94CHsblCPyEXaB261g7XKFpHv9yFy/Aw8l4gL
	 DQa5wgJZFL2VmgSbO2SoxecGSiEXxIJ1oue2huMImGJelLnDUoMDMuQqeAh/T8nySqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZsRC8aOw;
	arc=none smtp.remote-ip=91.218.175.208
Received: from mta0.migadu.com (out-208.mta0.migadu.com [91.218.175.208])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A57DE606A31D
	for <rcu@vger.kernel.org>; Wed,  9 Dec 2026 12:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A57DE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZsRC8aOw
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=XiTwf+CYRyAKwk2jgYPIcDm9drhfottgHxgo/MwBgMI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796817954; v=1; x=1797422754;
 b=ZsRC8aOwjcSzgLJrHw0tjpeUs9IOIZvD3xSUTugVP4bpd+Ifm6Vdiblxy/7v16B4U/V/GGys
 v0kHSfhbWAUDD52rm2J6Uf/Z8YSQtAwNKb6fdLmaLGBHXzNZj/YcihROI2Yqg/YwWq2oFo48R51
 GJ2TuEsRn237v8vcAZlSL+hA=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 695932d867a0a113;
	Wed, 09 Dec 2026 12:05:36 +0000
X-Mizu-Trace-ID: 695932d867a0a113
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 12:05:35 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Zqiang" <qiang.zhang@linux.dev>
Message-ID: <a3449e0da873dda0dc911cf369d4720ca9dd8ad1@linux.dev>
TLS-Required: No
Subject: Re: [PATCH] rcutorture: Fix null-ptr oops in
 rcu_gpwrap_lag_cleanup()
To: paulmck@kernel.org
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
 urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <21e0a6f4-ea12-4430-b798-0d6225bce6c3@paulmck-laptop>
References: <20261207094703.8383-1-qiang.zhang@linux.dev>
 <21e0a6f4-ea12-4430-b798-0d6225bce6c3@paulmck-laptop>

>=20
>=20On Mon, Dec 07, 2026 at 05:47:03PM +0800, Zqiang wrote:
>=20
>=20>=20
>=20> For RCU testing, the gpwrap_lag module parameter is enabled by defa=
ult,
> >  and provides ->set_gpwrap_lag(), so the rcu_torture_cleanup() always
> >  invokes rcu_gpwrap_lag_cleanup() without checking whether the gpwrap=
_lag
> >  hrtimer was setup. if any of the many initialization steps fails bef=
ore
> >  rcu_gpwrap_lag_init() has run, the statically allocated gpwrap_lag_t=
imer
> >  is still in uninitialized state, the hrtimer_cancel() on such a
> >  never-initialized timer, will trigger the following oops:
> >=20=20
>=20>  Oops: general protection fault, probably for non-canonical address
> >  0xdffffc0000000002: 0000 [#1] SMP KASAN PTI
> >  KASAN: null-ptr-deref in range [0x0000000000000010-0x000000000000001=
7]
> >  RIP: 0010:hrtimer_active+0x54/0x280
> >  Call Trace:
> >  <TASK>
> >  hrtimer_try_to_cancel+0x6b/0x530
> >  hrtimer_cancel+0x10/0x20
> >  rcu_torture_cleanup+0x9e4/0xe40 [rcutorture]
> >  rcu_torture_init+0x16c7/0x3ff0 [rcutorture]
> >  do_one_initcall+0x64/0x430
> >  do_init_module+0x292/0x6e0
> >  load_module+0x5ac6/0x6f10
> >  idempotent_init_module+0x357/0x6e0
> >  __x64_sys_finit_module+0x10c/0x160
> >=20=20
>=20>  This was reproduced: insmod rcutorture.ko stall_cpu=3D360 stall_cp=
u_block=3D1
> >=20=20
>=20>  This commit Add a gpwrap_start flag that rcu_gpwrap_lag_init() set=
s only
> >  after the timer has been successfully set up and started, and guard =
all of
> >  rcu_gpwrap_lag_cleanup() on it.
> >=20=20
>=20>  Fixes: aafe12f98064 ("rcutorture: Perform more frequent testing of=
 ->gpwrap")
> >  Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> >=20
>=20Tests passed, but given that rcu_gpwrap_lag_init() is invoked after
> torture_shutdown_init(), isn't it possible for rcu_gpwrap_lag_init()
> and rcu_gpwrap_lag_cleanup() to run concurrently?

This should not be concurrent due to fullstop_mutex lock (torture_init_be=
gin/torture_init_end).
and (torture_cleanup_begin)

Thanks
Zqiang


>=20
>=20Yes, this is pre-existing, and yes, this would be a corner case.
> And maybe I am confused. But if I am not confused, it would be good to
> fix this as well, most likely in a separate patch.
>=20
>=20 Thanx, Paul
>=20
>=20>=20
>=20> ---
> >  kernel/rcu/rcutorture.c | 11 ++++++++---
> >  1 file changed, 8 insertions(+), 3 deletions(-)
> >=20=20
>=20>  diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> >  index 49a259e55834..8e3a16993b5c 100644
> >  --- a/kernel/rcu/rcutorture.c
> >  +++ b/kernel/rcu/rcutorture.c
> >  @@ -4627,6 +4627,7 @@ static enum cpuhp_state rcutor_hp;
> >=20=20
>=20>  static struct hrtimer gpwrap_lag_timer;
> >  static bool gpwrap_lag_active;
> >  +static bool gpwrap_start;
> >=20=20
>=20>  /* Timer handler for toggling RCU grace-period sequence overflow t=
est lag value */
> >  static enum hrtimer_restart rcu_gpwrap_lag_timer(struct hrtimer *tim=
er)
> >  @@ -4666,15 +4667,19 @@ static int rcu_gpwrap_lag_init(void)
> >  gpwrap_lag_active =3D false;
> >  hrtimer_start(&gpwrap_lag_timer,
> >  ktime_set((gpwrap_lag_cycle_mins - gpwrap_lag_active_mins) * 60, 0),=
 HRTIMER_MODE_REL);
> >  + gpwrap_start =3D true;
> >=20=20
>=20>  return 0;
> >  }
> >=20=20
>=20>  static void rcu_gpwrap_lag_cleanup(void)
> >  {
> >  - hrtimer_cancel(&gpwrap_lag_timer);
> >  - cur_ops->set_gpwrap_lag(0);
> >  - gpwrap_lag_active =3D false;
> >  + if (gpwrap_start) {
> >  + hrtimer_cancel(&gpwrap_lag_timer);
> >  + cur_ops->set_gpwrap_lag(0);
> >  + gpwrap_lag_active =3D false;
> >  + gpwrap_start =3D false;
> >  + }
> >  }
> >  static void
> >  rcu_torture_cleanup(void)
> >  --=20
>=20>  2.17.1
> >
>
