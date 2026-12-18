Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598208;
	b=fKGedNzZ2Dor9q9wEkm9NHK0I0fawirn5N+kSFMo6nEKIqq/Q/Da8/oysjzeRKgdJCBP
	 f9D9QV2Tr4KmLAmHvYHpY9XkP51IE61oy+nplogS12UvHHBA12nzxGWvRY2raWNnRPcrX
	 WT3l4qrggPNVQ7OVfdJzDrEuXBGNauwRWWSlE37Z+BXPMJ9cF4AkolNldGvdrFHMI4iNc
	 piZfGPTiFPRP2/6j7d6NXPkPQOxqfTKUu+glah9uIRJW6Za9vui8F8CXD9Mn8O99ZqS0a
	 Y1KqJXPy4sZQorcpBVAuLjcYW3Ycr0LX8gx92oPhmZOp+GYhcLpnlOj/Jb0GBL9EvjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598208;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
	b=Ez0Vm8QVL5kmFYpmrmuTJARBVCf9fkv8bXpmIGzBMHVRNjdGuP7yqAwW9nnNgq4U35c2
	 tESz1dgeQv1zh0afRbDiAp3XQSAaOBITmIywRVSIVWTtdspQC19479Le/o5lvyMQEjOTW
	 Dy+ywav1/KE4X6bdmphkcoXvvF+XBR9QiYHEZpL4CUjHblgSWta4qOw0sJEZN0jNuiY0p
	 5GdYAV25JhmQCf+l5Y6UZ9WCpKPNr9Dy87CWHI39/buDHH6fyEs2kDCDk2nL14f1BQL2c
	 Iduq1fDFGUOwVj8ytf/AMVDpEbs2KfkBG1CAmmgQx6eIIBqfgaSPJ7UKmWE/BacOazA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkcTLqMx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=c6qpvtKY;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70303606A682
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 12:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70303606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CkcTLqMx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=c6qpvtKY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
	b=CkcTLqMxe2vBfkXkmGWA6rfXZCoMA8L4BBygF3yBLlgYjJ9GKh8qATt4Cnz+dabkia1/Zy
	/Hj4A0ZyKh0+zYH0KSrzaqRtIvJPmqu4vX0fW0ugauHKkhYXAaYEtgI6nw48rZ1wCQh+Fu
	09Dyi0qoqSrrUtejG9OT12mHzlKrNao=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-161-0CwO-jWCMzeTQxMP2moMgg-1; Fri, 18 Dec 2026 12:50:04 +0000
X-MC-Unique: 0CwO-jWCMzeTQxMP2moMgg-1
X-Mimecast-MFC-AGG-ID: 0CwO-jWCMzeTQxMP2moMgg_1797598203
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bd98d7bcb3so17322425e9.2
        for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 04:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598203; x=1798203003; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
        b=c6qpvtKYdBVl1sFbVbCZQi2uBwgIJyZZOeganBrijtFe3MXblbMhj55YrOuzWXZes1
         r1oNmyRurIketv/IAlYhKuNsv3kYkdayCIN9VguGyQgix7I2V+6POY/V9fAGpBgNyUt/
         ZNhOewx504FBqoF/6iHUEvAPbGiwQ2FFy4a6p5rBRf0R627f31makI/n8MG39+65A9NC
         7cvuPKnj3drh9MTQ48u0H1u6hkwZw+eEAmOfrOgUWUNpg0SDSkTnacZdRJlTeSL+QKxw
         Wlse1cuq1BeaLCfNroE06RHS1Nqr7TbEgaWHoSM/mk7n2Dui7LXKxQlHSGjbXCgNuXdN
         3LbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598203; x=1798203003;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJRRNQ40nVVN6K3+rAsWcqWlcnGWzWrOrLy8xwIX0P0=;
        b=gPp3qmsVJxuWj1qmA5sHQ8c4bdf0Lic75o50UMYQQmReC2AsrxmCgw/hSkpYdx4HSi
         y77EZF7cCGVAg+ZadPUQkkIs2ytlMXrsQ4AJH34jzvhhf+syUrl760x/tRjydwAaTVVr
         MB43491k0tcpCwLO0R30pl1t2Uggbd1lECUTQyVaBxE/dTWU/2LADLQpdWOGN7KyeRfG
         +OtdnIA28lU+h2pw7j+hjVkF/HKzdvblP73VwN/umUEei0+/mz4EANEXoyLOp+UsMpXx
         zLQKd28F+87W3w0tC9tmuDMPuXI01Er53n2LbgRHsUckuTbBCph18WTAaieU5v+9xRGK
         RyIw==
X-Forwarded-Encrypted: i=1; AL+hErE8V10j5ljOUfClv9lG67lz+KTaoHagRyGFVvAn5w+YlaB8ll29spX4OJ1n7XZUYULi5sA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGS4qEWglDjbxfEmXAqKb7y6mbABWz0/+cHX2aveU7xo3U0UabC
	hgGGs1OgQUqLN2iIA9gIxoqTCBAk3PRsDHHaaIbSQbTwK/GL0yZ1J6yhmIPvGGP8340TtZYE5Az
	97kzdBDzEJzW55ph+iqQTxEl1YyxenW827rxHxmO26DHCy/tMUmk8Ug==
X-Gm-Gg: AZFdTZeMgMrJ6K2SPNKKhPDlgopQGOvASJ/y1XEgq4CDROg9E/mfj6y+JU1agcc2mEW
	wth2DyBJBhOshrBGPgcF3ZanYhhDM18pcaSwEJkZXIM8KsmAZDVOhpRxplGeJEk0ae0mGAYbTJZ
	Ggcmg4YIwWkSsLlItEJyM7s1t8wCuTWap1JVcqDcbPNVKUf7Pz1tGkSE0HLaTbQEcqD1k4m93pz
	RXtmq9Zdi83HZlA3n07a6r95VlRc/JwKRT1yy16Np3t4QKzLzu9UjtCetOHVyoZDCq5xIn7dmDO
	nMh0ydT3o6iKMDOuSTmspiuWII1X3dHVBw3UAWryw7flrO3tupyjfaqfJA1lZ8P0TrEKiFDJra2
	IfrhSlE7Vi3TUBzJQoE9u2s6YNTGx2FnylAlqyYteXXOv2wohp+Ikbj6+1t3RFKQ1bZASCaPBQ2
	+7lS8gzeI+1iCZ+A==
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32675685e9.17.1797598203115;
        Fri, 18 Dec 2026 04:50:03 -0800 (PST)
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32674965e9.17.1797598202652;
        Fri, 18 Dec 2026 04:50:02 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1b24sm300741315e9.11.2026.12.18.04.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:50:01 -0800 (PST)
Date: Fri, 18 Dec 2026 13:49:59 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	luca abeni <luca.abeni@santannapisa.it>,
	Yuri Andriaccio <yurand2000@gmail.com>,
	Yuri Andriaccio <yuri.andriaccio@santannapisa.it>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Qais Yousef <qyousef@layalina.io>,
	John Ogness <john.ogness@linutronix.de>,
	Matteo Martelli <matteo.martelli@codethink.co.uk>
Subject: Re: [PATCH v8 5/6] Documentation/sched: Add fairserver to
 sched-deadline
Message-ID: <ayUr90WNe9MDV8On@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-sched_dl-v8-5-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

>   A main difference between deadline bandwidth management and RT-throttling
> - is that -deadline tasks have bandwidth on their own (while -rt ones don't!),
> + is that -deadline tasks have bandwidth on their own (while -rt tasks don't:
> + they are throttled by RT group scheduling, if enabled, or by the fair server,
> + see below),
>   and thus we don't need a higher level throttling mechanism to enforce the
>   desired bandwidth. In other words, this means that interface parameters are

Nit: could you reflow the paragraph? The inserted part leaves "see below),"
on a line of its own.

With the Sashiko points addressed:

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
