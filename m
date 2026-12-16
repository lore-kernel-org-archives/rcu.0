Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415538;
	b=CQLl4zN5WQOWEn5GemtTzy8KCP5wePtbCI6hn8l583HlRQCF2OJlCUnG4N0brg6jWHmK
	 xdGZGD5YX+8eokGUn5ZGmJFYzchCUKf2yV0nctKi5vJ/aHhGUEBwXfGk9MklnxwJ4hmvN
	 dKnv4mJHYm5G+Y8LRLTWv7rK6rYRfX17fQVjOKUBvvCZdGRXLOXt0bKkoDhmPhUQ3Cb1L
	 eCqKftiUXicRAkljxPZIcxgVfRrHplXOow9ybXKEPc6eP/NXHeZpvumCmy4VPbDqrtcRo
	 aib03yH339GuV4xv5KnNxwuimn7w8P2xZnDwkaEYCZ5addTJk3G4zU1A/VKxKjFEGuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415538;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
	b=VTkiJEU9Kahu4y9xQVJ4GWl/B6mXKVFEM7jM965zGwy1C1eX/xxIXreHP6bVdiypEoIv
	 i9Xb5VlkdaAQ4KxBEXOfOTCB9flogc4S6ZygonA3TbWW1LmuLWPyimTMuy6cnyJ9KrbIZ
	 ppgHZ5UST+aHNKyi3TT6ef4OoFuvT0/s8VempTB/wW6+zY4jkWUZ4I+RvznFqcf6MbVTG
	 7yar26LlLmW1qMvnUBE14PtTBviInRW+GxU+vHlIEiJyxmyVv+qR5VWudDZfC/rYfp7Ui
	 8u3CClSmA9t80m5pOlUzKce6ll67vvBN7CmHH7JLMvFHO62VS9T29EgXq5uLPTIqC+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Aac4vBZx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JYUeSjVZ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEFE5606C093
	for <rcu@vger.kernel.org>; Wed, 16 Dec 2026 10:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEFE5606C093
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Aac4vBZx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=JYUeSjVZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797415537;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
	b=Aac4vBZxvVXMtQWEDen+tLkG+ePqE75hHEz3ZVuZElYqqFt999832A1xoerGFQfyOAX5rD
	pG85uKP9rgI66a5ngBc4xTdyn/OuLsGJmncr/BLzJU9hi0c3d5OezG9+Co56CznnE/N51Q
	smpD7b38IQd6Nn1l52hr4o4zZOiPUh0=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-513-G3wjk7egM5iTsigwWHOObQ-1; Wed, 16 Dec 2026 10:05:35 +0000
X-MC-Unique: G3wjk7egM5iTsigwWHOObQ-1
X-Mimecast-MFC-AGG-ID: G3wjk7egM5iTsigwWHOObQ_1797415534
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd857721e3so11843935e9.2
        for <rcu@vger.kernel.org>; Wed, 16 Dec 2026 02:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797415534; x=1798020334; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
        b=JYUeSjVZMKEMpbnbP1Fscp79miLfXzyOuFZoxBPb3CgDq9aj12m1cHkVWr6S+dSeKr
         UgLOeOo1CB3oj+GIZtC7lJmTAL/dPxGTWNvO/BtSIXNCi1yxFFvaBDnmVtJq+hNaInMM
         mtx/NrCPQy0MLbOq0zTWYSITz47CyIzzYXE46OMX3Jzvc4O1OUXQGRemlQguN/5pWpCX
         yTXZQ5jm1yHjdAHoyJD9PzK+cS1j5DyKIiPPq7fykazGaUNG/KF37iCvI6GntuvXj3ps
         tHI7obDKFz6M+RC50PcXke+ybVUnVq/9WoWP6JzSor8LB5FpArjFy0YwW5+BiWFJQ2k7
         o6Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415534; x=1798020334;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TfXOU3f55SBRCkxSD8gKhiL0UR6MRR01psZqcab51vo=;
        b=0hak1JABQXNpiY/xt96q9rHYb4rkoFf0NpGlELtbVCYFv+O3bxl7PNU1C6nfdGkMPB
         DNe5zbEctrwJCAPqnOQk2EbzUgDb8fr6rKmPQu2i7YTZlwdWm5iDDtIu9Aypk6WoKZlX
         vgbDc344+sH5mkNFc+g+tMV8JDFJ4xBpx8NJTvmlBetvXuugPQFtNb8HlRZ7rc7dJ+ce
         Leym76R7Q1NhUY9nJ93wwbaHTtmA7uAg4VAodZJuP16Dqa96xupnC5j7GEsRmhjgwGiO
         x+xCDzo7LTDImAA/VRXt8zwwbm9D8U2oCisD6vIzd6yJAH2xojUMHQ/PXG7YoKF/XZB6
         c2GQ==
X-Forwarded-Encrypted: i=1; AL+hErHfn31DucjkfLdmHcFRoV8P2FHua7zyXLCoD9wMdp5DVHd2oxpjlsqLkm74esvxTqJ8gAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXQZfYRqM+RtSAXQaAih5SQo3JvpqXtKVyr3MzMHf99AInfTa0
	XP1UyJlSVmWIPTtUD1nLd1SXw0A3e41bxIiWa1HJpBCAP1MvR3pFa6yz3VYc4mKjOiqRH/pABqc
	5AkFQ4pW6i5+S3hCndIQSj7n8n3oAn4MJ+6DWqn9mFNjF1hQuhmO7QA==
X-Gm-Gg: AZFdTZfSgjOcFzHi2RHjLXG9Ns+nM8phmvPcg4yovIXQQidsDcyQ5bmpNv32W2iDQOb
	sB0nw8tFFXz3/MmG082IdJJU8sthAkR5pF+2hVYWN/dSKpbAg2m3uS713kiGP7Pqbv0C7DBzzWX
	erGrcOx9u2b+w1b8TZfvcgGZtRoFuPw01ZXGFgVl0wVRXK6/Wd7mVBN6Mvwjg7bmglwykIa95RR
	gYTqmfBbdkqAoEGhLsauFk3Rw76v07ZmsVnkX71KwWC+duXgyHgdRi9jh7p6tulK5ilrDEIACfM
	ehebD6K9K+U3UYaLgI2CRDcJDscNXUDheVtVcO7pZrUHLi1VWrm2MIl8gzMfJu1HVkispzk7NJN
	NgCeD7/fqyC7mqa7Ln1if5GCg0vQKR9yOFXpbsPazecJfqscjgIDjQh1/1O9mBGfo80kfl1PIZ5
	cLxwWrW0V5AJM7cA==
X-Received: by 2002:a05:600c:8715:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bd936d0d33mr29804055e9.33.1797415533382;
        Wed, 16 Dec 2026 02:05:33 -0800 (PST)
X-Received: by 2002:a05:600c:8715:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bd936d0d33mr29803345e9.33.1797415532665;
        Wed, 16 Dec 2026 02:05:32 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm125362885e9.13.2026.12.16.02.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:05:32 -0800 (PST)
Date: Wed, 16 Dec 2026 11:05:29 +0100
From: Juri Lelli <juri.lelli@redhat.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	linux-kernel@vger.kernel.org, cgroups@vger.kernel.org,
	rcu@vger.kernel.org, linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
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
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <ayJiaah7DHdkGxK4@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
 <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
 <20261215140421.GD2160990@noisy.programming.kicks-ass.net>
 <20261215141556.TA42_0KW@linutronix.de>
 <20261216075633.GE2160990@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261216075633.GE2160990@noisy.programming.kicks-ass.net>

On 16/12/26 08:56, Peter Zijlstra wrote:
> On Tue, Dec 15, 2026 at 03:15:56PM +0100, Sebastian Andrzej Siewior wrote:
> > On 2026-12-15 15:04:21 [+0100], Peter Zijlstra wrote:
> > > On Tue, Dec 15, 2026 at 03:00:57PM +0100, Juri Lelli wrote:
> > > 
> > > > > 
> > > > > I am all for it if the interface suits everyone. Not sure if we want to
> > > > > move both interfaces at once or one after the other. But they look
> > > > > reasonable enough to pick them for the v8.
> > > > 
> > > > Not sure either. Would be nice to hear what Peter and others think about
> > > > it.
> > > 
> > > I wanted to sit on the debugfs interface until we get that whole
> > > rt-on-deadline-server thing sorted. By then we'll hopefully have a
> > > better idea of what our interface requirements actually are.
> > 
> > What do you mean by that? Don't we have this already as the fair-server
> > or do I miss something?
> 
> That all lives in /debugfs and is per cpu. This is one global control
> and then we get cgroup controls that are looking to be a single file
> where you can write granular (read per-cpu) or global things into.
> Something we can probably use for the fair/ext servers too.
> 
> It would be nice; if we're going to break things (like moving procfs to
> sysfs will be) to make sure they're all aligned.
> 
> Also, at this point I'm not sure what remains of the global setting
> beyond perhaps disabling bandwidth control entirely -- ideally we'd get
> rid of that option and limit it to inside a server.
> 
> This then completely removes the need for this global knob.
> 
> Anyway, once we have all the pieces in place, we should look at what the
> full interface actually should look like.
> 
> Have all the various server controls take the same format; remove
> redundant settings, etc.

Just so everybody following this discussion know, I just replied to the HCBS
(rt-on-daedline-server) thread trying to summarize the interface
discussion (including global controls for dl-servers):

https://lore.kernel.org/lkml/ayJgEA5IxvxB0KM5@jlelli-thinkpadt14gen4.remote.csb/

Thanks,
Juri
