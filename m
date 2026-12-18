Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597294;
	b=opC+m2AB7ynJl/2RWxlzjDigOCa12mGqWORfE533Fsl0FYtBxZU85RPOPYCLOg6vB7Wc
	 BeC3GLOJk8sKgp+VMiUTBs7/8goNok/V/e9m+WqObPmbVVIHhGjohKKvPhZ77JwD5IBC5
	 kyLaD16crRotcatOg5Ci3rLZ3bvLH47Bi6hLY9ds3PlZIAIlRaOAAfsCwu6gbn2G69YM7
	 ps8go35xr5vAF88mXND0nNsPnQdiufqxVvAzMSpDIjfWguGH92E6HER8BwwlQQ5EZE3G6
	 GZyV/M3KwYxDEE0TTfJMT2vStSHHdVZ/mmxo4tblp6XvkDKIukK41oy+FkW5y8ewQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597294;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U1Ma+/l8fwBwP08tSwaHX+Kh73Fvn2oxRLONcfWKCvo=;
	b=k0EFL4CiaYj+uGWNfYy/EAcOTXESKCdlWPF8LuZp3AGW+rxrfJKJ8IEvKAi3/T7fLC2W
	 7EYFY6efCs5QStoBo5ED/B3rWv5iWsme5UNIvYu3wBft6vmDjZ0zMuWxL6aHEk76GdhVc
	 5LaJTGGk3Hv+L3pWLDB9JpEvbfMkRfDhCbN4BEJhGkJquvulPCqy0TbtOyu0LQgXpzpZM
	 BBpYL7om0wd+ADmb8sy2oOpCYAqjnPWIVi0YMYSi7ni8I6yP7RVHUGpamo20s1P9ZTzgl
	 2+nY2iwcZXpWdHLETvYNhFihPgQokdiuxUKuQl8m03G94SVN+CTMM5lC9QlJfhKafJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Sqcrx9gf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X334ub0x;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58647606A681
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 12:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58647606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Sqcrx9gf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=X334ub0x
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597293;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=U1Ma+/l8fwBwP08tSwaHX+Kh73Fvn2oxRLONcfWKCvo=;
	b=Sqcrx9gfANth2UX1bOBbvnkgxvMH1y3tBAvn8ZpRuMcSgY9efBla2rbNPgNIzf88TD/pDD
	mwCZSdFXzEbxWcZAZulMXolYYwPK4jyaKixAXsU47y3DPJNbFSzAhOJ9z53oNgWOenM+sd
	pbuK6sGgH9RSH/J7AXdzCWh4MURJzdQ=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-629-9NkRRCYCPDu2wSoXfJY0dw-1; Fri, 18 Dec 2026 12:34:50 +0000
X-MC-Unique: 9NkRRCYCPDu2wSoXfJY0dw-1
X-Mimecast-MFC-AGG-ID: 9NkRRCYCPDu2wSoXfJY0dw_1797597290
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bc1e8d04b0so12595895e9.3
        for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 04:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797597289; x=1798202089; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U1Ma+/l8fwBwP08tSwaHX+Kh73Fvn2oxRLONcfWKCvo=;
        b=X334ub0xrOYK+GDgxYpxuUj/oo5PbYq/GPdSCAhaS0TUUaaFz4mUMVPuuLhlGXAIru
         KK8n6VJScL9aHg40/qrji/ydvm16HatV7HUdkMmMhMeAkPwT1P7IuYRo5vNl/FcrgM4q
         /z4XuuCjuyMaxhHu60Q5eCqs0pqEvqWLiHqDK+ZXPlYfsq8tjPJhaeq3H02SKwaipEeJ
         BLsrFgutlYX9hZzQPDFTZ1kzJtuVpqjPYV3HOnLZaB88//wv8trnZMMCjTmU8tXpdQAe
         UDa6TVR9rYSW3eLr00UprW5B/+r5ukE9RieTW9IZKlc7Cyy568tZzrxHrKU7ym6tzx2y
         XmJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597289; x=1798202089;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U1Ma+/l8fwBwP08tSwaHX+Kh73Fvn2oxRLONcfWKCvo=;
        b=svfsdEhKmYUQpCl1nebIqK6nSIutp4Dl9w4/iark8I1BqaXLNOy3wo7c8kXx0nkyDi
         WebGfi0eS3KsUHqjZHddXD+ImAe3P1VAYKLpgUcuIWUiqmc2bdhOgO3eZJM0hY4NE7CS
         hMS2/IVEMuZ23cLCsmwMgQWVrgaSCbbAeuA/THEL0Ym/nP811jbmdLHKUZse9/AGwk5F
         LrGJg2cRRLOznwYECaIhcAsOr0Z2DIQJOk811TQ7SArXFuWb+aioD0udvW/XU9AyqGoE
         iQWNrvHKQRhg1WpcoAFQzr71YPpMRvpd3Y0E6K5fTcSpu4HhRNfWSW9uwS+5SwOL69Oy
         KAgg==
X-Forwarded-Encrypted: i=1; AL+hErEP82xHERFKbqQArJXIE8METEs5j6shbKYc4eJnk6gCLTlkVyWWNoAv5qSqB7YsMQ8oX5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFscACqri9YQS+hFWRxnShV2rzN+6FN8CkAnohlJq4zTcrMYElv
	admnK7Ge8LDuK0Kwj8ptfR34IXanDcTOFp3XFYuky0tlL/tVq4cgvmiqGA6Odh9+MGT5RxHye3P
	mUkCJ957TGopeJksxZ79PP7SW3mQdNKYoctO7QqJutqA38AXQ8/ueMA==
X-Gm-Gg: AZFdTZcVNVj8RQ6N2VpyZES8oG3S4g3tdwuWtvmw3o424YZudJEH8lA3SNuMBwdb8xI
	CV3N64xlhlZX2mkb1D4VD9Mo3gUJSqN5tOGoO/zbmK9pVUu1JZfBtlso+AZZrbLjOUdnUtQnGhU
	LxDASyM/88pOqOQzlRp4/hyLkfZCkpI0kJKk0gsYhpiVCXx5vtJ6fQxNc5v61X8bSqQAoIJ3FNX
	GCXGzgkOY/jrfuvffjYdE0Y2tBBmH32zbiyw9M3h6avk4TE36xQocscVF9v1ZZfTcdipSLkjwOc
	9/qeU8p9g7qEcawZEwsHL6ncSk4X1SaWlUi/ovaMcCWBIYv0EhY+6VtWuLdoIltD+hhUHA/KnY0
	0H2Zy7lFVbLhDN7rICFrp62WP946DpaeQgR6sbs7cwp4z5HYL0RC5qj6cP/4c+5WwEBUhyIFUb3
	PFICABm4hKOxvByQ==
X-Received: by 2002:a05:600c:a117:b0:4bd:a28c:1fa5 with SMTP id 5b1f17b1804b1-4bda28c1ff1mr53576675e9.30.1797597289370;
        Fri, 18 Dec 2026 04:34:49 -0800 (PST)
X-Received: by 2002:a05:600c:a117:b0:4bd:a28c:1fa5 with SMTP id 5b1f17b1804b1-4bda28c1ff1mr53575735e9.30.1797597288830;
        Fri, 18 Dec 2026 04:34:48 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm20131645f8f.35.2026.12.18.04.34.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:34:48 -0800 (PST)
Date: Fri, 18 Dec 2026 13:34:45 +0100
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
Subject: Re: [PATCH v8 1/6] sched: Mark RT_GROUP_SCHED broken
Message-ID: <ayUoZZOnWqbzELdF@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-1-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

>  The default values for sched_rt_period_us (1000000 or 1s) and
> -sched_rt_runtime_us (950000 or 0.95s).  This gives 0.05s to be used by
> +sched_rt_runtime_us (1000000 or 1s).  This gives 0s to be used by
>  SCHED_OTHER (non-RT tasks). These defaults were chosen so that a run-away
>  real-time tasks will not lock up the machine but leave a little time to recover
>  it.  By setting runtime to -1 you'd get the old behaviour back.

Read on its own, this now says SCHED_OTHER gets nothing and nothing
protects it from run-away RT tasks, which isn't the case. The fair
server is set up per-rq whatever RT_GROUP_SCHED is, so fair tasks still
get their 5% (50ms/1s by default) also with RT_GROUP_SCHED enabled, in
root and child groups alike. So I believe I agree with Matteo's v7
comment. can't we say something like the following?

  The default values for sched_rt_period_us (1000000 or 1s) and
  sched_rt_runtime_us (1000000 or 1s) don't throttle RT tasks at the
  group level. Starvation of SCHED_OTHER tasks is prevented by the fair
  server, which reserves 5% of each CPU for them by default, see
  Documentation/scheduler/sched-deadline.rst.

Changelog typos: "can no be", "distors", "is stuck can only".

With that:

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
