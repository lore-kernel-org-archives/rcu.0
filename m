Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598522;
	b=B/5YRSSsO7jITNGDWp/yUIBs7yAXCKivjymFtOkPFHgj7PPQlp9pedvAv04koPDoIRGY
	 blSl4doqV73jpzutPVLsLmdX5p3yjnaQb/2wC5u0eJWwnY/O8TZP3OOMWXRFxd51RpoU7
	 QYEucBo/2jm14U0wwH7Dmcxq42jn623t4AmTpRff7j36Tvg+OkuLnjO3fuSz7+JQGOiNb
	 v28c22ivrRFixYr2loZCfzKou52xN03j0HZKaaI632VMlzi8KAlRdcxcIt3eLrCol5Lei
	 atLqPgyWF+jSieR2+lXXcp8cLTazELV/Lb077gE6JjQn69gCQiNgv8zTyXcC8nBwRhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598522;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
	b=PMNgr27HjgbgBbaKgwoJOTVZlknFqg44XSUBuX7fx4QsDr+3wChs2G7FeAOcbr5GaFji
	 xXjBbHt48Fi9RImwWepTevVw/aSW5TaUjti4HtEydu+p8hYzKBIIhOmEttpetV6p4C+rO
	 WiowJXTHd0yTPAu8/37Zx2DYmLFw7Tth5IwdfW+AoidTf7TcwPCwrfTTNriM6Gs6mYnDo
	 sutqyjpoFkmWsXblXQju2c4JK2LZJdWog4gZFva/szdeDYYpX3jQqMB3kLW/5rNOX0XoB
	 Ya4uFULStCsCDhZAXZN7rIiuZvFW0B/8i2kQQmT4vtDf56k6PdWWnRSMvWDXO9KwAZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EVgTyMDC;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=El3qTuO2;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A69606A68F
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 12:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4A69606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EVgTyMDC;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=El3qTuO2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598521;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
	b=EVgTyMDCz+NcC6OPhdX81re1/zcUfJZL18ZpEjdNSk1J018OxwHr/bbcM48ZSOi/tvb5sn
	6tQ15+er4vdDC6J5bWVzEYFNW1WKbPX4spynO5wNHo0tufN2L8dggMETnkSCw/C16xOUX1
	8gJLOtJa8ycBp4xvViRLBqkRitOL4nE=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-113-q293oUgiO4K4S1o_XHc5SQ-1; Fri, 18 Dec 2026 12:55:19 +0000
X-MC-Unique: q293oUgiO4K4S1o_XHc5SQ-1
X-Mimecast-MFC-AGG-ID: q293oUgiO4K4S1o_XHc5SQ_1797598518
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bc1c59895aso15623215e9.1
        for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 04:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598518; x=1798203318; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
        b=El3qTuO2DthkGHIWdiRe5lA/CAzxKZ494kT+8zo+JaxJanZ8/Too2nQbMQjDq2c/Q6
         Q26YEK1fB7N3H3GX+MitUaSioO/HzvZ/bEgXWvscSh2tXj16d9YUvRYVCPb1YqwfO005
         bIo1oXHUZn9yVQOan7Uqmvp6sHaL7TIuRN4di+OvEk+A3X/+P5G60xjBed1MtNGctjx4
         LP3JB2xrDTjUCMQnCLxEbCoq+5Slnz+/jStFwHnhQHXQAnp1UUX6oK2cylA4Sg6Xz1hY
         4kp0ZGswmv6lqhBkvWw/71l0kZFT/NCdIrSpIQ5Ry7AUQGFVh87h2lTTZj3PkTM9IcbR
         mCAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598518; x=1798203318;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V2I8re6fsp/uoC1NMxxH4xEh/RHS4ClTMnyWy6Sp4BI=;
        b=zmh2c8cqmCU0A8AuenJC7GB3nESedPbOB0VOqmMRLCqXZbmucmLAngGiEzLsaDKie2
         8MnrwYrHX5iMMtcswX0i/JcYDzbBeEa9uj6iTPX6huzMqkBk1R5i8i3JtvTLvqKgXUDx
         P35Z75u86u4h78O3wCqowGTs6kXGxpsDvapu3nUGyeZi5WAIsMe7adp/RdtGxdXG46x3
         IS9wJTzZbxp92yppLqLafe5ObBAAx1w7h1PTkgEX/TssxA7LC+JMnSpO88AjWR7k46e+
         ts7f1PB/QwfgT1IDo8LorEHduKp8gks7kvdptctcfInuKaYk7T9tdITOF1KqS3B1ozsZ
         HYMg==
X-Forwarded-Encrypted: i=1; AL+hErFAWZyY3y/lbpQ6lfdxqYC/6NK0s9Ojdv8TVPRpySzArXccpR8Cj5Dl2DqScpXfwhIjPGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBsCHNect9cx/hw/9weyEMmOzt9uMPMQo5uxrUudGp9grP6e7L
	yS51DbW0o3edeKsWm+p+rUfV5hMhTDW5BYeEf1agtMh4OA/2nruZrW9CbONK4xQIPREyE95tpUh
	Li2aJq4LgsUUjniYSjaVnIwfwp8W8xrLXIdrSe1EvnUcXHELCW7+XpQ==
X-Gm-Gg: AZFdTZesCk+3eqoSpW5EXLzgFyoqZvs0/SXUz5fvJWsK1hodpSqimAEv57Bq9jdmCwF
	z2PyI3b3HzqXUylCXQPwXFWBjj2s7FKz6gcvP1DfL6/m0ObqqLpY62vcwQ2HhFDo44ObnNP5VHO
	WZyy7IjIOd/3WFSOo84C85dBuBhnaGIW9fQXC9UjqbkkpI3juO1IcK9a+ngOdZD7Wm6VBbZYGbG
	oBaarn6HRxlrAFFK52jBwohEjc7QChmzXxgk/HSQyno7uMCdQCwQtCAabOheO2aqToHhm/YVASC
	KZDeLuKQ/wme8o6SdBPARcJuWHZ0lAjhPscBEPjnJq6XU0L9/URQTgHc30iEsbC4zacg/zS2TR3
	QfDOnQBiZyxToaI/o3FTri5mhWLCapYR9LsMgsqo0WvdzECTpQI+1+ZHZYmIyKkLMUD16PutXSm
	VWnPscamNQhsTBsw==
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32985565e9.17.1797598517711;
        Fri, 18 Dec 2026 04:55:17 -0800 (PST)
X-Received: by 2002:a05:600c:6219:b0:4bd:9711:25e8 with SMTP id 5b1f17b1804b1-4bda5f4d43emr32985015e9.17.1797598517271;
        Fri, 18 Dec 2026 04:55:17 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46e4c64sm24033445e9.3.2026.12.18.04.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:55:16 -0800 (PST)
Date: Fri, 18 Dec 2026 13:55:13 +0100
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
Subject: Re: [PATCH v8 6/6] Documentation/sched: Replace wrong reference to
 CPU affinity
Message-ID: <ayUtMXh0J_M2gVFW@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-6-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> - later. The ideal situation (see :ref:`tasks_cpu_affinity`) is to run -rt tasks from a -deadline
> - server; in which case the -rt bandwidth is a direct subset of dl_bw.
> + later. The ideal situation is to run -rt tasks from a -deadline server (the fair
> + server); in which case the -rt bandwidth is a direct subset of dl_bw.

Running -rt tasks from a -deadline server is what HCBS is working on,
so I'd drop "(the fair server)", or point to "Future plans" instead.

Thanks,
Juri
