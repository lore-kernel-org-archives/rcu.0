Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597786;
	b=jc5rPoDXddzIbmo0prfyNQKXnhp7uJYN63Jv4NQGYS777OzoSmIICfzvLioCtAdgS4sS
	 mHjPAUfsApp8GpHR3ZSR8uSkHIo4F4iifTsCVKaX3UZhN9Fv6FGJ05MO93sLqRJjtmU8+
	 91fpaBpEQy9Qu16MBLt/WJW45gVG7o9GQOxVbdeESRVaHPvbvbIUQWkAdTkQZwBCc1jof
	 jHjia31QzsDkbl0RKM6+ncLpGtS3gYenoOXb3adcI/fJoh99YfGOqCIF+N//VXx0rdMhn
	 T2K+TJC9/aaRI+b0RIG3j92jWHMn+wGSEoYNZMZHe4xRy8SPOqeMK6gFfAPQh6KOL7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597786;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
	b=BUs2FONbrbqyRcP23LBXQo3fIxXskjtJCqmkAV28b4D8XCNcHoVqAzklMHzfTVZ6BoQQ
	 DfOBsA2vWVmIVF3ri7O6iMOe3Kl5/HUJ1YnaqVLctimDSKzc0aigO3HhbL5ZUJbbRrhkX
	 vQsXa2piPbckLp+XpBGdwpfT0T1d3+D8C/mtSzjqQ4etn2p7Ud7S8SQmQouI569lF/G0M
	 UqSZPHj6IHRcyoGnY2ksnmk3KI4CHLT0vzYDWpmSQBX2bfcO5vPgz7OlCZ0egwuQVK/sw
	 d/BXbg3FOQGM2ZDfoUpn3/HqKyMYcB9NxAJMaoA1igJV4PQ8lqc3aVTKbh0Tky5+fFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fhEUxFrd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="e7hzBh//";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A675A606A699
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 12:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A675A606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=fhEUxFrd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e7hzBh//
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597784;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
	b=fhEUxFrdwW1TDGDQhI6drOWOTHJFG42/ZtVcR5tYybkjLtkJvs3++fs0mpJ6tyJi5U1pRc
	IwOiFDPZzILwJkMjdZF5eyi9EHCNF/Z734TfmZYF78qfUGq1zsbP7CQbX7gp1Nprmr74ao
	Q9J+EPdfLvkc26bCzBzB7WCHa76aQpM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-295-yk5_Kl_rPXiEd55E_FlFZQ-1; Fri, 18 Dec 2026 12:43:03 +0000
X-MC-Unique: yk5_Kl_rPXiEd55E_FlFZQ-1
X-Mimecast-MFC-AGG-ID: yk5_Kl_rPXiEd55E_FlFZQ_1797597782
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4ec95d04eb6so914440f8f.3
        for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 04:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797597782; x=1798202582; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
        b=e7hzBh//YFzfFeYUMYSVZlFeiDUBPXIq7hcEKIWn9NJdXrk00b6GinZXG/LMbtnxGo
         6vwJvudoBDN3BVUxk38rRvRuLj+ToqTdP9+YwvBzN441ls8yF71lWM62YEkqEcqDOqIx
         5iaOnD1heOQvHlLDlNhkJ7ltG41Hr1c4WkB83Zgd5QWb2IuLia7xyROYcX8ITQFH0QsG
         fJPHV2iOvZnDd5zjzMG0hJnRkGGO52fbl5tM9lPfAtdYsrlC1YHG0ZulWpps2oot3QQ0
         DqZVSoHFVhL76e5dxk6XLXR8tr6vTjqDOkyBLYGb5pCBY2Ka52380M3AbLeSuB4UlMp1
         HqzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597782; x=1798202582;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a2fz+Dj4q2Jt2ZRAzt7Q3H09zWrL8om1GEDYDF4zFbs=;
        b=cdu1+GFmpVJiJQNg5PqsdIMXQgyFW6WoA93A02FCzozeDkOq53MdycEKYCFaOI500+
         G/nwJ8NY/wtec1WsqkXwDN21kYmW0147uylhVFRYZo+IYgGCxfB+D7eJUvZ0RX2NEvoD
         guMzrLO2Vng5u33IxQ09REMJmQg5NjlDKpCxiKvE5ruIqjIdPuuTq2ZeSYqLiKSJke+j
         xMWyycpOfcInjP+klA81yPKtkebiNN1xcJw9P6M4e4itTK8qsjQGJhO+Jp7H37k1BxAs
         SX13/ghAn/TbOGEZg8OwRosfnNWRR9JaOXhjM64/8eHzIJBgEgrNvEIuepVul2I8m9o3
         TDsw==
X-Forwarded-Encrypted: i=1; AL+hErEoHvBJiqktqclJMII1vHt6wb/3jcLsDAchiVMdV0vHAFUGkjdMyYG9RvQYoJDqZsvCTKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo29hLqE6epGfgRdP8Qjjm+WJncyttWhH2VBPG3nfTEcEsquAv
	3i+471a/Do7gGuH5By+eDLInU9ca47xADpmr6fSmNtotVt42AI2pUkjOdyHmUnb6JRU+jknVak3
	8kwS9ERCJ2iLzNgWhYFpHsZsKJwonV9Xl/ZPwBBwPMAr6jGF1FkDsDw==
X-Gm-Gg: AZFdTZcBB1Tr3ooiEFRKzS1r6872/jgtbDmcCSHz+MhEYwmtuZ5nuWHK14fB/8KY0/v
	QHN7JwC6FmK/dhnm6fprgO+AvWSyUB/L58IVUkb+K9zeEEDGYlcIkITaQPVsIbEYHQaG0dASsb2
	ayTNdiM5hYhYDo01l50o0/KAWMCKuiBqtBUGGRNOSIp6VMydFlSKvWUbkugJabvPHcKkyOeuQgt
	RUc/PV02wSe0MMZp3irfZNBzTDS/YvFxYS9XKUAx9BvFvtqngNoZFRZXXBVEFFhM0YDWKZcIL85
	8nTWsxfgG9Aq7PNvNYukzP6TMhTaXjltWYpIwMeueQSQnbJ/A641f/NLLp5h9DX1zqkuLMyEGyr
	umKH1aLp12n4pZl6R+2pPVqRpobExmvpuZ2w9B6XEysw5LDTYxZ0Om9/9E64Lm+3glpouEn0b9k
	cxLBRweJccuYDkLA==
X-Received: by 2002:a05:6000:2992:20b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4ec1dc6d801mr6929202f8f.55.1797597781676;
        Fri, 18 Dec 2026 04:43:01 -0800 (PST)
X-Received: by 2002:a05:6000:2992:20b0:4eb:c1f5:7737 with SMTP id ffacd0b85a97d-4ec1dc6d801mr6929129f8f.55.1797597781018;
        Fri, 18 Dec 2026 04:43:01 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7488335f8f.46.2026.12.18.04.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:43:00 -0800 (PST)
Date: Fri, 18 Dec 2026 13:42:57 +0100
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
Subject: Re: [PATCH v8 4/6] Documentation/sched: Update SCHED_DL admission
 control
Message-ID: <ayUqUTPEKuzznEXq@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-4-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> + fair-class tasks (see :ref:`fair_server_settings`).

Nit: the label is only added in 5/6, so htmldocs warns at this commit.
Swapping 4/6 and 5/6 would fix it.

Thanks,
Juri
