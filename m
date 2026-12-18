Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797614695;
	b=yaYJ6IKruxPyv8rBjFpFHB1HXaLPwMFgFnZ9lMz/aitaAClIHI3JLA0Bcr8f70PyFiLA
	 iz3ua8+X4jb+J7BQxd56XewsHWaJiE0/zkd3ZaKYqcGDgY8bPi+TKg38YuVf3VQEN4XS6
	 FTp6615easaC6rjHWV1kRM/viR7f/U2MpYhWKQiujje5QjBDS8Pg+2itWnCtWX7qIy/Qu
	 /wUlk55MIXTQq4ZTKxa0kMd0KLQKYAeKJwWMA7d0xH0BpQG+vqAddoQubhIAsGbisb8Np
	 c3CN3toUF/7Q+H7hWucbXCR94qwbWD6A6+i84BZpWA7GQlRWptj0FwzI6KwAplZo2Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614695;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nFB+J7tEEjg3bvyuja4MyWTTPzwX41G0kKuqulmNusE=;
	b=W9oBdmZV9YxXsF88sNfX0ltoSzEAATEImQDt4ye+goqmodGyrwMDGdmBuSOdEp3LeAp+
	 p7Qey6d8F2N75J+dFGRalcEK7eqPBFlcENwapUyD0za8tdeaTNIh4NPfhOy9C7oZLxonA
	 vT7PsS3oEwLVZVRFz5fE71Jf8OIHOgnV4wU0pcJkmarl3e+hgxN8HWRk43UCqfGwIZm54
	 nXPOwiwU6b/lEiNLY06RTm5W2+3uEWOdrUIaxiuIcZ8Cqdq/qCvCdCZBMSH2L0mr+ZVbf
	 z7KwhYorUvkyYFSvZrnAvVRDxfZ7OVzdIviiIpMbd+I1IPxBh2YLOw+Q5A2wjlipKUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE20uOFe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AC0606A32E;
	Fri, 18 Dec 2026 17:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PE20uOFe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6215F1F000D9;
	Fri, 18 Dec 2026 17:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797614695;
	bh=nFB+J7tEEjg3bvyuja4MyWTTPzwX41G0kKuqulmNusE=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=PE20uOFeuLk/TaFe54UHC2waTDOjd2GuI7c486XGLDClS+2B8UgdeBDQA6YhS93pj
	 myjwin7+UzwnAeegyTujG4CXO21IU9l7c4JHz/3nm97aO/PAO1z4LbhkJQPOTo1syH
	 YWkdVrJa3SzsGg5lrigG3J0wl3620XBTgUq4IgvKON7Qb9zDh2VM6xCow0DikqPY8e
	 JwjIs+gcQlvg+s5bn9nRR6mwGLD6N1AowampdZXc9YuQLFiBi0hmI707NWlovI1BUx
	 PU4FBqg9fMFDiPOH5xSAGpmTiscaym+FcPt+WFdcwZRqzKB0mNAvXxHNTyB/ovYxNd
	 rj6Jt6yhBKh1Q==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 24270CE1204; Fri, 18 Dec 2026 09:24:55 -0800 (PST)
Date: Fri, 18 Dec 2026 09:24:55 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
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
Message-ID: <0d267010-4824-4a98-8e45-4c77d7a215c7@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261121153552.68941-1-jfern@kernel.org>
 <20261218084437.ij0WQwgA@linutronix.de>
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
In-Reply-To: <20261218084437.ij0WQwgA@linutronix.de>

On Fri, Dec 18, 2026 at 09:44:37AM +0100, Sebastian Andrzej Siewior wrote:
> On 2026-11-21 10:35:46 [-0500], Joel Fernandes wrote:
> > This is v3 of the series that rewrites rcutorture's RCU priority-boost test
> …
> 
> Any chance this gets merged?

It is part of Joel's recent RCU pull request to Linus, so it should show
up during the upcoming merge window.

							Thanx, Paul
