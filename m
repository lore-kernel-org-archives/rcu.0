Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405918;
	b=QpCbly0QXsnikpGa3q4shfPOqQ399yJcdTMr/zx84YO1r+cK7GH6bnsq8XMHcxFduAfO
	 8odA6cWttmS0LLOheGeFiNnorwwaSwJV0WAhbfgO2QfdOkArp6AE8RGJew8vioFS5Vge9
	 JfdSjzskPPcvkfAokHfBUeUtN2pgcMOXE4bFBOhKuhUWO4aOoFMScoRfqUDXDozJ5w7N9
	 w8jTY/rh3kju0anLtM6zgUmZGrFgCca6UE50vXW22tSi/l8OZbNer9k1wx4CWwiO2M8Op
	 R1kSR98olRehaNMEveWWZ6pWqv9RNnnDkZwoV/qNjXxKHgyiLM0MJfaMS06ELgXttEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405918;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:References:
	 Subject:Mime-Version:Content-Type:To:From:X-Lms-Return-Path:Cc:
	 X-Mailer:In-Reply-To:X-Original-From:Date:Message-Id;
	bh=Njt+Ibq7GpJaejMsXUkRhhs0esJD5CAV4WHlzB86qZA=;
	b=E1oSTzNDgmoLU62ciKpZB1Bdia5ucFmcfaRqMhR64JBnU9oFUunplmmlDLpYYXdE17K9
	 uhYyYkgQmn17tItALamRBabzgyhLHDORts7h6UIi5EJDxgUCL/EGe2NWhZrGDVp9nAslV
	 WxO3NX1qew66ecVOvcXC8EsMEjURWQaMAy4DzIrC95/qR82mWpGmjn0vgtkroQxYFyP4d
	 19Zi/eTQ7oy4onggl3ZOez8O2q7vow2Vcbfz71XNmXSZvGgEhkKFsbtEfNTOJtGZkG4Uy
	 4G51zP+Ot8caaNMpRzENYVIVW5yxhfKMbyBSCTOnjFinIe/U3XnZ2g8OJH4sQ4ERj3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=esnj5WvU;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294F9606A322
	for <rcu@vger.kernel.org>; Wed, 16 Dec 2026 07:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294F9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=esnj5WvU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797405912; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Njt+Ibq7GpJaejMsXUkRhhs0esJD5CAV4WHlzB86qZA=;
 b=esnj5WvUS8ZuT/sdF6hRP3RhCQH2R1FqiOS2xMlu7kdUZVRSSFUJUx3K6uWVh8RrQFcSfs
 tTYOwVnNim2CyP7RkVbBFBRPZ6zUclFb5OKSamj5lBl1r3yXZW0CVqCJw2JwQcVAqyBRhQ
 8zH1/ugmA82S/DLK3r5zJSKKx0v1A+uU1PxAbLG/rkGHFe6Dhd0vNz5OoGMRWOAABrCaQn
 6hFKLb+Gdh7IT53Gok3rYcTKg23lDDAERzadyoaEuJmQ8UCZu0zbgZqft3ebWZKQyBpAUQ
 Km3vErJ+kH43Br46nONcLdZ7UQEUwfJtmoGSuSLDZtvBKZF3IB5sPod1DHVEIA==
Content-Transfer-Encoding: 7bit
References: <cover.1796614246.git.changfengnan@bytedance.com> <7003997a0547faef988939bcb18826c1d1749c26.1796614246.git.changfengnan@bytedance.com> <20261208092216.GC1809@lst.de> <46d1c22a-3926-419a-b92c-17d800db5793@paulmck-laptop> <20261211032049.455048-1-changfengnan@bytedance.com> <c9dbbf9f-2529-40a0-944d-b1d603e6cb03@paulmck-laptop> <20261215090414.1567292-1-changfengnan@bytedance.com> <10fb6551-a72e-447f-bad2-6e6d14ced200@paulmck-laptop>
Subject: Re: rcu reader overhead, was: Re: [PATCH 1/3] blk-cgroup: add an RCU-only fast path to bio_associate_blkg()
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
To: "Paul E. McKenney" <paulmck@kernel.org>
From: "Fengnan Chang" <changfengnan@bytedance.com>
X-Lms-Return-Path: <lba+26b223cd7+af5957+vger.kernel.org+changfengnan@bytedance.com>
Cc: "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>, 
	"Tejun Heo" <tj@kernel.org>, "Josef Bacik" <josef@toxicpanda.com>, 
	"Christian Brauner" <brauner@kernel.org>, <willy@infradead.org>, 
	<linux-block@vger.kernel.org>, <cgroups@vger.kernel.org>, 
	<rcu@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <10fb6551-a72e-447f-bad2-6e6d14ced200@paulmck-laptop>
X-Original-From: Fengnan Chang <changfengnan@bytedance.com>
Date: Wed, 16 Dec 2026 07:24:54 +0000
Message-Id: <20261216072454.2659889-1-changfengnan@bytedance.com>

Hi Paul,

On Tue, Dec 15, 2026 at 02:35:04PM -0800, Paul E. McKenney wrote:
> On Tue, Dec 15, 2026 at 09:04:14AM +0000, Fengnan Chang wrote:
> > That makes sense to me.  Since PREEMPT_LAZY=y with PREEMPT_DYNAMIC=n
> > already works with CONFIG_PREEMPT_RCU=n, allowing CONFIG_PREEMPT_RCU to
> > be optional under CONFIG_PREEMPT_DYNAMIC=y (while keeping it required
> > for PREEMPT_RT) looks like a low-risk, small change with a direct win
> > for server deployments that are fine with non-preemptible RCU.
>
> Fair enough, and please see below for an alleged (untested) patch.
> As you say, the actual patch is straightforward, but it does increase
> RCU's Kconfig space and is also provides another way for users to mess
> up their kernel builds.
>
> But if this change helps real users running real workloads, and the
> inlining we discuss below (which does not increase RCU's Kconfig space)
> does not suffice, we definitely need to look into this.

Agreed -- improving the default PREEMPT_RCU fast path via inlining
avoids adding another Kconfig combination, so it makes sense to look
at that first.

One small note on the Kconfig diff below in case it is needed later:
since PREEMPT_RT does not currently "select PREEMPT_RCU", exposing
PREEMPT_RCU with just "if RCU_EXPERT" would allow disabling it under
PREEMPT_RT=y && RCU_EXPERT=y.  It would likely need
"if RCU_EXPERT && !PREEMPT_RT" (or having PREEMPT_RT select
PREEMPT_RCU).

> > On storage servers with multiple NVMe drives using blk-mq per-CPU queues
> > and per-core io_uring workers, cross-CPU sharing on the I/O hot path is
> > relatively low, so a few percent of per-core CPU overhead may still
> > matter under multi-core load.  If helpful, I can also try to get
> > multi-core CPU-bound SMP numbers using multiple drives or null_blk.
>
> Here also, the big question is "will this matter to a real workload
> that people actually run?"  Which means that we do need measurements
> from real workloads.
>
> So, do people do single-core runs of these NVMe SSD workloads in real
> life?  If not, then we need measurements from a real-world setup.

Yes, we do run that pattern in production: a common setup in our
storage servers is one dedicated I/O thread per NVMe drive, pinned to
a single CPU core.  So the per-core I/O hot path overhead directly
translates to per-drive IOPS / CPU efficiency in real deployments,
even though the overall server is an SMP system with multiple drives.

> Assuming we get (or already have) hard data justifying this change from
> real-world workloads, would you like to implement this?  Or would you
> prefer that I do so?

I'm not familiar enough with RCU internals and I have other work on my
plate at the moment, so I would prefer that you implement it.  If you
put together a patch (or prototype) for inlining __rcu_read_lock() and
__rcu_read_unlock(), I'd be happy to test it on our NVMe storage
workloads and report back the end-to-end numbers.  If needed, I can
also run tests closer to real-world storage workloads rather than just
raw t/io_uring.

Thanks,
Fengnan
