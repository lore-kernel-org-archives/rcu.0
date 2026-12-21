Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797833057;
	b=n8Vyx55RVkP9MbmLlZ9934UUQ7puYCCBzOdeJKvndVTIs4FVyYjoGpy6Lw3Z0uC2qJlb
	 OWI0Bmv3nIoglaSRKS1+eblqYFThxCbO0Tiw67PgZfIGHwGbqcxYPSjsUCavXVJ/mrOXT
	 cT1yytJAAFy3TYGvN4uRBmJbNWN0f7wBkm+/B39fg2rJ9a5QrNeGvTT2QyneXgsFSlnbI
	 PLJ/blozoYorYc79NKJf+kiYItkdTPm73wCiWx8yHHc7jr35VT7rS364HDaTC21nwZdkm
	 +ZydzLsywPUkL7gWe4qwGxqCUN33sQ6Fqxqq2I1AcJ7oKX6xXPlBzj6gRdTCSujHU3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=2Fv4XPIFATj3ulCxgETZQomUAtDfLaCl0+OTmRzFUHM=;
	b=mT/xKncehaNG5tAgKIVCn4pPFWtJ0VrLjrsLfgTp5fA2ObZzaWmmOky0nIgGP2zjXwYC
	 /WSYyL1LWp8U2nxPDllDQY078ViEz069xC1sRVqOHJiileomZ6qnWyCO2zbMfextCZUEE
	 9jiIW1pq3e5FbNSVV4Wqdyjua4RqGA8q91NKhkRMV8r48HWxoFDh799QCyxzujM8LL1Iw
	 PhCuBLzg/9CT5tULTyHrHcu0O3RLmxh0HYS5vSwHk3kXd8FaK4Brsi7nopzZBeWAI8P3q
	 7SdfeJlNgIic1SNf+wefbr++qEQ8P/TDHk1Rn2sRqnPjPG/ieMuTomVOQus/HtKbRaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwEFTqT9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00051606A333
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 06:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00051606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wwEFTqT9
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-85a5455bd3cso2239728a34.3
        for <rcu@vger.kernel.org>; Sun, 20 Dec 2026 22:04:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797833056; cv=none;
        d=google.com; s=arc-20260327;
        b=oA5h1GIzheCQBpDC1HvHBznxN5scatdJamWiQOSVc/nt7AAEPGSdtCz+xQiPWU6iJM
         PA87Z3w/Yy6PYV5sDaOSo01wOZtpGj0mnaxSHqi2ZjXK4+iXuJ+D4Q76vHXg8BHgIvcm
         anBPD64ggH/7fgs1JQ8gbByY32yxkyrCwkd8FsIj/3wbd8K7xLjcGZhJ8D5N8DuY3fhO
         phrH+tx4/Puv93/AgVtAzjeY9iGNQ7UY4IXiI9fh1PXwP1eeXXmhnvIbIF0T5zn9Yfje
         fj2dKsW//EHzPlwIyEM8T0adsnX56BQvJr4MQi4uSOWGIyrEBcnm1xlnhPy9NKsNVdNc
         yPcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2Fv4XPIFATj3ulCxgETZQomUAtDfLaCl0+OTmRzFUHM=;
        fh=IlTN2msjNQqjuACw0REBBNbH+OQrXZQqw00BeNmjv3o=;
        b=Z7SqvpCjpYx+0xH8nnKFHDGRleNgDaPT+Pq31dOigJae56JNxC9UVZXW8T9OjwVL8o
         33R74+dsOl/nB4kgu9QlxdMspBW1MVQzyWU14KA++9ieuNSWfrLeFSD6VabwAeZh22eW
         NS8nphjnckaKvci5IGdKeKOaoWu6HyDVw73wAFkhIwJocJaKZWWwu6GR4PVM+4qREnk6
         OLYACBXnTZpyc/1sZosI7ZD22bWJcn3EnHqdU8Ud45oTIMzf4vuALSijyiitxBRWJh8x
         wqd2csbO4zag3iA2J7qbaezB38NBZVX5Gj6ys85mO5busrHjLbjOwsUvLGUcM/4CVOET
         bJfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797833056; x=1798437856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2Fv4XPIFATj3ulCxgETZQomUAtDfLaCl0+OTmRzFUHM=;
        b=wwEFTqT9YA2tvi2+LrIJo411mz+D/qPWWQnpvG3LNImdlqfLfsL8LP3Cwu7lXKk0TW
         l3OvXNU6waDRscAAoETjngS0jq6Ts52FDKbOavdQjHpKpaiuYRkeOXBvwt0Ch4jLwr2G
         goj8Qpxf5temw8tVvK+WksF+bD1sHZA4Npr7h96KOVlyTDrS9EdyVvGVGc42MCoqFhky
         6IWNUToXDcCkSz5GOXWiTz17qvmlAYXP3UiNNSsD2TSaAImOzJLCcHVPCSXnw3Lnkn6u
         44VMEAu0r8b1EWPi6+oF4K4Go1Vk16FF7DZ7jVbHcr0a8tQQkd5elfcf/o3YbOiM3VG+
         yNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833056; x=1798437856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Fv4XPIFATj3ulCxgETZQomUAtDfLaCl0+OTmRzFUHM=;
        b=GoZvZaFMGNFvSuzrksfQ/bYnO3cClGfuexSiEXIFYybH2hc2ii/q6tBK2Oh8XukK89
         OOPBAJEPyH4U9b3mhxfMQnrptuEQD/wGvTkpa0KC2OU8tAusJhcl1jgIMjGpS4yGn+Nt
         fN0rQ22PMNRbxLJ1/6HaMo2C9dNjTbJw4qttV7rWg3IaHv4vni4aBKwO5XzcJGC+xZDb
         IbwGrXFe2nYXt1po2U+bQsHIl6YjHS52oL2lngtdygcliXoGwINc9kpOE+vVt0jseoGC
         cyDYJFn9xwFTANRV3oTHPCeFWIlcDYVElg6XFpwWq9rDxSf2aObwteG5yrGJ+T+UwMy1
         2hKQ==
X-Gm-Message-State: AB4q+uEjuZvFFDxjP2VD9e+Xs4NGwlXyijW1bcqxgYtm3XrS6pIknZuO
	QwfGe61ObJJ3LC7EcQX/FosXe7jNz8kaRPUk5/W0XKGRGRFd3Nwci7WSg3wpzSGC2kTjpk+oHuF
	E3xktfOPCx5aHx1Qzf0pSQegYVgi+cHc=
X-Gm-Gg: AZFdTZcHwr+oy3LP/lWqiwph7N0XrMqdOqj/iYCDJnXVjcH+6+PLzt/OkSXtarMRvgG
	woHz2oFR1EZtjBU7UPohc2/chT4MkRFXReFX6JgIgru15yYiQF30vlSfhTpziryxDTJJDOJNHCX
	gOadPpEHBcYwdCZ31WJsh9VGg8w7ejsyKoVoIbGzafnzSO4oqMz48KjfRDrBsJjRU0CpQGz/imK
	QBj1xPJgA9wB51DS/JD8U7CwkTREfqpPmCsHQAuw7WTEu3baz26HTNKqu3rzwpHMMkxav/tReK1
	Yspjb4Qv6NZfM5dBKJ+E3Dwd18teGEyWpP4gf1LgQMge6/xGGrvPJueosbDcyS7kR0tamATUXje
	UCt+d+IzwUklsO6rHPcdALG3hKg22E8R/EAK8NPAghX7N5ba1ceRs/kGq2jS0Indf3b3oJesKHG
	MZdySCghWkNMya4UqkAiEirNfbKB9opzw6XNHgqdVDn2ke
X-Received: by 2002:a05:6830:b12:b0:806:9a8d:4b9b with SMTP id
 46e09a7af769-8664ba5c24cmr5143754a34.15.1797833055910; Sun, 20 Dec 2026
 22:04:15 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220204727.38323-1-mikhail.v.gavrilov@gmail.com> <DNQ0PIJFLBJ7.2FMXHO2ZWM9PT@alps0.migadu.com>
In-Reply-To: <DNQ0PIJFLBJ7.2FMXHO2ZWM9PT@alps0.migadu.com>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Mon, 21 Dec 2026 11:04:04 +0500
X-Gm-Features: Aa3M54pfUMnGK0EPbvMRfFXZnmnarq1bNVYMP_KucoDn2Rca5IHiR32WgmNCO0o
Message-ID: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com>
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq batches
To: qiang.zhang@linux.dev
Cc: rcu@vger.kernel.org, "Paul E. McKenney" <paulmck@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lai Jiangshan <jiangshanlai@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 6:25=E2=80=AFAM <qiang.zhang@linux.dev> wrote:
>
>
> Maybe you can set rcutree.blimit, rcutree.rcu_divisor and rcutree.rcu_res=
ched_ns.
>

Hi Zqiang,

Thanks for the suggestion.

I repeated the QEMU experiment described in the RFC with:

    rcutree.blimit=3D1
    rcutree.rcu_divisor=3D15
    rcutree.rcu_resched_ns=3D1000000

The effective bl was still 10000 during the callback flood.
The FIFO thread woken by callback 37 observed callback 10000
when it resumed, compared to 64 with the patch.

This appears to be because the callback flood raises
rdp->blimit to DEFAULT_MAX_RCU_BLIMIT, and rcu_do_batch()
uses max(rdp->blimit, pending >> div).

Increasing rcutree.qhimark to 100000 as well did help in
this particular test, but also changes when RCU starts
taking action to drain the backlog.

As for rcu_resched_ns, the minimum effective time budget is
1 ms. The entire batch in the AMDGPU example took 975 us.

My intention was to preserve the ability to drain large
batches while allowing an earlier exit when another task
needs the CPU.

Did you have a particular combination of parameters in mind?

--=20
Thanks,
Mikhail
