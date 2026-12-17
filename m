Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520569;
	b=WPZ6CawUI1Ru0gABz1xNiOAvT4ha5e/uva8GogB4ZvYjcZeD1jO7MJnxvkQ7kb6HVTJo
	 Qo6vG8OJu15LqANEC6Kv8in1iklud3iwXAdD4qgmNNfpL3JIZEAU+Wkixb9juFOkQJxza
	 iRIFJQ2aq3DWqVrZ7lAYLTz/Wdb0MOAQ51JCg8U1Gaxp9x39ekNeetnhoaiS42JEQoLIb
	 tydpT+lj+6/Nbfp9BczkKlF7+oPx5cq/CmxDmXRipUntpIQ9GdhZ2+sIEk9Msvdri91Sq
	 newNzhit3D8SK5zfKQE3dUPPuRA1tWJZM58iFx70LsSjGART9G4yIy63KPWwtIyDfYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520569;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=TepqfjXEncuoAMMxHCPcSLGLpy4ZwGcBykhRRUxjc4o=;
	b=3XVu5fgG34nMRMi+mLLq3Y91iKoYrIspWHrTr8yDipiXqb1HYh82MSckO+xxZ9t+TauE
	 8h9Z6uFFs4R6ilICgc6o1nueBHoQhqB5mRfObX4Gmz3ZUNwuKOs0tQO/u9iLaQ5MWXXaX
	 n6GoHCLH4ItL4dB4PiRXi5gmiTcuK30NZUshc92Rr3RRpcTk+fjTFPZIQ0AR24taLrkUv
	 Fk+03voFiI2kEPtTrp+ZH6pBtcFLn6iVss7psD3RxioOG8QZfnN0q9RGc3uPn62s8GxUg
	 zKcNoE+Eg6ofN+MAP3tiqHtpAC7Rfk6y+lBvyJATAYx0Z+Wk6tJgvquEkE0dhkDP6xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=O+01Gkoo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cbbGDw9q;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tefuFTXP;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lGSD2odp;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 185C9606A31D;
	Thu, 17 Dec 2026 15:16:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 185C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=O+01Gkoo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=cbbGDw9q;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=tefuFTXP;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lGSD2odp
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8D8D82232C;
	Thu, 17 Dec 2026 15:16:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797520566; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TepqfjXEncuoAMMxHCPcSLGLpy4ZwGcBykhRRUxjc4o=;
	b=O+01GkooC/Kz037q1BRvaQ8+ROfnWLRXhhzTMyXUc7dS1VSxsrJbkc+egDg7Y78522yTTh
	BSmRhEcXAiK373e/U+IHR9T03PsOYoMCNnj4qvOyBjCqsTHFgGFhpDAgVxBdGlZk0DbVju
	pv6nL0j0UqZzyccvjYwN1cq02Xe205I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797520566;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TepqfjXEncuoAMMxHCPcSLGLpy4ZwGcBykhRRUxjc4o=;
	b=cbbGDw9qRvCzGBv4Uyy70jgefj/Wcw0j4BGT1F/1CsqX5vPFd8n6VS3iA9J5uCMFJogL0T
	wRgp70DB16tETnAg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=tefuFTXP;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=lGSD2odp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797520565; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TepqfjXEncuoAMMxHCPcSLGLpy4ZwGcBykhRRUxjc4o=;
	b=tefuFTXPYpERqeIFEoP4SbxUplaIqQrhcimbYU8KyLRRo/HNZ7vafM3K8QeGbE+gpdHd4b
	G6+4GrDI1Q1n7rpgXfBi7LpW5kw9G4lplN0LO21ztz2D+4eQZ7c4urykigvXc7jVQwrLes
	Bi4o8LyJ1kMpXSxI3yzjU8gLZq9Fhds=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797520565;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TepqfjXEncuoAMMxHCPcSLGLpy4ZwGcBykhRRUxjc4o=;
	b=lGSD2odpifZrtHFoN90Q29094YNZY+fSwkKC2AEdtt30nYQ+1K9YdJIudFvxOOrFIiorhO
	UzPZQHDgadkTZaDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1DDE91348F;
	Thu, 17 Dec 2026 15:16:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id S/LOBLX8I2vpSwAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 15:16:05 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id BDDE8190977; Thu, 17 Dec 2026 16:16:04 +0100 (CET)
Date: Thu, 17 Dec 2026 16:16:04 +0100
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
Subject: Re: [PATCH 0/2] Run the freeze_super() grace periods concurrently
Message-ID: <vrvwakcmvvxy5imxiwqirpziaqni73r4qvuyhlns4z3hhl3rle@sszu6txywvcq>
References: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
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
In-Reply-To: <20261214-feat-freeze-gp-v1-0-8d918c36ad7f@linux.dev>
X-Rspamd-Queue-Id: 8D8D82232C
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
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	URIBL_BLOCKED(0.00)[linux.dev:email,suse.cz:dkim,suse.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCPT_COUNT_TWELVE(0.00)[17];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	MISSING_XM_UA(0.00)[];
	FREEMAIL_CC(0.00)[kernel.org,nvidia.com,joshtriplett.org,gmail.com,goodmis.org,efficios.com,linux.dev,zeniv.linux.org.uk,suse.cz,vger.kernel.org];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,suse.com:email,linux.dev:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Spam-Level: 
X-Spam-Score: -13.01

On Mon 14-12-26 07:40:42, Qiliang Yuan wrote:
> freeze_super() waits for three RCU grace periods back to back, one for
> each sb_writers level, and they make up most of the time it takes to
> freeze an idle filesystem.

True, but why does it matter? You don't freeze filesystem that often...

								Honza

> 
> Patch 1 adds rcu_sync_enter_nowait() to start the grace period of an
> rcu_sync without waiting for it. Patch 2 uses it to start the grace
> periods of the page fault and internal levels when the freeze begins,
> which halves the time to freeze an idle ext4 or xfs filesystem.
> 
> Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
> ---
> Qiliang Yuan (2):
>       rcu/sync: Add rcu_sync_enter_nowait()
>       fs: overlap the grace periods of the freeze levels
> 
>  fs/super.c               | 17 +++++++++++++++++
>  include/linux/rcu_sync.h |  1 +
>  kernel/rcu/sync.c        | 20 ++++++++++++++++++++
>  3 files changed, 38 insertions(+)
> ---
> base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
> change-id: 20261214-feat-freeze-gp-65b5c152e807
> 
> Best regards,
> -- 
> Qiliang Yuan <qiliang.yuan@linux.dev>
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
