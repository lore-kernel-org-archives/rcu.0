Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261892;
	b=PKTMq++vOzYeQ/OBIEvFxJ9BtbUBeI+Mq9LrbE9/sDkxcqiR6sRe4kPUNe9JdS+dCfxE
	 9U5Tr3p0uGRrSa1nR7z1qJbITR/jXwIjtrvJPLtsOnFhso2owBY6V9Gop3HrhhQmmIiqC
	 AOu022mCFZ514U24gmM67+HVTB9+oonoJh5V2ar0T/bYJDGKNBf+UrjtlU+1jK/cclfnD
	 uYfXChYdSI5L1W5krplAbMwWLrYEuwMNXZ3K2DzeckFY+Ih8WZohrroLsU3TjAums5eUz
	 XPcCIv3wkpjIWBS4uiUMrLg4FoVIeWrA0tYF6oDTq/gNrqbODnuZiwQ8OqlK9qxtJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261892;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
	b=qKk/bOuL63x2Pm41Wa5CUp32r2CL7iJPTuKslgcHA3lmA/+Nuoa/LtOdhX6zBjoM8A/M
	 ZTxt8lAqZ0dudof4QZ7nFRrGpxPqyDxXLm5lpk95Wla6Qt/IubTHZZxCBoZx8bFWjpE9U
	 tzAUvHLfUFaKfs7g5/wspvEOsB63puHZNJssYEnEzvh/ruBYrZFT9UpA5aCrpjSRRJtGQ
	 hJUzrRgDWBAWt4fl2KKrvfCnUT2Y3nOdCzyEoebbqfDz989TTVjkeDPXO6SLVkL/r9oN/
	 9i8f142re2wNNkcTYdMN+h8YQ2wRU+M3DYP62SBmzoFv5Rdvx1ha+UFWRHpdT1paGAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hudvpiGf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WjRowXwQ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF37B606A336
	for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 15:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF37B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hudvpiGf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WjRowXwQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
	b=hudvpiGfJT/qcRLZJRLbUt76TiEt2lBCO7BxjV0lk+yn5bfQC0+L/qLk39O6frBXYTZe55
	UVjGug1+u3rc75qNJqQ0kiXJuUWVIHPN2cbywI4YCt51n5EZdL1SATVyts6ZhhV+6F/otu
	cg3O+Edg5nCL5lrh59imaBlJtfpP2eI=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-554-7-di44asOlWK5KijQrlnAA-1; Mon, 14 Dec 2026 15:24:49 +0000
X-MC-Unique: 7-di44asOlWK5KijQrlnAA-1
X-Mimecast-MFC-AGG-ID: 7-di44asOlWK5KijQrlnAA_1797261888
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4e1fecfe012so2413193f8f.3
        for <rcu@vger.kernel.org>; Mon, 14 Dec 2026 07:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261888; x=1797866688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
        b=WjRowXwQj7b0LpQGfaX91vbDJ1scLJNRmdyq7SHGGlrhSsILZ6qqi3m+KuDwgqBd/l
         iIV5IP4gkZ8jHQVJrO9iL9lXwL0XkF3sI6USQPexwgtcQcnC2Ce6cYpw1tACGgk0+dLt
         Ecz8zAA+uQz/BKnZKwPbBd2GWM6WZwThRYV4mmmFEl+6+SCQ5fflv0Z8ZGj+k6ggGGc3
         8johRl2ToPKtwVqFTIAqZ4tfnU05eglDVT530NKrOeBh3ZJQxTS/V5e0BK/Wk/0C8euZ
         Yzvsm6BxK652RoFbwhgfhtdx61rhrOxekcus/c6I+CP05iPbOecq8gLHleYEh4K8vpBG
         UJYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261888; x=1797866688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v3ZxlCLKQww7owTOm5vPRAwHubSXUro/9OiRlB2Hdmk=;
        b=ro5I2yLucKuWv/nSX0ePhaq+1dZui4Zk3aKLM+CPFvcUajhArqp20BdwfqKhgs7lgC
         8/IRa460wn8diuVJKIbZgbuRekICU9j3aSVCBTvZ5QFQ/SHKD8OOWrr0W6guNcWVOTsn
         T+ehZdA9DP/JXx/l1VsJwQtYgQopmN97pb0owWflUvXMtYy7vruTGJy2+sYXllNNU1SJ
         FGk04vFf9fWMk9GQSpH4kMZ/VMWooFjRHeTg3qx2C/2NWha8nox8Pe14JRn907dPOHFN
         2dTwvGyRD8pvsws+bTwJPFCUugxW1UGRZo6OQr3N5im0Z7fkKtS9ZPSTFJJhauByXY7S
         BeTw==
X-Forwarded-Encrypted: i=1; AL+hErFOkdglysJfgRhh6SJcB87yEGN4YVe6GvaePps4FDBbDNBgiv9Ru8EW6mLks+7974zl5Ok=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKTSS1SzBQLRcf0y9TPGIG2z1ZRhf2unYEPl33YEUO2d1QqCmJ
	9lhnUlHP2bPlFTpOGeDWbhJeHfLlQv+5+WSklv1YBUrsfikSGj/mUu+tEd77aJg3qkJ1/qaVk8Y
	hLRuQoyTP0VbzLDqfBgGU6s7183FeeF2bAFYb9p9MT9Y0Bq+Uovjz2A==
X-Gm-Gg: AZFdTZdAqapKnIJ78FV23eOwdwHhpk7xJu3rLXnK+kIiKzY+G+E9R/p1Qy3KzalYGzY
	Uf/Fi0o4WZvp5bOUBRGokGcZ7WUhex0jiJSbsNByjV4gGBLsFStewKPPNKkJYw6v9mAbm07a7w2
	nCKTLg6IKoJWxPgdHN4LJaH2ehBr3b0lQWYkafU3AdBgW6l7jge0aGQ3LQfRWqQlfIticdfjSVj
	FSUyqdqepUFuXui2KeHCQGIflsSFvsrki7EA6j4ygDNT6D3wzYMt1LsR1rXgB33nJVjx7OeFXM/
	XxL8joj+gIOsJEWGsP7EqtvFJnwpkKCtckHUkjR32VJh3sYUj51SEpM4oU9RwaCwhy6VE5qvyKf
	RwQd6qz4q0UnjKmXq7yiBYq81BMlf366m2JStLSM5bKQRVb2IGudL32GrYPCcXehfGnQd82ZkYF
	1E+735BCuUCLzAJQ==
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr10288657f8f.35.1797261887551;
        Mon, 14 Dec 2026 07:24:47 -0800 (PST)
X-Received: by 2002:a05:6000:2f86:b0:4c6:e973:cf27 with SMTP id ffacd0b85a97d-4e55a7d9490mr10288575f8f.35.1797261887157;
        Mon, 14 Dec 2026 07:24:47 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ced4sm11074105f8f.43.2026.12.14.07.24.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:24:46 -0800 (PST)
Date: Mon, 14 Dec 2026 16:24:43 +0100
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
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v6 6/7] Documentation/sched: Add fairserver to
 sched-deadline
Message-ID: <ayAKO81EMctajjE9@jlelli-thinkpadt14gen4.remote.csb>
References: <20261211-sched_dl-v6-0-0ccc98cd8c98@linutronix.de>
 <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>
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
In-Reply-To: <20261211-sched_dl-v6-6-0ccc98cd8c98@linutronix.de>

Hello,

On 11/12/26 18:51, Sebastian Andrzej Siewior wrote:

...

>   A main difference between deadline bandwidth management and RT-throttling
> - is that -deadline tasks have bandwidth on their own (while -rt ones don't!),
> + is that -deadline tasks have bandwidth on their own (while real-time group
> + scheduling has throttling and real-time task have throttling via the
> + fair_server see below),

This is a bit hard to parse. Maybe "(while -rt tasks don't: they are
throttled by RT group scheduling, if enabled, or by the fair server, see
below)"?

...

> + By default, the runtime is 50 ms and the period is 1000 ms. This reserves
> + 5% of a CPU's time for fair-class tasks when they are runnable. Real-time
> + tasks can use up to the remaining 95%. The reserved runtime is shared by
> + fair-class tasks on that CPU; it is not a 50 ms guarantee for each
> + individual task.

It might be worth adding that the fair server is deferred, so it only
kicks in when needed, which is the nice difference from the old RT
throttling. Something like:

 The fair server runs in deferred mode: time that fair-class tasks get
 on their own (and idle time) is counted against its runtime, and the
 server only runs when fair-class tasks have been starved long enough
 that the remaining runtime barely fits before the end of the period.
 Until then, and whenever no fair-class task is runnable, real-time
 tasks run unthrottled; they can use the whole CPU if nothing else
 needs it.

Thanks,
Juri
