Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.238
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797040123;
	b=lGEXZNHuYYi5g2/xOfbUnIMABZn85FlKBStG5u9Z7V7OABztX3Ixd3TwJT4II4F/HuW/
	 9LittFiZa0Lay3x7Z55QWk26fyiBme382rOQ05GlG5oktX6sSDeuAfXO2TVIqgFi9nXdm
	 GhZ6zCEp5O4fo6cKu4GubJ074VwY7TDRB9iVSF0047cRTAhtH5cAFyf0XlQUrdlHWMmgI
	 oMuLQKq22I+udVQpv3lQRVY1qh6Z2QlZ3YbHRzuYitG+eVIHuT+LMos24FVFxC4zVBjVl
	 tb/af/qpFIqzDAgps0T9w0DQbhZFNJt7hnrj2DnKL8JCCRIaFXvc+Cce1NmRPb4Vbog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797040123;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:MIME-Version:Date:Content-Type:
	 Content-Transfer-Encoding:From:Message-ID:TLS-Required:Subject:To:Cc:
	 In-Reply-To:References;
	bh=GdVtu4GI4iyHYh0ymuxkasVrZlzYQnTqiKQxsVO6NyA=;
	b=Bi/C0FtBkQM7zzZeQdim65gUu6Rc/f0sHmD7n2UtwanF+3lC7Nqpkb1LXnBmystk6zsk
	 MVSJ1D4KZqeBBEqv2aYuLvqwV7TLS5SdXl7SoCe4+0GJFkikjnKbnhR0xIAndbrGu/f9E
	 Xc+crS/EnDCRMelZr/+/zAEt7Q9ZN2kfNYi1Vn4+NT/PU+o0yQUa/tMRB+xGhjMKxFfnf
	 Y8eZbEZy2yAXskGKDjZ7H4eZ2vJvTPUKv8gKnW3AQfyhDVTm69gJYj6E3BMOZxULwnvJE
	 bzybHkvBWk7FrW448OWIpOcg1zthbmtU+5nqZm05pJEn5ciI/kLiHENhRCM9ipaRo3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K9QIh43B;
	arc=none smtp.remote-ip=95.215.58.238
Received: from mta1.migadu.com (out-238.mta1.migadu.com [95.215.58.238])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119E5606A31A
	for <rcu@vger.kernel.org>; Sat, 12 Dec 2026 01:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K9QIh43B
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0Kq/xKkJyi1TqNcQLiSGMfLsTU/zSl3ATr6AYoC8wpc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797040119; v=1; x=1797644919;
 b=K9QIh43BO6bSbl97SqWLSgLSxeZ9b+GoJlmq28hh0y4YRZsVon/jo/uKneMyF1OwT0rPrD8i
 u14A5DVjiyhHCuNTMiuQN+8Chbnyg0vCMasGvgVd23p3aCun9QvLd7r04JRN++0LU6MM0Up2PqS
 UzbEF62F4FtH50zCTLeZQwbQ=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c588c2420efffb2f;
	Sat, 12 Dec 2026 01:48:39 +0000
X-Mizu-Trace-ID: c588c2420efffb2f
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
Date: Sat, 12 Dec 2026 01:48:39 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
From: "Zqiang" <qiang.zhang@linux.dev>
Message-ID: <b4b16194aff074a5f99f2eef42f572babe486111@linux.dev>
TLS-Required: No
Subject: Re: [PATCH] rcutorture: Remove redundant fwd_prog_tasks NULL check
 in cleanup
To: paulmck@kernel.org
Cc: frederic@kernel.org, neeraj.upadhyay@kernel.org, jfern@kernel.org,
 boqun@kernel.org, rcu@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <88e4e3c1-1e87-4187-b941-d74de80569a8@paulmck-laptop>
References: <20261211152302.140098-1-qiang.zhang@linux.dev>
 <88e4e3c1-1e87-4187-b941-d74de80569a8@paulmck-laptop>

>=20
>=20On Fri, Dec 11, 2026 at 11:23:02PM +0800, Zqiang wrote:
>=20
>=20>=20
>=20> The rcu_torture_fwd_prog_cleanup() checks "!rcu_fwds || !fwd_prog_t=
asks"
> >  before stopping the forward-progress kthreads. however, the
> >  forward-progress initialization assigns rcu_fwds only after both
> >  rfp and fwd_prog_tasks have been successfully allocated, if either
> >  allocation fails, fwd_progress is reset to 0 and rcu_fwds is not
> >  published. therefore, whenever rcu_fwds is non-NULL, the fwd_prog_ta=
sks
> >  must also be non-NULL.
> >=20=20
>=20>  This commit therefore remove fwd_prog_tasks NULL check.
> >=20=20
>=20>  Signed-off-by: Zqiang <qiang.zhang@linux.dev>
> >=20
>=20This added overhead only happens once per run of a stress test, far f=
rom
> anything resembling a fastpath. Might it be better to retain the extra
> test in order to be more robust with respect to possible future changes
> to the initialization code?

Ok, got it. I only made this modification from a logical perspective ;-) =
.

Thanks
Zqiang

>=20
>=20 Thanx, Paul
>=20
>=20>=20
>=20> ---
> >  kernel/rcu/rcutorture.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >=20=20
>=20>  diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> >  index d56f168e7faa..40d164aaac83 100644
> >  --- a/kernel/rcu/rcutorture.c
> >  +++ b/kernel/rcu/rcutorture.c
> >  @@ -4297,7 +4297,7 @@ static void rcu_torture_fwd_prog_cleanup(void)
> >  int i;
> >  struct rcu_fwd *rfp;
> >=20=20
>=20>  - if (!rcu_fwds || !fwd_prog_tasks)
> >  + if (!rcu_fwds)
> >  return;
> >  for (i =3D 0; i < fwd_progress; i++)
> >  torture_stop_kthread(rcu_torture_fwd_prog, fwd_prog_tasks[i]);
> >  --=20
>=20>  2.48.1
> >
>
