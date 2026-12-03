Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796262104;
	b=NMHpCY2kfDLa3hn/lrSoBRI38vS/sJkR0zIXcJRNet5XSoen/TOKab/opDNn5MiG1hUt
	 yztZ2cXUp7MGZ7KPHG8wYJbYk3v592V9+1XTdmwmWb4PyN6FPZHK24sC+E8xI+1L0qQGu
	 PkMNSf9qCJcqE7zQOctIlEGxmWZdRBJKLTEH/ye0Lc6AhdtyH1taWiHPUkvI7ptw9c6x5
	 jxUAOHI5Vz4/Zn9iMvRW2fUx58RfefUb5VycK5CXT2G8g0LrJCLDaECeqv5CSD3ETG2TQ
	 umo9is53hTjrtKNAiNS0NN5fwK+EL+5j2M8GTUtmSLLNbB9gQMp0JuX/IdIj+ibh5MQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=quNn1aNzpI15uf5zTOS+zYnchLCGgTqb8g9zifI/XBc=;
	b=nvTtQ2O6SgUoWTy+3TcMAUudXvmW3S7O8cSxQaQSFESPhD4vPFyij8e16wB89ACDEa4g
	 YLU3sHBeha+NmG8acWJOtL9QOt5QI0ZU0ffOF4boUXRcA6nXjOq5Bn0zHnLREh37MoIpK
	 B1UQJsr6y2hLB24o59NFePEcWY9FVbrmbdTRHJ3VbVipZsJGh06qS13/JQ+zvCiLAO/AA
	 z7VaCXkRG6y4t3ybW02A2Z1Q9tgmEMKnq14ysrLBN3Fb+m0xnI8PrYX3coh2tGGFh8Y/v
	 B/2OckRWu5pACZdv7t4kuPBWc7LDbalOztfI+8wKfCyGOuDjRTmR9/GMmdnbea63SBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW0r2lP9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 644EB606A32C
	for <rcu@vger.kernel.org>; Thu,  3 Dec 2026 01:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 644EB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW0r2lP9
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so126459595e9.1
        for <rcu@vger.kernel.org>; Wed, 02 Dec 2026 17:41:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796262102; cv=none;
        d=google.com; s=arc-20260327;
        b=aHUypCyKwez7y3/TxBQZSaIPvWQWMcDZoGbJatvy9lDlYR3QQosj42F86os3MdaQuz
         e/iVCoHsnhHcQWmYs7lA+5TlfObiFMvPikO11RjZQYpq1RMfSBUYkHs44wMaKMoL2fA7
         27oF4J/1mvSDircE2iz5SHytdJaHlYySmJMhAZSFFhWxp1VJf7vzSSVLszeDaSP8L88m
         Ogc2N6dny1QX4zKj1axjO0IwLseKDUmtLFxNy5AAfWAy09jqSc7ebDOLx3z9dbwscCbo
         lZzfb/5vDqUAqRNh2jCn+3RZENZpnEhKwib8hDYvN+yNEY03TXnktDoWOg6uuJWYDenp
         d24g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=quNn1aNzpI15uf5zTOS+zYnchLCGgTqb8g9zifI/XBc=;
        fh=hXzQ94hpuXWTyzE9MivgR78XzPJEsZJi4+45JkDJxZs=;
        b=Rm7dtW8BfrlVVO/VW5SGniT3lgIzBEN2udxSxW3chbUqIohz3my5DmEdUPNqkqB+hK
         kmFxzjjaWIGCDxRd5yFpdHOgelf1Lb1H4xOf7aW+wh3nuR4ojgV+CzOUVpJDC4wN7xqp
         5lP9sCwpsMg60sflGk7AVPM/saOiNKYRiJbRIpWqPKWd8KB65r9glXamah4Dy5jIpxo8
         9PV0BR95zlY10bw8XOXrgF4u4PhtHSaE7NaPhquGqu9TUj2iGE1qTQM0uLWwlGpMgIIU
         fyT0KV/P7whYBrP1z+0+D5fNP4fKwGzx7EoEpMAKQCSvaMVTuikeV7a+7D7vRcbyUDHC
         TwXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262102; x=1796866902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=quNn1aNzpI15uf5zTOS+zYnchLCGgTqb8g9zifI/XBc=;
        b=IW0r2lP9mIdI2bHeuHcQfJkwh/Vw9fPPzPqdZXF0FZk7P37ba2lCXh9RjLW2cPJdso
         9ohC6DxxxbrtMJO9DHPc60bnArS/YFt847Hsm83f2IULpK2IezE5qmUlqpZiFmTqYGSO
         F7Oo3cIPkFXEpEyG96/c0G8GYZ2xkfT4qzS1HQDRlFr+MmFgebU/ZSgPnqyGJwoJGFbl
         5a2z5MBWGBi6OYdxUCqBr0SCmY13/KuVip7Bp56AskPj7V/iY+er9gWZ9ToeVU0zP+bQ
         RMVSepO2fBCoXu/xd8GdntBYNDG094ztOMfYjIizokKdziKkfXHT5urT7JCKL7g9ekC1
         qZAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262102; x=1796866902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quNn1aNzpI15uf5zTOS+zYnchLCGgTqb8g9zifI/XBc=;
        b=lcxtUS5rZTpJGyVCd80Chh0OiMujZGjaF9Kp7HS+XFjPGAIsyeHxBaiA2USNxrza0n
         /fYa3fB2y9hzRO4RaIqV4949j6KPqXRZbijs0FNefo8CPmIMH+lby/hzhpFAnuSx2QhX
         GpnJsz/xW3lhsmaUpoY7Ox61KNbJT1v1jt30/KN5bQ623KSPGZbj+EUHumw4UYCxL0f6
         VkrLdDNC3tuDRINbg0H3FygJ3Eq5M9JKrWRx0E5t/wxZOtHusaZGTCZcTXX8qd5FSX4w
         uNXY/6Ze5ORnTktaMT4Z0DfkRfN3oqrfopDUbLCqjmQ6jDTM+hRGxCDaAYnxv1Ecu7oZ
         QXFA==
X-Forwarded-Encrypted: i=1; AL+hErF0xSJCYdviyDBvHrJsXzPzp8PbcT56Qi7I4IyFHjncOAqJ4ZClxAbALeRdzBqKzBkMufc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Z96uFui3IOnhGLOyg+Zo4H74jCZUt0b/LbplYcrP8jLC2J1u6
	jauk6JJ+l7g9V6vThva1PjjHRmOAiMnfAzXn+vHRTVXRFCrTo3uOrIIv4FmAUFHx389dhDh9DC8
	B4igVU/+fjieazj4gs7roRAWn+ihVdSE=
X-Gm-Gg: AZFdTZc6Poydc2LOmM0f3oD41YRKGVCRZwimo+kCS4iwx8fLAo2oLBOIlf2pOQcrWDg
	TQL7G58GghSROjNle21cRW8j1xO9ISKb0torI4P+8atyRCZQCXMCyHThsHDhCl+XM9cVRJf5OlN
	5HpNYAqRDvytSYH1cIn1PNhnORo7k+ELX6iPlCdhlxSI0tUUkOYaA4pZXQocSXf78AOvjIlZS3Y
	wxzoRX5kP6uRqu5Dvxb29CSDY3jVJBpj7yaaOu+1IlD36CdJyNA/U9zGRpscU3RlBndbSqskdH+
	cPcf9y9aj7ryBL8CS7H044L/w/A2A1FOX5dkgZ+ALs/cfRxZL+t+5cstWth7TqFkRO4wQ5WDtBw
	THyqeT52jWvZ/nNwtUKzhkYay4f2VaWmDTsQneQhC7LVbA9gB+fQ+LuBiGrwSJ41N689lswVYTg
	gi+/u591eFeCYGdxutRw==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bb88938dc9mr871632325e9.31.1796262101178; Wed, 02 Dec 2026
 17:41:41 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128142729.3756679-1-kunwu.chan@gmail.com>
 <20261128142729.3756679-3-kunwu.chan@gmail.com> <f9578a29-46c1-464e-9861-f3967a00275d@paulmck-laptop>
 <20261202174020.GA4092025@joelbox>
In-Reply-To: <20261202174020.GA4092025@joelbox>
From: KunWu Chan <kunwu.chan@gmail.com>
Date: Thu, 3 Dec 2026 09:41:30 +0800
X-Gm-Features: Aa3M54pogr2jllm7FnBzMZ_9GoeaRBFRYRZ6gY07SIARKla4X-qOgZK6xFRmRrI
Message-ID: <CAN_Opa_3pbQ+BLe6szQivqbUPLJ0RuGpCbiRj+_dh6broMJ+3A@mail.gmail.com>
Subject: Re: [PATCH v3 2/7] rcutorture: Require debug_objects flag for
 debug-objects test
To: Joel Fernandes <jfern@kernel.org>, paulmck@kernel.org
Cc: dave@stgolabs.net, josh@joshtriplett.org, frederic@kernel.org, 
	neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com, boqun@kernel.org, 
	urezki@gmail.com, rostedt@goodmis.org, mathieu.desnoyers@efficios.com, 
	jiangshanlai@gmail.com, qiang.zhang@linux.dev, linux-kernel@vger.kernel.org, 
	rcu@vger.kernel.org, Kunwu Chan <chentao@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Makes sense. Thanks, Paul and Joel!


On Thu, Dec 3, 2026 at 1:40=E2=80=AFAM Joel Fernandes <jfern@kernel.org> wr=
ote:
>
> On 12/02, "Paul E. McKenney" <paulmck@kernel.org> wrote:
> > On Sat, Nov 28, 2026 at 10:27:24PM +0800, Kunwu Chan wrote:
> > > rcu_test_debug_objects() checks for missing callback and barrier
> > > operations only when ->debug_objects is set.  With the flag clear,
> > > execution falls through to the test even if those operations are
> > > missing.
> > >
> > > With CONFIG_DEBUG_OBJECTS_RCU_HEAD=3Dy and rcutorture.object_debug=3D=
1,
> > > the trivial flavor can therefore call a NULL function pointer.
> > >
> > > Skip the test for flavors that do not set ->debug_objects.
> > >
> > > Signed-off-by: Kunwu Chan <chentao@kylinos.cn>
> >
> > Nice, but one issue below.
> >
> >                                                       Thanx, Paul
> >
> > > ---
> > >  kernel/rcu/rcutorture.c | 9 +++++++--
> > >  1 file changed, 7 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
> > > index 67fc770abc102..1648e6369d809 100644
> > > --- a/kernel/rcu/rcutorture.c
> > > +++ b/kernel/rcu/rcutorture.c
> > > @@ -4774,8 +4774,13 @@ static void rcu_test_debug_objects(void)
> > >             return;
> > >     }
> > >
> > > -   if (WARN_ON_ONCE(cur_ops->debug_objects &&
> > > -                   (!cur_ops->call || !cur_ops->cb_barrier)))
> > > +   if (!cur_ops->debug_objects) {
> >
> > Could you please do something here like a:
> >
> >               WARN_ON_ONCE(IS_BUILTIN(CONFIG_RCU_TORTURE_TEST));
> >
> > This allows us to spot this sort of misconfiguration in things like
> > torture.sh, so that we can fix them.
>
> Paul's suggestion makes sense to me, I have proactively applied this 7 pa=
tch series
> for v7.6 for further review and testing. Thanks!
>
> Don't need to send another iteration if this is the only change for this
> particular patch, here is the final patch:
> https://git.kernel.org/pub/scm/linux/kernel/git/rcu/linux.git/commit/?h=
=3Ddev&id=3D46640c462c609b28547d1f41a40c43640bc4dad7
>
> thanks,
>
> Joel Fernandes
>
> >
> > > +           pr_alert("%s: %s does not support debug-object testing\n"=
,
> > > +                    KBUILD_MODNAME, cur_ops->name);
> > > +           return;
> > > +   }
> > > +
> > > +   if (WARN_ON_ONCE(!cur_ops->call || !cur_ops->cb_barrier))
> > >             return;
> > >
> > >     struct rcu_head *rhp =3D kmalloc_obj(*rhp);
> > > --
> > > 2.43.0
> > >
