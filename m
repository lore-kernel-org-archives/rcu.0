Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934110;
	b=vrIm5cRv3kh0NEJIZ/8VxTQifUy/2t+xOax83f5GNbCZiZJoHd7zZe/B9YS/q+LnGR3I
	 h6Mp4D8FI7Px6huB829Iq0I6RfNYUVYu6mtLhv5t/m1bSEvRtRPPrhFrhy+/q9s3eL014
	 WFaoVpZ/QVFjkg0LbL/a9XbxxfRXXlb6RfOThrPRbwlEmme4+IbesEPvnpVImqzq+H6jt
	 3BqaSPvAOg6oOusEYDSqKqNMoZCIWTFbAAJ1UelC5gulYlnPuB00pQce3EveqEmF8Wnfx
	 CEs1BPlTPVrkRHSkSxSU6T6epZehAfL6dknLfxFYC7bkdaA6zeSxPA5VG77a5on3Vkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934110;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=ApKVTf34uBm2nTwbsAHYLAxH336V5TwNQjGjXLE3Tt0=;
	b=tCZe2+hAjic2fiq9D+6uF2t5wQLM4aosB8pfi0dI4mHQK5isl1y7FTHHPdbtLI14l0ZY
	 mxG3JMslCitp6TEjimnSuvZtiOSVKTG5m4+GxIdmpftXrRQa9Qyb9rM8DQfNh1MD+rLsL
	 Mht+Th605V6TlKq6//nYvg8cJ0vD9KmrGf2OWRFQlQZEAjk/vbibFckxn/me9sGvI3nvb
	 KUQ+CdY3ypmxeb3lXerBNIuC2kg0JydsagiiFriyd+IjUR6Csz2BIU3SFTD4W0RdZJ0xA
	 Kguyh5RqnW+C2kAnzJrKw0i86z4+85OgGPkzqr4UvdYTv67oP2QdxfHx5qYGhNxaLYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Cl1fR4Ul;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IANB2A2F;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Cl1fR4Ul;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IANB2A2F;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A9D606A31A;
	Tue, 22 Dec 2026 10:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Cl1fR4Ul;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IANB2A2F;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=Cl1fR4Ul;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=IANB2A2F
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 9782621E13;
	Tue, 22 Dec 2026 10:08:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797934101; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ApKVTf34uBm2nTwbsAHYLAxH336V5TwNQjGjXLE3Tt0=;
	b=Cl1fR4Ul0pXIauCf2ou7PMvu/hhf/t+QAm3b0FkQhPyO6ZkAnTTY7wGgbGV/wke9x4K7Oh
	LhAx8aLUokRurvqf7JX797kgejVOKUNPF5NQd5/pSCZAgebJk01TK0IgQWuXtcmR0ORQLV
	eeHlaLiv2CFXrWpdHBWgH9QLXvUZq2o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797934101;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ApKVTf34uBm2nTwbsAHYLAxH336V5TwNQjGjXLE3Tt0=;
	b=IANB2A2FfCZ8TpHMx9YItq3PWpyR04g4Klm29rxruvlLRrQ9WfSyatOhoMhyNQxS4NWe/f
	h53mNSj4EtmM3KAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=Cl1fR4Ul;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=IANB2A2F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797934101; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ApKVTf34uBm2nTwbsAHYLAxH336V5TwNQjGjXLE3Tt0=;
	b=Cl1fR4Ul0pXIauCf2ou7PMvu/hhf/t+QAm3b0FkQhPyO6ZkAnTTY7wGgbGV/wke9x4K7Oh
	LhAx8aLUokRurvqf7JX797kgejVOKUNPF5NQd5/pSCZAgebJk01TK0IgQWuXtcmR0ORQLV
	eeHlaLiv2CFXrWpdHBWgH9QLXvUZq2o=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797934101;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ApKVTf34uBm2nTwbsAHYLAxH336V5TwNQjGjXLE3Tt0=;
	b=IANB2A2FfCZ8TpHMx9YItq3PWpyR04g4Klm29rxruvlLRrQ9WfSyatOhoMhyNQxS4NWe/f
	h53mNSj4EtmM3KAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 61E2E1339F;
	Tue, 22 Dec 2026 10:08:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id UaUIFRVMKmuEQAAAD6G6ig
	(envelope-from <jack@suse.cz>); Tue, 22 Dec 2026 10:08:21 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id ECAEB1C0EEF; Tue, 22 Dec 2026 11:08:20 +0100 (CET)
Date: Tue, 22 Dec 2026 11:08:20 +0100
From: Jan Kara <jack@suse.cz>
To: Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Neeraj Upadhyay <neeraj.upadhyay@kernel.org>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Josh Triplett <josh@joshtriplett.org>, 
	Boqun Feng <boqun@kernel.org>, Uladzislau Rezki <urezki@gmail.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
	Lai Jiangshan <jiangshanlai@gmail.com>, Zqiang <qiang.zhang@linux.dev>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	rcu@vger.kernel.org, linux-fsdevel@vger.kernel.org
Subject: Re: [PATCH 1/2] rcu/sync: Add rcu_sync_enter_nowait()
Message-ID: <g4gogt7jjpv4s6c6alhpcyk35yqye4y4zeqwilkzpsza2l7vqp@twjrbwubd7wj>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
 <20261214-feat-freeze-gp-v1-1-8d918c36ad7f@linux.dev>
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
In-Reply-To: <20261214-feat-freeze-gp-v1-1-8d918c36ad7f@linux.dev>
X-Rspamd-Queue-Id: 9782621E13
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWELVE(0.00)[17];
	RCVD_COUNT_THREE(0.00)[3];
	ARC_NA(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,nvidia.com,joshtriplett.org,gmail.com,goodmis.org,efficios.com,linux.dev,zeniv.linux.org.uk,suse.cz,vger.kernel.org];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from]
X-Spam-Level: 
X-Spam-Score: -13.01

On Mon 14-12-26 07:40:43, Qiliang Yuan wrote:
> rcu_sync_enter() forces readers onto their slow path and waits for a
> grace period with synchronize_rcu(), so that every reader has observed
> the change by the time it returns. freeze_super() enters the rcu_sync of
> each of the three sb_writers levels this way, one after another.
> 
> These grace periods are independent, but there is no way to start one
> without waiting for it, so a caller that needs several rcu_sync
> structures entered waits for their grace periods back to back.
> 
> Add rcu_sync_enter_nowait(), which makes the same state transition as
> rcu_sync_enter() but queues the grace period with call_rcu_hurry() and
> returns. A later rcu_sync_enter() on the same structure waits for that
> grace period, or returns at once if it has already elapsed. The caller
> drops the extra reference with rcu_sync_exit().
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>

This needs some review from RCU guys. The idea looks fine to me but I don't
dare to judge all the subtleties :).

								Honza

> +/**
> + * rcu_sync_enter_nowait() - Start forcing readers onto slowpath
> + * @rsp: Pointer to rcu_sync structure to use for synchronization
> + *
> + * Like rcu_sync_enter(), but start the grace period in the background
> + * instead of waiting for it, so that a later rcu_sync_enter() finds it
> + * already elapsed or in flight. Pair with rcu_sync_exit().
> + */
> +void rcu_sync_enter_nowait(struct rcu_sync *rsp)
> +{
> +	spin_lock_irq(&rsp->rss_lock);
> +	if (rsp->gp_state == GP_IDLE) {
> +		WRITE_ONCE(rsp->gp_state, GP_ENTER);
> +		WARN_ON_ONCE(rsp->gp_count);
> +		rcu_sync_call(rsp);
> +	}
> +	rsp->gp_count++;
> +	spin_unlock_irq(&rsp->rss_lock);
> +}
> +
>  /**
>   * rcu_sync_enter() - Force readers onto slowpath
>   * @rsp: Pointer to rcu_sync structure to use for synchronization
> 
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
