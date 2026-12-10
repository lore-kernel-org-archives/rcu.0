Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865577;
	b=FVTL4vPgByz2S5hcpqkZNC7xP+Ge9e5m9bXAz9aH8YlGWTpDXg10KKwOYoG3r4XpVhhi
	 qnUUIHzVsPl51CU+ctb8NHYYvHi0WXyaSX3oVgF+F7xnL0YuEHuHx5EiLfigioZ4wFgWJ
	 JQEG1vnZvxSzKbp4KMxqdYYTMeXRORHH//rDPGnzgNRUZGoNffd1pcKbQsdUPUMh9t367
	 oaTDB0REZQ6aVwfq60UrPTqiSov8myi42x+s63Tb1DjROji/pJzs9V3rWxwJTvxvD/y8C
	 pUkla77oSu16BYLACjqugt4H/XX0/WcSA799T7fgXwQ65OsT0QpbE1u6v6ZSe5r46ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865577;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=6U9zMXdF+smQxMq9F/dC707L7uLcgt2S+8c0JI/bkg4=;
	b=f/6KtaRDxqsg6r7yrHOMyKa9zEyYl+Ambp/DGSIioEoSmYY1LPgYjbS4PyGwRCObFRW8
	 bhB/l7fN/qMelmAeuk6FYEJ5cKxVlQNna6M2UTcyjsvy9Q2auIVziMIsyBcgxvh57QifG
	 1bWjPd8rOKXCw1luVl6ulh8XEUewjDg6bH2br2i21XKcGov1A59u4ki0zw3LOIfY+ZzwL
	 YydxvnPA5X40LcenEfSpvo1uA6Ac9S5vhWVSVn1FvC8f2HdMm2Rbj16xk1cTiHTudSIJ8
	 8Rh2uvPfLmUEceewol5jvunpmHQgugweLEiugUFg8rBzqGOxRtppAljgjQ6olHUvCrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PYHaLq2i;
	arc=none smtp.remote-ip=95.215.58.221
Received: from mta1.migadu.com (out-221.mta1.migadu.com [95.215.58.221])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27314606A31D
	for <rcu@vger.kernel.org>; Thu, 10 Dec 2026 01:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27314606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=PYHaLq2i
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YF/IjxHvAunOU6p14pf87ggpsEx4sdk2AT6g/ZCCAWg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796865574; v=1; x=1797470374;
 b=PYHaLq2i/cJfboii8duYZz6cruYjG1nQWP47yIPlG17JIhgBbMa5xM5o1afuhcrbe4XDDYrn
 4WBzEeYwthNsqa5YOzxFpJo4ouQu7Zx5uy/J5ru0fNzmlLAToK3MflskyY8N85wwHA7AOMY6roH
 h5AB+xYJkPsW8SAjw0WYG4s8=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id dcbfe517c7ed7b0e;
	Thu, 10 Dec 2026 01:19:33 +0000
X-Mizu-Trace-ID: dcbfe517c7ed7b0e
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
Date: Thu, 10 Dec 2026 01:19:33 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Zqiang" <qiang.zhang@linux.dev>
Message-ID: <1bd50c7f949b6d4466db878c31f723778b768f83@linux.dev>
TLS-Required: No
Subject: Re: [PATCH] rcutorture: Wait for in-flight ->deferred_free() before
 final cb_barrier()
To: paulmck@kernel.org
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
 urezki@gmail.com, boqun@kernel.org, rcu@vger.kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <4c997f27-ed41-4553-9337-f300780b646c@paulmck-laptop>
References: <20261208115727.23565-1-qiang.zhang@linux.dev>
 <4c997f27-ed41-4553-9337-f300780b646c@paulmck-laptop>

>=20
>=20On Tue, Dec 08, 2026 at 07:57:27PM +0800, Zqiang wrote:
>=20
>=20>=20
>=20> The rcu flavor callback that has passed the torture_must_stop_irq()
> >  check inside rcu_torture_cb() but not yet reached cur_ops->deferred_=
free()
> >  can be interrupted or preempted(on PREEMPT_RT) across the entire cle=
anup
> >  sequence. it late re-queue itself behind cb_barrier()'s own callback=
,
> >  so the barrier missed it:
> >=20=20
>=20>  CPU0 CPU1
> >  rcu_torture_cb()
> >  torture_must_stop_irq() =3D=3D false
> >=20=20
>=20>  rmmod rcutorture:
> >  rcu_torture_cleanup()
> >  torture_cleanup_begin()
> >  stop all kthreads
> >  cur_ops->barrier()
> >=20=20
>=20>  cur_ops->deferred_free()
> >  "insert this callback after
> >  barrier's callback"
> >  rcu_torture_cb() return
> >=20=20
>=20>  ->barrier() return
> >=20=20
>=20>  cur_ops->cleanup()
> >  "for srcu the WARN may happen"
> >=20=20
>=20>  module text freed
> >=20=20
>=20>  fires into freed module text
> >  when the rcu_torture_cb() is
> >  invoked again
> >=20=20
>=20>  This commit inserts a synchronize_rcu() before the final cb_barrie=
r().
> >  not just rcu, the srcu and rcu-tasks all invoke callbacks under
> >  local_bh_disable(), so this wait should be synchronize_rcu() and not
> >  cur_ops->sync(), because an srcu or rcu-tasks grace period would not
> >  wait for these bh-wrapped readers. its wait any in-flight callbacks
> >  to complete and ensured that must_stop_irq is visible after the
> >  synchronize_rcu() return.
> >=20=20
>=20>  Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> >  ---
> >  kernel/rcu/rcutorture.c | 2 ++
> >  1 file changed, 2 insertions(+)
> >=20=20
>=20>  diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> >  index 68565d2ba6a0..77eb7b0c2b45 100644
> >  --- a/kernel/rcu/rcutorture.c
> >  +++ b/kernel/rcu/rcutorture.c
> >  @@ -4730,6 +4730,8 @@ rcu_torture_cleanup(void)
> >  if (rcu_torture_can_boost() && rcutor_hp >=3D 0)
> >  cpuhp_remove_state(rcutor_hp);
> >=20
>=20Would it make sense to have a comment here? Maybe something like this=
?
>=20
>=20 // Wait for running cur_ops->deferred_free() callbacks.

Will do and resend v2.

Thanks
Zqiang


>=20
>=20 Thanx, Paul
>=20
>=20>=20
>=20> + if (cur_ops->deferred_free)
> >  + synchronize_rcu();
> >  /*
> >  * Wait for all RCU callbacks to fire, then do torture-type-specific
> >  * cleanup operations.
> >  --=20
>=20>  2.17.1
> >
>
