Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598574;
	b=mlWMdy5bKgo06XiSUs4Ud/j3SMSHUJYfjKho8CKuXE7wh+zeEugchWceqhmP3d5cXkRz
	 4jTQrOA9Rk3u7LGjn+gViP7W8M39BZu0U+igHDCo9z2HJLzowS9fhveMU1beQxszPW/oi
	 0w1uJlzk8UP6P42J1knmZPzcBKLzz61j7gw+pTJ38zhPdJK1fcVyJJ8nzomVfa/2c9FaB
	 YTRXP0uR3xJydAcqb6kZqgx6xEhKnFC+GqeYaRtJ4Cu4g6b9V8fCsHfOQV12Brmvq8UqX
	 PKqXEencaCR9J80gyJtcRiWR7rtnccVr+LSRks2eFE1qyO8s8QHnsGt42pzhYGfv7uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598574;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
	b=Ul+i0SU67qVNMMsJ6wO5ztckNGI9nqqlSXHoFhGLsxbAdgRSMuiNXury/mTmCm0w8lL4
	 7tRZvZNJs6DGPm14O3iv2E8PC4+gEqRMz66vP/PW6vFNeCzI7VcuH2I8zSS0YAf8S/wX7
	 XZt3ZvHh+gQ8hfkC9MUjdGaA5OFUx4MRkYcAHCKkP5Ih8FDaICCFWdfyfgtDRTNLjfJ8F
	 1RY1HTh9k45PWc1jI8662aQRp09CNiGuHnsHoIs5JZ/vS1ObLBShi+UT2XuZoyXZmasSr
	 nN7km9X+BkMwrr3DVj3+xnb06+dZDiIyrA8bK+XThvX5JLOLmu8SZGdA2MTB2JjV/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="iw/4A3/I";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XbErnccy;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4025606A693
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 12:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4025606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iw/4A3/I;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XbErnccy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797598571;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
	b=iw/4A3/I4y/XsnOzAJHG8OS79IVMwsZuNXSlxO3ceGZD+MUPN+XIZyKZ7prCMQT0Vh5Q27
	M6gb8dnAL5qvWpPZ9CZcV6PNgQNVkqEqy8Ynz2SUEGfb2gb2Mub/VMaF5DwC64odrdqbNy
	sZV/Z/uXH+a7z/RBVxrttCyKGN0FDQs=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-528-n8eOm-qMNwKulIW8079AKg-1; Fri, 18 Dec 2026 12:56:10 +0000
X-MC-Unique: n8eOm-qMNwKulIW8079AKg-1
X-Mimecast-MFC-AGG-ID: n8eOm-qMNwKulIW8079AKg_1797598569
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-49337a224a8so1104478f8f.3
        for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 04:56:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797598569; x=1798203369; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
        b=XbErnccycPy0ty56GAMWfMjjHFWGdvbrqSUJqxBX7zNdkz9BpxER+daa+iW2kM0mz5
         c0YE7f/+rv8cD6RudFZhdS/iPTYV2ZsMPt5cfZv6A+FAHukYDOeT6KAK25lLrdpgQ9b0
         jJASSTwb+YxTe16xYnPI60uE06/xp4mEw8a8MYxzJZj725Z6IdHEG1sduPNPqsIPSh3c
         lvhprFPuo1zYqvhxiJ/oJN4qeApz5Vbm4FxaDGgsm3imKbiQkIuQJixOnF0WS2KEcqGf
         Qww6mHXKoGtO9eXZ4q8kO+4FaBWXIK8ZBcobUn7avINjq6uSjUqoGzgIF9pdZQLqs4z/
         5+RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598569; x=1798203369;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNFNGywM+yjcJvXb6IPUzksigtTem1TzmN6TY5scaug=;
        b=GedPEFIE59rZN2YvyGqgYBP7YGhAbCAZd39Ops+dnfcrDYhNh4YyKYM3jzz3TvSkKj
         PW78hgSvamm9sSagVo9uCTeiHJCeEvRVJ4qfc/y0DYWRniqUnHK/4W3CMYCO1aq5n3Et
         Ke84fwtAvOqdee1djueIJHBaCbueKgpxReUbhL9ZoSoFsx1mu/giud846X9FG5IIzYdc
         PbBzKP/Ze9ixuGSOp1R0ej2jvWnf0x7B78AJJcQCMS/Y3g3bfhWGSbjzPjmCiOIZW7Ug
         bglN2RyinXvAOK9IJ3wW4AGB+IWsOTZrCYk3VMavA7Vb268Bnd5yWrQLgDtHl6PYyI0B
         LRmg==
X-Forwarded-Encrypted: i=1; AL+hErGAjGXP5pepUOAvXc06ajSs3rRPcI8SSu285UH4+ahoItF1l7GAOAXi0AyX3VwXKtE/jb0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlfZiuI01NvAObaai2NsH2Rht8FgsbXnDfkRMjI9VpOiThSc1C
	/yeegk7iIKn2Ba7br88+9s9l9O3Hga2+L0As/2ybGiGRdwNp9Qr1gVicaxnDqaONsoaJuLUdvzD
	3pArGVs95W4hqHTM8leQKeqlzsw8huYEAbnm6IinSLTrqR/SI2VdpnQ==
X-Gm-Gg: AZFdTZfLju3I0e0MhLlursfVKK6PpOOXCWJSfsDvl7eLIW0D6SeVzNAjLVHcwyEmPmu
	8GscrhuAMYoIHX79nizGcNzsA+ssocgGLfeqEHQ0V1NF3D2YZmkRa7WDOOx/bZAD64a/SEfPug9
	eMHTN1t4kb263/hwbuK3H6c3/KRl45VzAYw/nxR9rBTzV5GPvqaUXU7bP6gYOll+bf2yTDLPF4j
	vmrLWdTXCh2y22iWB3uyMKoYJQMGuLWlw1gUHMazZBpj2u3+SWr+eYZa9K8f7M/mtacDZpJEe4p
	boM+/cQ1HbL744m+xEIAh4FOvVL7y/akL4OJv/7UO+t+sdhZP6DZfUlQznL/mf8I7zfJrc77Zs1
	K08hokQvHpNaD/s2hFJ087XDL56A6WVG4MmCIot3xX69qmQXM/x4VvIZ52jcs+bJF4bk4J/Durp
	IS9CAAHBEcKGIcWQ==
X-Received: by 2002:a5d:6f0f:0:b0:4ee:5c3:98e6 with SMTP id ffacd0b85a97d-4ee05c39907mr1836642f8f.33.1797598569044;
        Fri, 18 Dec 2026 04:56:09 -0800 (PST)
X-Received: by 2002:a5d:6f0f:0:b0:4ee:5c3:98e6 with SMTP id ffacd0b85a97d-4ee05c39907mr1836596f8f.33.1797598568715;
        Fri, 18 Dec 2026 04:56:08 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm20946479f8f.14.2026.12.18.04.56.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:56:08 -0800 (PST)
Date: Fri, 18 Dec 2026 13:56:05 +0100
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
Subject: Re: [PATCH v8 3/6] Documentation/sched: Drop the section enumeration
 in sched-deadline
Message-ID: <ayUtZdrLf0W0UlPn@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-3-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:
> Each headline within the document has a manual numbering. If a new
> section is added in the middle of the document then one has to renumber
> the sections that follow plus update the maunal TOC at the top of the
> document.
> 
> Remove the manual created TOC and the numbers before the section. The
> rendered HTML has a TOC.
> 
> Signed-off-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Reviewed-by: Juri Lelli <juri.lelli@redhat.com>

Thanks,
Juri
