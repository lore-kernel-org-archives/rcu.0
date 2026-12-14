Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268220;
	b=b5/hcu18cd+xH6v7GeN2MlvdTDRp026NHr2Op4ucqMq/BUEBayhm4YGjWtstD3T5dYJq
	 7iT2G+yPfY5wAme8y85zpy9qfrJepKepGzAvXJk8WvKLVESo5o7DW68ZAmqmjGRtKl/8+
	 aEp++IuS0d9yaKv7+Kvwcp9J0D0B/KKrEvpjY6u9oB2cbjXJWXRPhEHF/8uIOTL5olz9f
	 xs1Lc+Os2j0LztZaq9QoQhuU3Klqwo9QB+pFkxWZlZgIVLXDaxfZdXhklMqGslfPBxGpS
	 p5gETIl0Fv/zfX9eZclQ+sFFtsydMSQWPj6btsHnQxFSaKPjktM5vMTKlWyy8lHo8fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268220;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
	b=a6D5b+ME5nd/X4CXEJldmyMeyX2+qnV5DpwlfI8bFl0gJPvPtRROgKsGudsOkfL27/Kd
	 0OO2fAhXDtN07897kfH9d8P5R5Haf5yrjXLIG9RhyLOgQx8k8prVVzQa9Yi1JCYS9zfQE
	 L+SG7OFEnthzxL6LWvGYTPfKXJfBtWd+NaE6/l2dKDzKUmqDpEsZ1ROraQX9LY/HX+B3B
	 5GA9XhaMVXrNRCWTpeOI8kblYhcZauKYMWL86EKa5mj02Z6GW9uirOulmCYJjdWAowN6d
	 QFYa18Ig8se+gd/3tTdAER1AIQYZ8sZcC7ETbL725+fGRtbmirjQE9JGSsxV9YCtS8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ox4seksf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fUOOm7wE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DCB606A32C
	for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 17:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DCB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ox4seksf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fUOOm7wE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268219;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
	b=Ox4seksfn0yU8pYSO92LcX+Ta5D8eohIDeDfBr3pQCxt+oS70e6XQHgTP84Qip+GtTF8/o
	IBsO2yX81LZsLGrCCtx9e4mQdtO8rLOcqmypWX8TE80TedjbRPRCDlEgLQm4tCfSGyujIq
	jUWk8phCPnqZhMC6YTASvHTHYCj5DU0=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-251-ZHY6evM2Mni-smFHsN3nhw-1; Mon, 14 Dec 2026 17:10:16 +0000
X-MC-Unique: ZHY6evM2Mni-smFHsN3nhw-1
X-Mimecast-MFC-AGG-ID: ZHY6evM2Mni-smFHsN3nhw_1797268215
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4db89ee9994so1884959f8f.2
        for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 09:10:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797268215; x=1797873015; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
        b=fUOOm7wEqPFxEPwl+A/vQKXClR1umBvzGNtFfY5vU3EFD8abYdiYbfpQYGg+b93S9d
         v6DKQxUPbsDDT6ljz93KJY46xpv1XyNIIIobpw+FPMS5HM7jCpwl5R0HSaonKtItBW8L
         PKJoqXrL1MP4N9pCtC0v5uU4++2UQ+lKDr11xnenQL8OzgxAXXQ9fYqEd43QuTXSiIBP
         H4dWf9bfi2sNoc2kjbHXrFL2Ua2c+zfFrrmyRyY4OVaMN19LNyWL9JoeuuHZ4ZhK/TtR
         NPbFt5HezPs+OhUjnAKHtKji9WtlxXs9PYu61E0RLPNRSqgaBb2pl/BrBpWH3GgNL34M
         3kEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268215; x=1797873015;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gtqt0qwK5acTTibqIXVIFzlOxISEx5w4szC58sIecno=;
        b=0ctEoeEU4TFhYBN1Hr+7hd+QPxqUznNP1mjc78GaFu2phlCrtSFmOEbDfWrfPBOjrr
         N8OPr+qi0+uHmfRSo7PMvs04utDC2OiA0qyXVJNy3xQmoTlJWYD6BjMH4Tpbqbq0CJyS
         nUV2V2EAS3U+p69wH4hCNPEhnS1wov4yOrIgC+3r8yPe/O9gUljSS0EoYKBWdyITmdlM
         g5NeGo8IOE4mcDfKCQWdgNP31GPivmNZfm24xMB29Q38kiurkRxPDtWIRHdSd6f3HFG9
         HJjqZPlJj8ZNNRWo4fWsowPnOAdqYa5srtvVNYLmYn4D0MpWfVIL0GHDU3UUwKhzZBPE
         /w8g==
X-Forwarded-Encrypted: i=1; AL+hErEnY69TWY+ZSHdegUb4SMVHQaXKM7xBKK3FexwYkRgEHUjh2k6o58UpRBM5c0C5Y//Vyng=@vger.kernel.org
X-Gm-Message-State: AB4q+uGywHSjRnJMfcB+r+V9hzZbVfcdEhdgzUynLDa+DalvEckloynH
	IqUA9v6zEL6UQEa8HpVe55Fv0IAo05ON6/AveJSDdOq+dx+E0+lvEKe7pKRClThOI7S6SHJf3im
	2CreHj/T60ukVNv1+BuE6oA0RQd7TvdvVYGtuYXvrwy2t22eXvMEeCg==
X-Gm-Gg: AZFdTZfkmSVvqBiIGgWY8+AbiOI2Ry6VuzYcdNByZV2bTB4myOicW+70r1SbWGnKkgF
	gEIP/vhlogbv1LYX6bzJZqdZ7FHi9IN7thie5nb/U/yHCNjsfm0mb/bV6rl67ng9VoPsq8E79zM
	jZq+Rj7n4X6A9e9zAvQ30NSHk3mSbsT8CmNX5NSnGw+oORixq0QoKZugUMBbWp+LgEeKVQKnxSl
	8aSNrYFJFLkygahuLbPlJM5AY0jgGuuZEybjHFA2nf8A+W4oY4s4wU9zzoHuyEAdWP1DWeuC7Vv
	mFrDa2jXWYt82b2g0Tv8WhvCAbDru7gfm1fDu2xjjfdEb/MC43rVpHV1F7OWPkjKG4mx3KKFDHI
	geUwTLGGg/b1WtWDWxBPIo5asuVv4Y/fnYLx0lAZBRYfmEYPLVXpV05zXNAwoK4b6IjCzdN/Gw4
	KtK4kaonKgQeFTlA==
X-Received: by 2002:a05:6000:455c:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e4e6c7fb4bmr10060647f8f.15.1797268215118;
        Mon, 14 Dec 2026 09:10:15 -0800 (PST)
X-Received: by 2002:a05:6000:455c:b0:48e:66d0:664c with SMTP id ffacd0b85a97d-4e4e6c7fb4bmr10060592f8f.15.1797268214665;
        Mon, 14 Dec 2026 09:10:14 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093e1sm10442380f8f.20.2026.12.14.09.10.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:10:13 -0800 (PST)
Date: Mon, 14 Dec 2026 18:10:10 +0100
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
Message-ID: <ayAi8h2b7k2cZ1m_@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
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
In-Reply-To: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>

Hello,

On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:

...

>    - sysfs init is skipped for !CONFIG_SYSFS. Sashiko complains that the
>      kobj are allocated on per-CPU and added to rq and not allocated
>      at runtime and miss a release callback. Given that the rq is never
>      released I don't see why the kobj should be allocated at runtime.

Agreed, embedding it in the rq is fine with me.

...

>    - Sashiko complains that the sysfs interface does not verify RT_GROUP
>      budget (which is marked broken). Do want that? It also complains
>      about the rollback in the RT_GROUP case which I am not to worried
>      about because we want to remove it…

Agreed, with RT_GROUP_SCHED depending on BROKEN I wouldn't add anything
for it. If anything, I'd rather drop sched_rt_global_validate() and the
rollback from the procfs handlers too, so procfs and sysfs behave the
same and there is less code to remove later.

...

I wonder if we should add cpuX/ext_server_{runtime,period}_ns as well,
since with a BPF scheduler in switch-all mode the ext server is the one
doing the job. Not to put more work on your plate (and we can leave this
as a follow-up series), I've put together a few patches on top of this
series doing that (plus the sched_ext selftest update), feel free to
take them if they look useful:

  https://github.com/jlelli/linux/commits/wip/sched-ext-server-sysfs

Also, Andrea (Cc-ed), what do you think?

Thanks,
Juri
