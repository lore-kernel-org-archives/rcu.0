Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615437;
	b=wgUH3WmndYsVMeAHJ5hhk9p/Guxd1u9LxxbYHiFz4+mGT1yER+7kZ0yBfRZlSm9RajQz
	 67VzfThjhfgcRdABokL3Vb0P8XKiqlg3XjWSCloCWjoMgQYBNA0313t5/SXZS9ZWyI63d
	 R21kkGyvrnobA3ksM+svEC4ekcjIYGuYgREEVmEeQfldUOQGGbYXWwb2Vb4oXKndoIVHO
	 uPskFGVR1bPZWA3hVgj/KozkYmsty1bgBydH6hAtl+xYkFsFeuD5/pYRz4TobJOrzEHmG
	 XN74SXO4owwRqFUOKHeW4V684TGCnt3H7KZ4a1Sqtwts9IInLvQjyHxnQyAqZvSlZZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615437;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9A3F1x07gaApvEnbWocS+ExnZx4YU7bOCRZQ1iYR5Cc=;
	b=CbeBN89BeB3iMeihjmu3ItXVqWAT/Rqxd7RYxwWfRQ+aJBEa8aizzd4SEvWqlXHVCbsc
	 exjJfAhjhZx9CzV8SGlheWXYXksmkG684xt84UT7V5w/uZQZIC1cexrHwrD65OQz3j5g6
	 k+x+FcTmsyFoqsGQxL2hUEXIPxg0CW/69gOSajhboK4uBY7NYnfo8r3dXcktDxnKEz1Od
	 d1K8mpxcLbFdDZkmqxkWhvuByePfwxDrU3eWRW0eQ6KcIsO4ZpKsc54VT9XZEk7481kMh
	 vGWS5dVVAdngO3s1TsX0l6r/kRq0DDYh5/wHYqivkHVWTIbQiA1B8kvtEHPoSuFQtSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dkJz5Zmj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=IKQqdKgW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2EF0606A32D;
	Fri, 18 Dec 2026 17:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2EF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dkJz5Zmj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=IKQqdKgW
Date: Fri, 18 Dec 2026 18:37:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797615434;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9A3F1x07gaApvEnbWocS+ExnZx4YU7bOCRZQ1iYR5Cc=;
	b=dkJz5Zmj3FR2iyYdTp2KeMCsthFC4yPzMeXprjzoutEyEDFREKR6Riz7l7lblytPke1quO
	Wul6EMYQhgg+3tA/aFMRm9SgFCn9XHj4NtxhczzluavOheQotu+X3uWo3iz13KjBPmcZA8
	QO86AMNABN4/+aiOvMHoKVCxsVEJtU2zkL3BsbZ0RCp2gSNsDIsB8DS8E06yo2wj+RxUPc
	U/ZJ5lUV9V272vf8I5OEQ+64Stbt4vkju84/dB7sAxFJ0HbvlX69RgZ5YhuHJrbDozduIQ
	XZzFQJH55/lVeU023RJejZBIgHS44TUaN32+KjT6+1eCHkz0g07n8dwMns7TcQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797615434;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=9A3F1x07gaApvEnbWocS+ExnZx4YU7bOCRZQ1iYR5Cc=;
	b=IKQqdKgWF2HZogA4SocyL7cOK4Tt6sKUELS7GZqDup2BTvVj2yz5iWIaVo+iks9EzQT6K9
	CR5xDJs1WNA4DRBw==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: "Paul E. McKenney" <paulmck@kernel.org>
Cc: Joel Fernandes <jfern@kernel.org>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org,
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
Subject: Re: [PATCH v3 0/6] rcutorture: Rewrite RCU priority-boost test
 around a CPU-hungry reader
Message-ID: <20261218173712.AF4UEOSI@linutronix.de>
References: <20261121153552.68941-1-jfern@kernel.org>
 <20261218084437.ij0WQwgA@linutronix.de>
 <0d267010-4824-4a98-8e45-4c77d7a215c7@paulmck-laptop>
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
In-Reply-To: <0d267010-4824-4a98-8e45-4c77d7a215c7@paulmck-laptop>

On 2026-12-18 09:24:55 [-0800], Paul E. McKenney wrote:
> It is part of Joel's recent RCU pull request to Linus, so it should show
> up during the upcoming merge window.

Great. I was waiting for an "applied" email but in that case everything
works out.

> 							Thanx, Paul

Sebastian
