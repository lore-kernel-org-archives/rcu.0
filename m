Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597611;
	b=Xy2g8t8fvVDQaTJJsTndSmd0CUcEMx66u0XPHQP9IRJh2b2KVfwu7NqrFwSKmVOXJuMU
	 j1nufXep2Jpw/vCVcINsFgmbipzTGcYZ4zp18qifIQCkyj3JZoZv1YRyB83sbcjrSYBpC
	 BfOHUuoMUlFd/VGYrwMwXn5YOR2/RcJVXJ+ttSkpiF5h+m/ZUShlrvylSRw1Qt3Dpyaj8
	 v2QKtbNshyF/2UvXH8AyLYfpfegy9HjTHN2wK/NofshY2GcmvAM+3noDKviM7SmwJBwNR
	 xaQiyLdKu3Ab1R44FQk9ipMrCin6znKKbMaDy5QFT6yb3Z/luwN/j3wSECZv7JSuvlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597611;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
	b=QWQaEBYxhgfCHAzV2hShElrR2W0W2TRU677UiloOEeKmIIcb3WJZerkUL55b6AjMgBYe
	 y4NN5X4em6R+jXmb9Pc0vRKEpWF8N+jiHf+8b22p7deDR6Ek93zD29hvM8ip9kjO1XodP
	 sqE9GnshIUWG03G1VeTxZnZDG6AabTygvlkANLD1qDXrf6bZ+1KxD//rIPxaMorc7r8lA
	 QEw63RrEDBO0LFfb4/R5V7iN5scW3cxNXBZCtO4RsU+suTS41hdPg745XbJxdkKIuEu/V
	 fd3sGvqvty+wi2xH8qzMQMmZmFUmpV/jYwJYKSomG7Vrayw7AMNo/QX3amhraUNIVRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iDnkhtqf;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QX5Scq31;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E42606A697
	for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 12:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E42606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iDnkhtqf;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QX5Scq31
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797597610;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
	b=iDnkhtqf6TaLgNPhcxgZugWVG/hHDYSEG5qIm3dpxw7K6xfa9UscsAFdNsBF8yFFg3RXWk
	+LQM4Ph2caWFVvtIufCSMP43gcwRIH6u9qnLHr7aLV0iwalMZCrYkyLGGElrhrvy5IiWLu
	y+5H4M+InOW4IMQe6Xv70a1oRJktXbM=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-472-bNhiBN-yP_mJddJjJTicdA-1; Fri, 18 Dec 2026 12:40:08 +0000
X-MC-Unique: bNhiBN-yP_mJddJjJTicdA-1
X-Mimecast-MFC-AGG-ID: bNhiBN-yP_mJddJjJTicdA_1797597607
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bbc325f62cso12990355e9.2
        for <rcu@vger.kernel.org>; Fri, 18 Dec 2026 04:40:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797597607; x=1798202407; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
        b=QX5Scq31eJLF/iaTKHpNEgdwfE3HrXALE0ljSLt02B0Cpk1T8T3sXqKKb0+9Bannoq
         fE/kPnpkI293FOZeo2WoNhWEd7pWWh4Qpu7qaoVzE41fGMLUWEFRCMykDUi7J5YxcjAK
         6++PmxgMx5H18LYFhT4mVAFhRJ4zPbMg2lTbikRc0fMGyDURrpw8VkhoBouX4UNOUZkz
         xXC5BJGAQ9ZDjzy1iY2RCgAL6OJjZqtnMiNQof0eboor07Q7D0/2geN3ujtVCnoBES5n
         4KI6W1Si+QuakwE68JkdLd0NDKyOSzlJeXVfAZ8hCz5z47mT7MytgI0AzM/8/V0sa51m
         M5dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597607; x=1798202407;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xcP2nTzvOlzPk0sCRY4+HMOdlsE57h4gEfIwLa/fE8w=;
        b=PmiIPsA0SKK8SdQqjziMnaEJ6P5gzrT/Cj2Axtwr7SbrgiZmZyZHkkMbOz4Y59IcLQ
         Qmke3v3ne/O+vZBjP0iB50eI+thFRMMdCGDb4XZWPM6ltkCBEiz/XUW2ST9aUx7SYEIu
         U4InD/f/Qkz1ct3at5J1RDUkqqAgy2hwv5AfTSiZIClJ4CV0OMLNwUIgMwSRDomsOIp0
         gps5Z2XKb1zsEZ3LTBuDwvNOkjcKz4Zg89Sjiialn45PC/fFbglBY1dzpwTUEacCeSn4
         ZNzaJm52bu99zBEjGCE60elELPHeA60aTLwW2GZGWmvufSeBVlBiVq0w2XqRFlZsFiaE
         kTZA==
X-Forwarded-Encrypted: i=1; AL+hErEJF7npwzw28MhxDfnFkixPTalLzGYFj0I9tqUtzvFTBecSuc0DjViKhTxkmSPmw+C0GMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdaowQQ6zboz8ulznuhuTId8tq1yUH9lOtNyDHoi/X4EyL6riJ
	SYBQq+U+CYXk9mfB8mIGzxnYzSNE+pUMUy0z+bs3tFgtFgTmRaWDQ+VCYzQgujKx/EFN+FMuT7F
	tlc73kB1N5RW/R9jBuuso9SdKzx3AV8NMmZAbCMtzAUXmI9XhuTdMZw==
X-Gm-Gg: AZFdTZcNJ/5vN+DwR9fCqg7+Cdp2hEqlBVDdt1NrEVsaJc7uR/ggigZwSDYkXvyk+xI
	y2f5Nm5eyXhVhfo2h6rOvIENNYYq0H+z9UWTDbZUbs2j7cMjECWxjahMWy0sA/W1N7cZOn8i3P4
	ERZDg3NlnnyVDg0lK1FLCX6VViIWn8exMF1T8mFFsFkjitRXgTvluCj2myo7s2RR8gk+lLmkGBw
	5A/pEpakL77XvOWIT7xTO4zrsWOOSAPNfF+OAKIOQ1v/5p59uRNPloxx3eyWoGFyX0ecA1HHkru
	IA1iFkfJiuaItak+o/P2bnQ0EWYQAAVW0pwgQ9+Df5ukyE+cNJmDcgXy3w4pPVMoktepcyb+BsB
	cDmYai6FQ6d2q/GnMP3cg1vgxy56lRPCgjW5paPGAlbw2kYOWD7OM19ODFFGVDnqD6JBCyZt8WA
	aZihmxq2gn0h6K7g==
X-Received: by 2002:a05:600c:4e50:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bd9e0fdc4bmr102445355e9.14.1797597606803;
        Fri, 18 Dec 2026 04:40:06 -0800 (PST)
X-Received: by 2002:a05:600c:4e50:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bd9e0fdc4bmr102444645e9.14.1797597606412;
        Fri, 18 Dec 2026 04:40:06 -0800 (PST)
Received: from jlelli-thinkpadt14gen4.remote.csb ([151.29.61.168])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfe1070sm346738445e9.15.2026.12.18.04.40.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:40:05 -0800 (PST)
Date: Fri, 18 Dec 2026 13:40:02 +0100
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
Subject: Re: [PATCH v8 2/6] sched: Issue a warning for sysctl
 sched_rt_runtime_us on !RT_GROUP_SCHED
Message-ID: <ayUponCE1Kgc15ll@jlelli-thinkpadt14gen4.remote.csb>
References: <20261218-sched_dl-v8-0-f0eef46f2941@linutronix.de>
 <20261218-sched_dl-v8-2-f0eef46f2941@linutronix.de>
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
In-Reply-To: <20261218-sched_dl-v8-2-f0eef46f2941@linutronix.de>

Hello,

On 18/12/26 11:13, Sebastian Andrzej Siewior wrote:

...

> +static void sched_rt_proc_warning(void)
> +{
> +	const char *msg =
> +		"sched_rt_{period,runtime}_us controls on SCHED_DEADLINE admission control and\n"
> +		"it has been disabled.\n"
> +		"RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{period,runtime}\n";

Kind of minor, bear with me, but my v4 wording [1] was for a warning on
any write. Now that it is only printed when runtime is set to -1, maybe
just:

  "sched_rt_runtime_us=-1 only disables SCHED_DEADLINE admission control.\n"
  "RT throttling is done by the fair server, see /sys/kernel/debug/sched/fair_server/cpuX/{runtime,period}\n"

Thanks,
Juri

1 - https://lore.kernel.org/all/awVi0VQJCBNYc8u9@jlelli-thinkpadt14gen4.remote.csb/
