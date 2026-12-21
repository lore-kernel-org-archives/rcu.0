Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836322;
	b=ZKneU4v8Q+kHoRAP3+hAdujgs0bBYkm50ToPhT3uxXzuuD0MNwafxCXHaOW4quCqboeZ
	 quY+hd+mquVvCCi+VitLSNv8cp5Unhm+yXwYma+xvLPwM4k5x6p9C4R5uCj7xDgs8U4aV
	 XRmliq0oP0xNlO64YPEJHRSOzWsYAqpNYaDJHSLpjrQ5w84tLgqk4XQAtoLEfOTkojAva
	 RQBmjeyC4a32x1Hq6c//Be9hJa2GMHwnVjHRCx0YFrty6qhWpyEE8ijUq/ymTzoHAHjNO
	 87HxGmDXILyymNK1HXrjl1Yz2t78twznPclm34KTXf70hJ+S2/xrMLxf+IBAOxVpvgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836322;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Mime-Version:Content-Type:Message-Id:
	 References:In-Reply-To:Subject:Cc:To:From:Date;
	bh=TCjMk6VxLGUrAM/ow3BbmBplW2v48kwziwp7JPgyh4Q=;
	b=Dy/xzsS+Vr9aVDNl5A+AfcPIrAFzqjzzMltGTF1XkDiuw/W7rBwgXvMBx+aUZT3MhZot
	 vAf2q+Et+qof9ao7plKtIZADHfDYEMLI3wlYjmgAlQ5T6xVVx9OEygmGdls9r9AMdpCyK
	 cUfs4bfcdUjAJeTqCTPYzgz59zlmjR0LGMBU2sYcj80rC9uxtFHpeWWh76aOx+mAvebJc
	 qvItTd0lW7gD4riBAePAJTSGW9HciHhhOSFKszJ8v4A3PkuDshrU68Ds35bu57if+F0fA
	 Oh3h++G13hWu2aOzF/9R8mnP2UfM1W0iHmVOfEShvdHoPcfkd0stRFOIXiIm4r+i5hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=amslTBCY;
	arc=none smtp.remote-ip=95.215.58.30
Received: from mta1.migadu.com (out-30.mta1.migadu.com [95.215.58.30])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D25606A31A
	for <rcu@vger.kernel.org>; Mon, 21 Dec 2026 06:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D25606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=amslTBCY
X-Envelope-To: rcu@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=PAbM51os1nNn+QUTtbq/sZgIUOpgm1o7mNOzVcIWKHw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797836318; v=1; x=1798441118;
 b=amslTBCYOB7+mu8NtaPz1LwVvdSIeZhEpqI9pKYl0ug0GJwXJxZcNiYoXhA6DtKP+QvJipDQ
 7MMSwxlJcMCreQ/K/TY+tEWEqEUzJULxUk2TzchpM6vZpCbZpTefxRAGPKWJSV9dxI6UD42mXR4
 ZPfF/jusTNBiuCS7Q6HZUop4=
X-Envelope-To: rcu@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 84af2f007d08df76;
	Mon, 21 Dec 2026 06:58:38 +0000
X-Mizu-Trace-ID: 84af2f007d08df76
X-Migadu-Flow: FLOW_OUT
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Message-Id: <DNQ7SA5GLH9X.1RQHMSYG5UXKS@alps0.migadu.com>
References: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com>
In-Reply-To: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com>
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq
 batches
Cc: <rcu@vger.kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>,
 "Frederic Weisbecker" <frederic@kernel.org>, "Neeraj Upadhyay"
 <neeraj.upadhyay@kernel.org>, "Joel Fernandes" <joelagnelf@nvidia.com>,
 "Josh Triplett" <josh@joshtriplett.org>, "Boqun Feng" <boqun@kernel.org>,
 "Uladzislau Rezki" <urezki@gmail.com>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, "Lai Jiangshan" <jiangshanlai@gmail.com>
To: "Mikhail Gavrilov" <mikhail.v.gavrilov@gmail.com>
From: <qiang.zhang@linux.dev>
Date: Mon, 21 Dec 2026 06:58:37 +0000



> On Mon, Dec 21, 2026 at 6:25 AM <qiang.zhang@linux.dev> wrote:
> >
> >
> > Maybe you can set rcutree.blimit, rcutree.rcu_divisor and rcutree.rcu_resched_ns.
> >
> 
> Hi Zqiang,
> 
> Thanks for the suggestion.
> 
> I repeated the QEMU experiment described in the RFC with:
> 
>     rcutree.blimit=1
>     rcutree.rcu_divisor=15
>     rcutree.rcu_resched_ns=1000000

Thank you for testing it, are you enable CONFIG_RCU_DOUBLE_CHECK_CB_TIME ?

Thanks
Zqiang

> 
> The effective bl was still 10000 during the callback flood.
> The FIFO thread woken by callback 37 observed callback 10000
> when it resumed, compared to 64 with the patch.
> 
> This appears to be because the callback flood raises
> rdp->blimit to DEFAULT_MAX_RCU_BLIMIT, and rcu_do_batch()
> uses max(rdp->blimit, pending >> div).
> 
> Increasing rcutree.qhimark to 100000 as well did help in
> this particular test, but also changes when RCU starts
> taking action to drain the backlog.
> 
> As for rcu_resched_ns, the minimum effective time budget is
> 1 ms. The entire batch in the AMDGPU example took 975 us.
> 
> My intention was to preserve the ability to drain large
> batches while allowing an earlier exit when another task
> needs the CPU.
> 
> Did you have a particular combination of parameters in mind?
> 
> -- 
> Thanks,
> Mikhail
> 
