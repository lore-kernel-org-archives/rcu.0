Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583481;
	b=GnqQXyq3VdKHSdnnWeAFZewhgEGW2dyMEtr4Oqusgxre4y0be9GSIyEDdmRnUBwt/KlA
	 E7wqyGMNN+0ZGu2Ifjb6FYDzHmhMngN/aCKpiVPWvPhasLjiYEFh9g+M9+2bNFXtMg3dW
	 sv8Qu+g1uCZPpwhV8QkqzmkKb3aSM0pU7wcCuzMQ6KGJLtjgkaJCSIhyIKNAwkcVuIDHY
	 35rurGlhc23hOKX3oa7Nfjbf9CKAJT42vn5B4Mlg4OE9CIE2PmFqPMpdWFKDkvzIoYCdE
	 KkgPvlNQRsSTmUCrpYCvg60S+5/ah1vRzIqxGhZBphN7H0oleF25kXFtUQJjifmCkaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583481;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=EWSZrwP2FfEZd2Tda0c99P8oocLcePPoGM1G7zgVTvE=;
	b=EDJZImvjqI+9zV1HTwMx08T5GHM5UKxCcFSvS2kH/LJcMhyK56kYQPtPsz7fMbd2y2cV
	 923sb5U4GVqwuB6iqKI9+CrhFrJZeMYiHgZGIaVCWEPEFQ8j5zLmC3xnhB0NtcIWqd1Cr
	 52oGWjjWL4dUlnj081e0hPf5g695yQc744ylcY8VDW9assI27TBjA6Ic0R8TfX0RWNWgN
	 12DCUYCk1Wvg3RIXLZR+4BwLETycjhNsOLoCC7xxqQaZfUtOdCo1kkMBnzexvmcRioJeh
	 MMUtHdGnIEkWEGtsnhq535nTNUrFy1LiWX3a+PI50nOByfdv8NJVkLOky/VEPNVJnug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=e8UTyaTt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="C2Ewep/Z";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE0A606A331;
	Fri, 18 Dec 2026 08:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FE0A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=e8UTyaTt;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=C2Ewep/Z
Date: Fri, 18 Dec 2026 09:44:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1797583479;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EWSZrwP2FfEZd2Tda0c99P8oocLcePPoGM1G7zgVTvE=;
	b=e8UTyaTtUVeYMOLzB35NyrphNqcuFNb64ny4Pmtoa61OQ3DymXUyNN3wWzpITF/vyeZGtA
	I5kXBbAX080kMeG804FAuXjrDUBqtm0UpodHSJhxveXqFjjPhSfXdpUH7BnU7fLfS6Dugs
	LjiIQEgYyegDHWJWfle7PpYFiOFHeDv+pYg2U+jmFRYGbrnOJ7jLrm2n1HCpVMjmT567fX
	D3NlAU4kcGB2WQ8ceJuDvEnpfDk6Hv7H55H6//3BFmYpCxAXJcTzgE8Z0GNZ333OPdP04K
	SMT9xFSdHRYN/iNCpwcx1E56RV+PImW7Ti7Eoj5wnoU8vpm1HuZ5dbL64/Jieg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1797583479;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EWSZrwP2FfEZd2Tda0c99P8oocLcePPoGM1G7zgVTvE=;
	b=C2Ewep/Zl3ZRSYsEfnj1zoN73IWzpary00TEi/rbwKVM9AOrNnpTrc/ZczN7Mc/jiq2JVN
	abB+xW4s2LcBcBCQ==
From: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
To: Joel Fernandes <jfern@kernel.org>, paulmck@kernel.org
Cc: rcu@vger.kernel.org, linux-kernel@vger.kernel.org,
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
Message-ID: <20261218084437.ij0WQwgA@linutronix.de>
References: <20261121153552.68941-1-jfern@kernel.org>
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
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261121153552.68941-1-jfern@kernel.org>

On 2026-11-21 10:35:46 [-0500], Joel Fernandes wrote:
> This is v3 of the series that rewrites rcutorture's RCU priority-boost te=
st
=E2=80=A6

Any chance this gets merged?

Sebastian
