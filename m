Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223104;
	b=X2sv9azII9Zuo+LLRbJ/fCiqP5675wnKK0ZOSed/7COfJxPyooXf2oS672H4KuWo27OF
	 sGaemfD+0mV5bkWeqnNjqTOoqeLVnaiQ3BBN6Rx5gQ89+VBl0khxinorRO12/n+YH7tQ2
	 F8Zn47PuSkEdVyozQ1U76HDB7M2J6zN5r2hbW4QEAqszlbnn4ZO3MRSX80VkgMNPYt6hY
	 K43ehEhqWxVm1zqbYPOYM5blyPpWk3jeqzbscfsRYktEQOA2ONsbbzjqj3au0NjepXHDy
	 OjzKVifEz16vX8tr38RvY4QKhG6KVGVy3yiPP+epkeCtM77369qJfdso+r7C0PB0Y5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223104;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+haH/WEOi+NY/dO1xpN1ab2EW8JhBp8wDrTagJ8/dP4=;
	b=LqYog7KNW8xsF/g1I3WPiNuCYHC1SOAUDnoWN1cZgnYCl9GHji7Jy7kGB6IxKsyhLzWa
	 hY3XrIx8opLdKTks7V3jmfB72lR4BICY/Q3YxQa/xEp24i4rTPEio24wlPEFqtzaI+YhP
	 zx/MNw4kkn8v5/znOPQhDcSZtCbNeRmY3sdaBJhxP/KUmkiHPT7iHn0prsIbbZJ66k+zH
	 2oqKpSL1gbIVfoRXImS7wD1M5ymbMbD20rSYnJpCIdseP+IuH0+Ji7F5FOsa+Sii+GNte
	 l6tHKWHznTkLUZlL11Swpa3UTuaUhpx2myRmVfLHioJJ+2F6khArLi3HBw9iUKhcTEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="dvLy/gXS";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OQ9K2lJn;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930A0606A31A;
	Wed,  2 Dec 2026 14:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 930A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=dvLy/gXS;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=OQ9K2lJn
Date: Wed, 2 Dec 2026 15:51:40 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796223102;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+haH/WEOi+NY/dO1xpN1ab2EW8JhBp8wDrTagJ8/dP4=;
	b=dvLy/gXSwD5xM6d4jH21UQKBD0RLVgxrp33TVooqGS0CncdOPAY2A0rpSR+DnV+YQFGltj
	3Lj1OfCeovHQTLsXyDpet7VdXgKoiuvAQoJqwWxFfOO5f/cojEynw716zVuDfAH2WPSJjN
	Qh74JDH/UHUlXG5ly3aktizoAxSSIjKS7Pqw1Uvhq1u+j7JvjL7NghBgxMqlC6/OZ9HSMQ
	SyltB6tpp0ShEg0TRqA7Azj9XTHhE13k8suaXJ2tNCCCwT+ou2xfgcG7Bnhf6YKGUU33v7
	p5GMD+SSpk/VWS+h8R1BEhYHI2qzLwP4k4u/FuGX7grIXnbnSiD0rFOWJAw4tg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796223102;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=+haH/WEOi+NY/dO1xpN1ab2EW8JhBp8wDrTagJ8/dP4=;
	b=OQ9K2lJnb/yh/SgGmEbxeG66F4M7FZE8aaTmrqX1pgeoBTBmwRXpHANtHtdifC7Ssp8gyH
	Z4JAlRESGKdl1eDg==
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
Subject: Re: [PATCH v3 6/6] rcutorture: Make BUSTED-BOOST disable RCU
 priority boosting
Message-ID: <20261202145140.d6CKDK1v@linutronix.de>
References: <20261121153552.68941-1-jfern@kernel.org>
 <20261121153552.68941-7-jfern@kernel.org>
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
In-Reply-To: <20261121153552.68941-7-jfern@kernel.org>

On 2026-11-21 10:35:52 [-0500], Joel Fernandes wrote:
> BUSTED-BOOST is supposed to fail because priority boosting is broken,
> but boosting is now always built in for preemptible RCU, so the
> scenario passed.  Boot it with rcutorture.boost_disable=1 so that it again
> exercises rcutorture's ability to detect missing priority boosting.
> 
> Testing: kvm.sh --configs BUSTED-BOOST --duration 10 now ends FAILURE,
> with 82 of 84 boost intervals reporting:
> 
> 	rcu_torture_boost boosting failed
> 	Boost inversion: reader got only 203 of 2000 ms CPU in 4003 jiffies
> 
> Without the parameter the same scenario passed with no boost failures.
> 
> [ jfern: Follow the rename to rcutorture.boost_disable ]
> 
> Signed-off-by: Joel Fernandes <jfern@kernel.org>
> Tested-by: Paul E. McKenney <paulmck@kernel.org>

Reviewed-by: Sebastian Andrzej Siewior <bigeasy@linutronix.de>

Sebastian
