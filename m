Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223040;
	b=NPy4DtyZD9utDfaXTQbl0HWgspki3+fSEeaV8HeiO48Qc+1N7UTu6zaxU9xZXa7yYsL/
	 dU+WPvIip+4bbzJvBh7x+acHQbXi1AyjJRCNL0lomOUwZ/SPAzoMbIp04GPpdKP9GadO5
	 2D2PeW7VOUUH9U0FnWZPvLrWVOZQRIUyDognXgH6EI/mpDLJJaITecrUGQHjiaXRiS2JA
	 MiR8Ch95TBMQGrEWMtSlb42pvqhGwWXvrxwOrgiYwDRaYORcYokNrrCyOTWtYK77AEEt8
	 zfz40P9b/e3x+uLeAJF/dvzVwJpaXIVbHMqYTX+R/UKke+u6LIuQvTqQ6fDn+VL4HrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223040;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9VMp+PmG1bQxO7ZxjPI28Vl7JC3n56YS91jobrKmZT4=;
	b=TYRIgQes6QIPnmRPK1TwQmVuWrsUrDQyxyMFi3TwOjAWu74aMMGj3P+mJSZebitVeSls
	 J1mdPzAgBD0skbDeQTc2vapgmtwboOvBTHyeJOreTW2V/V2KWZNIWsc63YHrjV82+0wx7
	 jx5SapU5CnkEezRoyFMbhD2nwoj0YOZQzT3WVyfmMeQ06JlklgrNyisgygPDqsoC3qzO2
	 dkzwtKAgPdJxnLlhegSoDFBwAi8aZ147TuFCE6qk4YwAq/n7FqicOOsMGPLG/avSC3xbW
	 iryyMqogWgWTPePkhCQhpSNRZBrSnxhw60LJ5zptzjB8s3RyalsMWM5gzzpmgCX1uRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QgWi5Jjv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wwHYTET1;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BACB9606A327;
	Wed,  2 Dec 2026 14:50:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BACB9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=QgWi5Jjv;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wwHYTET1
Date: Wed, 2 Dec 2026 15:50:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796223037;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9VMp+PmG1bQxO7ZxjPI28Vl7JC3n56YS91jobrKmZT4=;
	b=QgWi5JjvLc+6M8tNj0mWeSKtxd08JMZHoiM0ob8BmdWZn3fPag+wX9M7CugOOHMNHmndVX
	+DUBaGkhAvrjWqFDKC8Y09I0Fokpn1qa9Cent1vEAQXxK4sSpVDIY8zyiEycDg87DieNmM
	09PTydukOup+23WBNAp4EHPPTqQQ/WzH1XAg8Ea2/x1tIs6OqvKu8WTELhacQ1ePbaTuN0
	8WGw73bqBmavl4N/Z9VUz9DFfLXbRl58T7xzoPxgVS+D7RNyC/Z+SKXeuCe40gSVnLSAB+
	P3vhVmNYEJuLkujRKdHbuw0KeCkpkBoq6JXyyD9pSspccG4YExAsjnzMlyzVSA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796223037;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9VMp+PmG1bQxO7ZxjPI28Vl7JC3n56YS91jobrKmZT4=;
	b=wwHYTET1MA0vprmlUT3btPoeRYoNT5Wn68bjxtMNrAZdyOWn9ylnUkcFUd7M/ohEkJd5DH
	nIKzRzuteewLhHBg==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Joel Fernandes <jfern@kernel.org>
Cc: paulmck@kernel.org, rcu@vger.kernel.org, linux-kernel@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, Davidlohr Bueso <dave@stgolabs.net>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH v3 5/6] rcutorture: Add boost_disable to disable RCU
 priority boosting
Message-ID: <20261202145035.sB5vnf9i@linutronix.de>
References: <20261121153552.68941-1-jfern@kernel.org>
 <20261121153552.68941-6-jfern@kernel.org>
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
In-Reply-To: <20261121153552.68941-6-jfern@kernel.org>

On 2026-11-21 10:35:51 [-0500], Joel Fernandes wrote:
> CONFIG_RCU_BOOST is now enabled automatically for preemptible RCU and
> cannot be turned off, so rcutorture's BUSTED-BOOST scenario, which is
> meant to show that rcutorture detects broken priority boosting, can no
> longer break it.  Add an rcutorture.boost_disable parameter that keeps
> rcu_spawn_one_boost_kthread() from creating the boost kthreads, which
> gives that scenario a way to break boosting.
> 
> The parameter only has an effect when rcutorture is built in, because
> the kthreads are created during boot.  Document it in
> kernel-parameters.txt.
> 
> [ jfern: Apply feedback from Sebastian to not create the boost kthread ]
> [ jfern: Apply feedback from Sebastian to limit this to rcutorture ]
> [ jfern: Apply feedback from Sebastian to fold the docs into this patch ]
> 
> Signed-off-by: Joel Fernandes <jfern@kernel.org>
> Tested-by: Paul E. McKenney <paulmck@kernel.org>
Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
