Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798180284;
	b=PIx3E+f65YeCDj37B4yTcVOleHfDkvvY+JlMa8CkNYfjOZOvJMF63sN/87imMUyHwuJG
	 0D7OwDVXAC0ukrzJcIxAY6cYq/J+KtjaZi+CsE2eCgGNeoHPZGVSnjwPG9gAQ3/maRkdq
	 +2iJ85M0yeXJyfQqtNpR266l3vslZN3EtnC3B5UQFZej8if7CToZ3P52m+88dmLAvNHcY
	 mlqQnfLHYC4sRrFNI4AphEFVeAZSQbmJZ8GvKOQ3OwkT2/AhMuZlcFszXQYkG3c41kH9g
	 eBYiUmvi73kb0IjKnO5mRjbnUMK0msWMHG2fn/zVuk3WF5w3Oqe076FLfFaF5Lm3J6A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GM2lgG3cXWoq1NxzTA0swo/w2DGNSAFBk/hUF/I5u0g=;
	b=M4NVeHASZV9ghZYgAnz1eBhr+o9UNt0y82dZOd4KmxyFSX1d8IufiOu+qrLQr9jjP9fb
	 Iz2COdN0Et69x/uFaT1mRYBf+O730oVAKNW9WaleR8drXkStQ3IKFmypnor99biQ2kuuv
	 XuDpUoKYORdZ8/tqWZwTsjKWJQtOREPwzCu/MTwMxu/WZVXF0DZOtQDGARTRBHYPodcxy
	 OB2VQCXQ6TxZx/xEywHH514PFggjjZZ2ZgW9BRScHHxRgSoyUuUJPz0jPAYViUOM8i3ww
	 Ibe7p3rgFivqM5MwgSFjPdS6lAKDQmDbQFL2bUfpxH20ZHNW7v0uYIYuk4lJCuTx3pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gkLha/hG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33D2D606A31A
	for <rcu@vger.kernel.org>; Fri, 25 Dec 2026 06:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33D2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gkLha/hG
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866668b9765so1559330a34.3
        for <rcu@vger.kernel.org>; Thu, 24 Dec 2026 22:31:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798180283; cv=none;
        d=google.com; s=arc-20260327;
        b=ZAT1GFnLGPyfreDR0zW+H/+tb7E8wUYXtXm1bmTOZ1tkdpSgqEbPLA17uZ5l2nlujS
         U9hmXqVnWeBKMLp16pGO8RsgPGw8pAPpBm4Q/YGANy0HL55UxBG67WV8wEEqUYS4r+W6
         RQ/HOjU/JYG8HMDtVV8WG0R/A9McJnIlqC53K27CqHw2S1aCLSIJ+CmA82QdLx8gkN6R
         AIpp3q+HjB5DzRxkh+axgqva2tIhtz5LEkWADLu+wVg1OrirbXCzONgaNTNZHfB5nq+z
         bFxw2flAgQzg/pUtRCPMgo9X2+t5EBxGH6CooCXWw0+yoMl6WkX4B1Uqe9MTNZzb9fsD
         Oe1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GM2lgG3cXWoq1NxzTA0swo/w2DGNSAFBk/hUF/I5u0g=;
        fh=o5YntsNEvncGy5hea9oAYXbWzR435arRaKoiuL++uAE=;
        b=D5tbEwagdpoiXr1IuC84P+p+c718o0uu1/io0NW2p+yjX5wZ5tQbB2xQAwVs3kaUWA
         eqm1FDOSgBhhhuyg0ut90a1reCO5IwhtlfHcecMqL3atZjYdzc0Y/PdWVKeHIyobusjn
         lEFKX+nZXTCpUcy7dsDEP1f4xvrciqFYIA5wKuVpA5XqzL/c7oysnViEwysTtsP9wSur
         RO91afgQv0yuIgo+Yn0stoE9wuFvyepDHoPnmFara34L1aVyUnsYyMLNqNJrng9PVH5D
         qxKgHVV4ea9Q1DwqmuIoC9JuL7Ji03ugjOhN/aZVsk7M+oXa14O3YuSzxyZHSC0rNtH/
         I7cQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798180283; x=1798785083; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GM2lgG3cXWoq1NxzTA0swo/w2DGNSAFBk/hUF/I5u0g=;
        b=gkLha/hG07mUoh+PYkfYdcBFY5VnQCI2TSlzQ97/ez/9CHRrZDX/jsH3U96eX8QgGy
         iVZrzg7DdWfX02kaabBehfLpFEBe24JrXvFe5UjEtItBnZezS8C4rJJtE3gjONTeorNV
         22H/bNhm1LXehj1zAyr+BV6b11ZybsUu5kUK7avi4CepaZVTmVyiKnJD/TzQz3oV+68t
         PMB5WsKWT41VwMXtdJYUHRAn2qhm0Ypmnbk7qKZ47pveanpC31MArr5yDKVUgRZkPeI7
         97ZnDIajDhNer9kp0MSXNGxdFC0J7apX1NEei5kpCy3izX50qk5Ho2d68af0ZhRj4eD5
         FDxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798180283; x=1798785083;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GM2lgG3cXWoq1NxzTA0swo/w2DGNSAFBk/hUF/I5u0g=;
        b=lJBPhIdV0ppQjc0ADg9H9PhTBYTNDSzMt/YUIA8q3FOejRFQaE/GNBFiwvY635/gVd
         o6aNlX5+yPrpEduNQfNhChuDyAe9hz0h3vxvTOABzTSOUC3LfqJx1JIoHra6pgq9BM8b
         NfaT4YPXJyoFgJbb6jDLDyhcqkeu271K7OobeppZWZFM986z9mVpAlUm2qaQSkTvCh+R
         IJ0lsjDWvmcwIbQCMp/y6yYpEkl58Z+wcQFmZGFHYnKa4APKhkwz7KVfo+QOZjizlEQU
         cL4Qjy+7J0ex8uSPnm+QA4VePLm1ETS3TfpGe7oWN2z2aJXeaOGiDvHZNZFda6Z0oVG2
         AHOw==
X-Forwarded-Encrypted: i=1; AL+hErHfmPkKY012snx6+qXTBb6D6XiDAfqnaBOskB7zuCoixdPKWjXk8arh+4ewtg8nAb5udhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE41S/qoRjlinKM2tC7R5gdpnDurGcaXauYYSsb0nCFe9tSYmRp
	8lAjTn7S9LvodgSXkLJixX79Sxc6RQYmkydwlvISl8gZL7PN3Obb6omJSuVokruFh9rn1zi3Zlx
	VODIZ8WVbRpaxYba4ErantBSkCfpJzeY=
X-Gm-Gg: AZFdTZdETvFSgtNrHqeVXSGI0/y9e3uUNoCb8LnbfDsy8vwL46bfefm3Aw6/c+KNmff
	/qSqfAE25YrWoxy+M2/K25xpodwDWfoA3/vmdO/6ORhp4k1AfsslllmZn94mvigpVx+5jQOd1Yt
	GcQgeHCmfFJEKpt2V2A1yMYQ/nA6MMD0ctJLntpxCTRjh/ap8d6vKebFzrK5XyC8aI0CmDR4pU9
	rxQTGXh0JnZFr4YMwF1dKBhSyI0RdqhWhC+Ie5O3TIFtYnI7XOnh4W58jay40gV4M09FTPKSPFg
	eKcUy1K1y3gopS3z9rVIvCW9EoIIaqBMlDOHb30rwYgqa2jPwFpC9RXMW05L3NhenxtO4Q6nVMu
	twCxe2CsUzRl1M1nat36+3yNO/aY5vb/q49VsBzu7H2o9lm6VZNWdI2a86W791aQ2pR1VJLGd4w
	SHXuvJKcuNxrcszQF1PdH3CgXCpPr5aPETbPg2iLmhPVvc7A==
X-Received: by 2002:a05:6830:2e13:b0:81b:864b:7f02 with SMTP id
 46e09a7af769-86683ee46abmr9001587a34.2.1798180283149; Thu, 24 Dec 2026
 22:31:23 -0800 (PST)
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CABXGCsPuWea=e5r8EJ=gDstENbPNUxdyoVAWqQ7d259s1SM-7Q@mail.gmail.com>
 <DNQ7SA5GLH9X.1RQHMSYG5UXKS@alps0.migadu.com> <CABXGCsO_4gEkRERQpLub0EsFV1ScJJoBseHp9C=cjmovQ_6UDw@mail.gmail.com>
 <b37c3e9d-0f81-4b64-a9c5-caa954b042b0@paulmck-laptop>
In-Reply-To: <b37c3e9d-0f81-4b64-a9c5-caa954b042b0@paulmck-laptop>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Fri, 25 Dec 2026 11:31:11 +0500
X-Gm-Features: Aa3M54qZUP2fQq4d6HU8s8-Ex7ditn7W4kGtGsCqA61TYPP0lsUfMROW2MoX4-U
Message-ID: <CABXGCsMj6aweFZ8B7a87S5xUFqScYGsgPfqyBoPP8tZvQ5zG3A@mail.gmail.com>
Subject: Re: [RFC PATCH] rcu: Check need_resched() earlier in softirq batches
To: paulmck@kernel.org
Cc: qiang.zhang@linux.dev, rcu@vger.kernel.org, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lai Jiangshan <jiangshanlai@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 8:01=E2=80=AFAM Paul E. McKenney <paulmck@kernel.or=
g> wrote:
>
> Another possibility is to build your kernel with CONFIG_RCU_NOCB_CPU=3Dy
> and either also build with CONFIG_RCU_NOCB_CPU_DEFAULT_ALL=3Dy or boot
> with rcu_nocbs=3Dall.  This avoids any sort of early exit, instead allowi=
ng
> the scheduler to decide.
>
> You may also use the usual tools to influence the scheduler's decisions,
> for example, by binding each of the resulting rcuo kthreads to the
> corresponding CPU.
>
> The penalty is slightly higher CPU overhead for queueing and
> dequeueing RCU callbacks, which in many cases is down in the noise.

Hi Paul,

Thanks for the suggestion. I tried rcu_nocbs=3Dall on bare metal and
pinned each rcuop/N thread to CPU N. I left the rcuog threads alone.

I booted the same kernel (19ccdec18fd3, CONFIG_RCU_NOCB_CPU=3Dy,
without my patch) with and without rcu_nocbs=3Dall. Four AMDGPU clients
were updating GPU virtual addresses on a Ryzen 9 7950X with an RX 7900
XTX. A SCHED_FIFO:60 thread on CPU 9 slept for 1 ms at a time.

I matched two SDMA ring assignments across boots and ran each for
five minutes. For local sched_wakeup to sched_switch delays I got

                         wakeups    >=3D 250 us    max (us)
  default                 593853          392        2232
  NOCB, pinned            594140            0         109

With NOCB, the FIFO thread woke up and ran before the end of the
same callback batch 3179 times. That is what I was hoping to see.

Throughput averaged 209510 vs. 209963 VA updates/s. The changes for
the two assignments went in opposite directions (+3.0% and -2.5%).
I can't resolve the CPU cost of queueing callbacks from these runs.

In one NOCB run two VA clients made no visible progress for about
1.6 s. I don't know why. I kept that run in the numbers above and
repeated it separately. The pause did not recur, and none of the
297071 local wakeups took 250 us or more (max 234 us).

This works well for my workload. Do you think it is still worth
pursuing an earlier need_resched() check for the default softirq
path?

--=20
Thanks,
Mikhail.
