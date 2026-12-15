Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343268;
	b=2Rc9G+l/vP61bbuqj4M07NYqv6G+k0A3luu3THypbxKiHlL2V2QELIBLtjK+S7LD7hpU
	 33oVZDBn11GK9qHk/+Ec7fg+WQBbacUmIKI0nbwWtInYomywZxTNb1IzUsKheM7SAIWOe
	 eP6ax0DcgEoLiBg6E2Slc9GUPdFHrtn6rJj4F78LQYWRTIpXnXL406sEJKFUXlIGXT386
	 jxJqTKFcwNdlgLQYLuBDm5iS4WOZLpSG46g1IJoetyMV5gxF01OsBy5tslI1Z1bV3vsGD
	 /YKo+T4Xoo2VFC9WxdvFmdPzO4oC/AwISFtrXGYSzu0EF2CVa/NIVcqCQlVxy0DRs4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343268;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
	b=Pm70iliwjCeIHuLz55aq3YZYQuCWObt4pqEdR88OdcFg8ALG8MMhkrnrN3KtyQ4CWR4g
	 qTnyFCDsQbnBjXgY8GuEDO2YkRWoPoy1ATo34BKa8EAXsrDMLEsuWjP0IlwMd2/QjVw6V
	 Xr8+tSpkQ8R5moAuuyfswsuHKImzsy0LRHDDWyiqpDDDuDFi64drZBYGw7vBp8kHOHBvH
	 y9mR/3uv9bDX/a+MWla6Rh97qvVAqvNtzU55qck1O70ziQypZayjZtMV+sU+LXuayrmYM
	 6MDK4fo4jfgJDB/4wzQKcIIqiuJJB804F9zTky5MM0iOBwhyOKMECzHM6oY/iNEUzlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YmabQhwS;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kdQeT6Wh;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29286606A324
	for <rcu@vger.kernel.org>; Tue, 15 Dec 2026 14:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29286606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YmabQhwS;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=kdQeT6Wh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797343267;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
	b=YmabQhwSYzKz+cfatPUwRrXBdAa4cyaEKaG+KHWbB3JWflTN4C1UXN5NVzGECtEmV+rXgN
	GVgBLpOrfCvhsdCe0hNdpDmWVIVFWza5BIhRrxb1w4OfU0W0VXjVQ/DNBWO8IgO8Cz045T
	KaTBi76FpDnNenurv8IjQMOokPhR/30=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-694-lRFwWFPCOO2pqgxMktchGA-1; Tue, 15 Dec 2026 14:01:04 +0000
X-MC-Unique: lRFwWFPCOO2pqgxMktchGA-1
X-Mimecast-MFC-AGG-ID: lRFwWFPCOO2pqgxMktchGA_1797343263
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd857721e3so5539195e9.2
        for <rcu@vger.kernel.org>; Tue, 15 Dec 2026 06:01:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797343263; x=1797948063; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
        b=kdQeT6WhS8FZxNOt0dbh8y7aTb/Bg19tcbnfMXAMxwmCSxH1v/NPJ3uAgwTRHJ/xk4
         kFxyeCBgJmMz7T/YvFO0Ihb+DGiurF8w28QCSnhNqtDPJKU6tid0g8+RlN+mgD/+BuOG
         AtmKOo0qvAdxgmbEN+KIRw5qxOOlHDsTw4nY5DtH+Vye6bGqcRxTNB8QzGnAdxX1x7Sc
         SbvHFSKfEgqC9a9V2xXpKBuA54VEcq6712a1pjUPAebF6NDeETI+ieWq2mgTeLI2Khsa
         SPoJ2Y5si64pZfc6Z++Ff+Aeu08tfBu7Cqs7j7SJ86R1yk38832WpvUcHL7eepUUE1Q4
         +SFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343263; x=1797948063;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S4i0JmcxzQHtDysKw66xmPCNImWfcU+RrK7IVtQt6j0=;
        b=hiE3eC+DbTnXuQ01z6pvB1jMSpPtjsMWrOvWbWewMs5YTgK83WnZDDO7/qZ5ndpSnG
         4R/7PuLHV6/wPv5CCGJrURN6hbCYgsaS3tkhGfY72qy+6laIQUhTwYLEnEmoMy95SXS9
         27mOFub7qSWo/Q9vOgfY3QgGzxGsvaAgfx+DIoppskyjwf/tkqCuy36jXGKfAAYlRxl+
         h01ccl2uiWC6V9oYbWTrOLdBZoRfjNVVZ0y6zD4D85IKVJC2fvSB7QubmhQUAUvzPYk1
         m8OL+oV0dWS/nfYJOkRt4DQrypqsNBejYvR1J2OovbNuwAf2XiSClxgyHddY24jtwwWX
         7sdg==
X-Forwarded-Encrypted: i=1; AL+hErFielQghYWqge7hYswdxTPbJSk819a2bV5nLTVxejhHgC3cSUbz0yIn+bkKWvh0rUC/DrQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpmzq0WFzcrzaVJsFhu445e4CmJoQX3J4cieCIxom5Us0mpK0M
	EeRuZoRlrTZqaMR912JQ4eqrj5VcM52FDH5JMFg41hZTjyaCDhTQQPA7f2Q0DXsaXcCL5kZ1hLo
	2+vgSieX7N9k6O97xSIr/0uBh6sqRE5zmPqMQucbjoTj/F020VC6kgw==
X-Gm-Gg: AZFdTZeTkJL48DdADwh+J9td8vJafJxkuC5CCiQb+oDqqsKOXy8ApjHVYuz3V7Esm6W
	DReB2kzkemFnfcG9Ao0mH2JzZvayouH7yK21HNYUMtgmwfK4UJtDbZWv4BunEmce9Ro2JMQ7+Rx
	XWqYMhvit3PT10/9NNmStLguwX/eBJBpGBr0APXa+rUJv+uoHOhEuqk9gcjapqPxpcWv/a2dnm7
	7VV6qKhVd4cGSKKxT1wvw7rWiepYkTS0If8qT/Mp17l1qvATP5Vwp29R+tVTguqz53Ypr9XpzmX
	gfpC+v+uo6Fx0+JhgnzdrVcGm7LuEw2F/mPWjCQKifuv47/Cuyw+3NvA24dOfFzRtSkGMWpuWhb
	hW1YIiBNIXe+cJQpdIsFIw3I/pEWOCze4dLb3dwH4g8hCZcrgSsUEdlOe+fAk/QADXt5PldVu+Z
	850DDsDg4XUV5WRw==
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr158517975e9.24.1797343262593;
        Tue, 15 Dec 2026 06:01:02 -0800 (PST)
X-Received: by 2002:a05:600c:83c5:b0:4bc:8888:bf00 with SMTP id 5b1f17b1804b1-4bc88d50b1dmr158516445e9.24.1797343261328;
        Tue, 15 Dec 2026 06:01:01 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm82509565e9.8.2026.12.15.06.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:00 -0800 (PST)
Date: Tue, 15 Dec 2026 15:00:57 +0100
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
	Andrea Righi <arighi@nvidia.com>
Subject: Re: [PATCH v6 0/7] sched: RT throttling cleanup and a bit of
 documentation
Message-ID: <ayFIGU9coY0p4EoV@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
 <20261215135710.no0iC4m5@linutronix.de>
X-Mailing-List: rcu@vger.kernel.org
List-Id: <rcu.vger.kernel.org>
List-Post: <mailto:rcu@vger.kernel.org>
List-Help: <mailto:rcu+help@vger.kernel.org>
List-Subscribe: <mailto:rcu+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:rcu+unsubscribe@vger.kernel.org>
List-Owner: <mailto:rcu+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215135710.no0iC4m5@linutronix.de>

On 15/12/26 14:57, Sebastian Andrzej Siewior wrote:
> On 2026-12-14 18:10:10 [+0100], Juri Lelli wrote:
> > Hello,
> Hi,
> 
> > On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:
> > 
> > >    - Sashiko complains that the sysfs interface does not verify RT_GROUP
> > >      budget (which is marked broken). Do want that? It also complains
> > >      about the rollback in the RT_GROUP case which I am not to worried
> > >      about because we want to remove it…
> > 
> > Agreed, with RT_GROUP_SCHED depending on BROKEN I wouldn't add anything
> > for it. If anything, I'd rather drop sched_rt_global_validate() and the
> > rollback from the procfs handlers too, so procfs and sysfs behave the
> > same and there is less code to remove later.
> 
> I rewrote that part actually in v7 and decided that it doesn't matter,
> if we go for compatibility with proc let's do it correctly. Then I broke
> a few things while at it and have now a v8 ready which should hopefully
> solve all that and it got a bit simpler.

Ah, cool. :)

> > ...
> > 
> > I wonder if we should add cpuX/ext_server_{runtime,period}_ns as well,
> > since with a BPF scheduler in switch-all mode the ext server is the one
> > doing the job. Not to put more work on your plate (and we can leave this
> > as a follow-up series), I've put together a few patches on top of this
> > series doing that (plus the sched_ext selftest update), feel free to
> > take them if they look useful:
> > 
> >   https://github.com/jlelli/linux/commits/wip/sched-ext-server-sysfs
> > 
> > Also, Andrea (Cc-ed), what do you think?
> 
> I am all for it if the interface suits everyone. Not sure if we want to
> move both interfaces at once or one after the other. But they look
> reasonable enough to pick them for the v8.

Not sure either. Would be nice to hear what Peter and others think about
it.

Thanks,
Juri
