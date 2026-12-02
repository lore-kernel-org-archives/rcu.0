Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223154;
	b=WGmnDSlSNQ4qCowC9A2Zjfr1a9WbcSjZ45WqCVZcE8dzeY9irQHMH6HFWiPtzY1hUgsP
	 JLNglnUV4g4XRZZUIzMSTR3wWVX+Cb66SQ7I7Lwch3D+SApNzLWxQMLpGfMm9EOVonfnl
	 Zr7kUIziAOvBEtQcC986Gr7dVho26PRwodnm3v1ypklMhRtt/cOgmLA+jy9SYwxSIPJ+M
	 u6NF0DvbpjDH1Cv+Pgmn+owChz7eac19i2Mm/JBJYoxT40TuLZQ88DUUk6f9pXYGwz/zy
	 WgZ9VkNG2fFpXOdYPMUuq6aE6VxG6Pmqutb4nwLpp9jsvl/1DvoX4Kr43SbA7+M/wew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223154;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=GGOCEn9XtqDfiI+CYLUCwUiRBLkgoRErEUNzu2i7tSU=;
	b=mlv8HXlrjqrXxCYla/TAubLkbvls1MMupFmtoS8ujDjxhre/r02GzUOJ1UujqPT8tkuW
	 1ah0u6AskNUJqZ10B47x7tecXe69gLX2MQ2gtD5rn63dTqw2s2pPEndMdihmzBIEIN+bb
	 GD66xRQq4w13CMcYj7wb8eqozN1lsWLeAh0PdjBjCl24vNJ7lP4snF2sF3yAOfFzKMNyB
	 i/wRfaW54TBAu6ZorJXV6AXIo4ayGKSo1v+tigSZWR5rNdwcHM0A/tooJbGngn3RdIwDd
	 jK+7beNF4eLIJksBybZicR4pd4hKiXw1rvKffwqSxDXGr7+kzWU0fPY7IC3v4Wkq6DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vXzNQPmA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XqmOvtFs;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E867606A31A;
	Wed,  2 Dec 2026 14:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E867606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=vXzNQPmA;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=XqmOvtFs
Date: Wed, 2 Dec 2026 15:52:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796223152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GGOCEn9XtqDfiI+CYLUCwUiRBLkgoRErEUNzu2i7tSU=;
	b=vXzNQPmASKyNovYtJga3Q+g3G6HfmGaLM6vspHEnpxzDevesGmilIdM/Ij6QI/TRG7lf9J
	yBq5Sdi1dD/LGrl0hnKKcZlG56e98cTv/b6vZsR+KBDzUHdcN7SSu+HHRlvrLtgRUip+a5
	+1f+niBOfsw6bPxm246ZW0lfoBiOE9pJ1WtASqoVA7+Crzh7q7T8HPTRVnbhDTp2VO3H/k
	L3u3G26ThDDsH379vE3vvMX3AyhKwe5Jv9zYn+9EIbWAdCPyv/ZFFdeFNjdyzefMekl75F
	+YQwYAbYMuhptzwZ4RFMeHFtMLosCtusXT4/3WvH+V8gX+oYfM2Uh1gCnIRZzw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796223152;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GGOCEn9XtqDfiI+CYLUCwUiRBLkgoRErEUNzu2i7tSU=;
	b=XqmOvtFsGY3IIoS7t6aPArL3G0KMaFEg04siBVzJ+iSlb8uMHe+pFA9cyU7s9UM9UDT8RO
	5Xlts5wxN+CdJVAA==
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
Subject: Re: [PATCH v3 0/6] rcutorture: Rewrite RCU priority-boost test
 around a CPU-hungry reader
Message-ID: <20261202145231.k86brQxH@linutronix.de>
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
> Hi,
Hi,

> This is v3 of the series that rewrites rcutorture's RCU priority-boost te=
st
> around a CPU-hungry reader, so that it neither depends on disabling RT
> throttling nor infers boost failure from a grace period merely taking too
> long.  See the v1 and v2 cover letters for the full description:
=E2=80=A6

This looks good from my perspective :)

Sebastian
